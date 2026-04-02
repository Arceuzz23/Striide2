import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/services/dynamic_report_visibility_service.dart';
import 'vote_list_bottom_sheet.dart';

/// Reusable widget for report voting section
class ReportVotingSection extends StatefulWidget {
  final String reportId;
  final int agreeCount;
  final int disagreeCount;
  final VoidCallback? onVoteUpdated; // Callback to refresh parent data

  const ReportVotingSection({
    super.key,
    required this.reportId,
    required this.agreeCount,
    required this.disagreeCount,
    this.onVoteUpdated,
  });

  @override
  State<ReportVotingSection> createState() => _ReportVotingSectionState();
}

class _ReportVotingSectionState extends State<ReportVotingSection> {
  late int _agreeCount;
  late int _disagreeCount;
  String? _currentUserVote; // 'agree', 'disagree', or null
  bool _isVoting = false;

  @override
  void initState() {
    super.initState();
    _agreeCount = widget.agreeCount;
    _disagreeCount = widget.disagreeCount;
    _loadCurrentUserVote();
    // Refresh counts from database to ensure accuracy
    _refreshCountsFromDatabase();
  }

  Future<void> _refreshCountsFromDatabase() async {
    try {
      final supabase = Supabase.instance.client;

      // Get current vote counts from the database
      final agreeCounts = await supabase
          .from('report_votes')
          .select('id')
          .eq('report_id', widget.reportId)
          .eq('vote_type', 'agree');

      final disagreeCounts = await supabase
          .from('report_votes')
          .select('id')
          .eq('report_id', widget.reportId)
          .eq('vote_type', 'disagree');

      // Update local state with correct counts from database
      if (mounted) {
        setState(() {
          _agreeCount = agreeCounts.length;
          _disagreeCount = disagreeCounts.length;
        });
      }
    } catch (e) {
      AppLogger.error('Error refreshing counts from database: $e');
    }
  }

  @override
  void didUpdateWidget(ReportVotingSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.agreeCount != widget.agreeCount ||
        oldWidget.disagreeCount != widget.disagreeCount) {
      setState(() {
        _agreeCount = widget.agreeCount;
        _disagreeCount = widget.disagreeCount;
      });
      // Reload current user vote when counts change
      _loadCurrentUserVote();
    }
  }

  Future<void> _loadCurrentUserVote() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUserId = supabase.auth.currentUser?.id;

      if (currentUserId == null) return;

      final response =
          await supabase
              .from('report_votes')
              .select('vote_type')
              .eq('report_id', widget.reportId)
              .eq('user_id', currentUserId)
              .maybeSingle();

      if (mounted && response != null) {
        setState(() {
          _currentUserVote = response['vote_type'];
        });
      }
    } catch (e) {
      AppLogger.error('Error loading current user vote: $e');
    }
  }

  Future<void> _handleVote(String voteType) async {
    if (_isVoting) return;

    setState(() {
      _isVoting = true;
    });

    try {
      final supabase = Supabase.instance.client;
      final currentUserId = supabase.auth.currentUser?.id;

      if (currentUserId == null) {
        throw Exception('User not authenticated');
      }

      // If user is changing their vote or voting for the first time
      if (_currentUserVote != voteType) {
        // Remove existing vote if any
        if (_currentUserVote != null) {
          await supabase
              .from('report_votes')
              .delete()
              .eq('report_id', widget.reportId)
              .eq('user_id', currentUserId);
        }

        // Add new vote
        await supabase.from('report_votes').insert({
          'report_id': widget.reportId,
          'user_id': currentUserId,
          'vote_type': voteType,
        });

        // Update local state
        setState(() {
          // Adjust counts based on vote change
          if (_currentUserVote == 'agree' && _agreeCount > 0) {
            _agreeCount--;
          } else if (_currentUserVote == 'disagree' && _disagreeCount > 0) {
            _disagreeCount--;
          }

          if (voteType == 'agree') {
            _agreeCount++;
          } else if (voteType == 'disagree') {
            _disagreeCount++;
          }

          _currentUserVote = voteType;
        });
      } else {
        // User is removing their vote
        await supabase
            .from('report_votes')
            .delete()
            .eq('report_id', widget.reportId)
            .eq('user_id', currentUserId);

        // Update local state
        setState(() {
          if (_currentUserVote == 'agree' && _agreeCount > 0) {
            _agreeCount--;
          } else if (_currentUserVote == 'disagree' && _disagreeCount > 0) {
            _disagreeCount--;
          }
          _currentUserVote = null;
        });
      }

      // Update the report counts in the reports table
      await _updateReportCounts();

      // Notify dynamic visibility service about the vote
      await DynamicReportVisibilityService.onReportVoted(
        widget.reportId,
        currentUserId,
        voteType,
      );

      // Notify parent to refresh data
      widget.onVoteUpdated?.call();
    } catch (e) {
      AppLogger.error('Error handling vote: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update vote: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isVoting = false;
        });
      }
    }
  }

  Future<void> _updateReportCounts() async {
    try {
      final supabase = Supabase.instance.client;

      // Get current vote counts from the database
      final agreeCounts = await supabase
          .from('report_votes')
          .select('id')
          .eq('report_id', widget.reportId)
          .eq('vote_type', 'agree');

      final disagreeCounts = await supabase
          .from('report_votes')
          .select('id')
          .eq('report_id', widget.reportId)
          .eq('vote_type', 'disagree');

      // Update local state with correct counts from database
      if (mounted) {
        setState(() {
          _agreeCount = agreeCounts.length;
          _disagreeCount = disagreeCounts.length;
        });
      }

      // Update the reports table with new counts
      await supabase
          .from('reports')
          .update({
            'agreed': agreeCounts.length,
            'disagreed': disagreeCounts.length,
          })
          .eq('id', widget.reportId);
    } catch (e) {
      AppLogger.error('Error updating report counts: $e');
    }
  }

  void _showVoteList(String voteType, int count) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => VoteListBottomSheet(
            reportId: widget.reportId,
            agreeCount: _agreeCount,
            disagreeCount: _disagreeCount,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Row(
      children: [
        // Agree section
        Expanded(
          child: _VotingCard(
            count: _agreeCount,
            label: 'Agree',
            icon: Icons.thumb_up,
            buttonColor: ReportTheme.agreeColor,
            isSelected: _currentUserVote == 'agree',
            isLoading: _isVoting,
            onTap: () => _handleVote('agree'),
            onCountTap: () => _showVoteList('agree', _agreeCount),
          ),
        ),

        // Disagree section
        Expanded(
          child: _VotingCard(
            count: _disagreeCount,
            label: 'Disagree',
            icon: Icons.thumb_down,
            buttonColor: ReportTheme.disagreeColor,
            isSelected: _currentUserVote == 'disagree',
            isLoading: _isVoting,
            onTap: () => _handleVote('disagree'),
            onCountTap: () => _showVoteList('disagree', _disagreeCount),
          ),
        ),
      ],
    );
  }
}

class _VotingCard extends StatelessWidget {
  final int count;
  final String label;
  final IconData icon;
  final Color buttonColor;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback? onTap;
  final VoidCallback? onCountTap;

  const _VotingCard({
    required this.count,
    required this.label,
    required this.icon,
    required this.buttonColor,
    required this.isSelected,
    required this.isLoading,
    this.onTap,
    this.onCountTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ReportTheme.votingCardHeight,

      padding: EdgeInsets.fromLTRB(
        0,
        5 * UIUtils.widthMultiplier,
        0,
        5 * UIUtils.widthMultiplier,
      ),
      decoration: BoxDecoration(
        color: ReportTheme.bottomSheetContainer,
        borderRadius: BorderRadius.circular(5 * UIUtils.widthMultiplier),
      ),
      child: Column(
        children: [
          // Tappable count to show vote list
          GestureDetector(
            onTap: onCountTap,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: UIUtils.spacing4),
              child: Text('$count', style: ReportTheme.voteCountStyle),
            ),
          ),
          UIUtils.verticalSpace8,
          GestureDetector(
            onTap: isLoading ? null : onTap,
            child: Container(
              width: ReportTheme.votingButtonWidth,
              height: ReportTheme.votingButtonHeight,
              padding: ReportTheme.votingButtonPadding,
              decoration: BoxDecoration(
                color: isSelected 
                    ? Color(0xFFb19cd9)  // Darker shade when already voted
                    : Color(0xFFe3ceff), // Original color
                borderRadius: BorderRadius.circular(ReportTheme.buttonRadius),
                border: isSelected 
                    ? Border.all(color: Colors.white, width: 2)  // Add border when selected
                    : null,
              ),
              child:
                  isLoading
                      ? Center(
                        child: SizedBox(
                          width: UIUtils.spacing16,
                          height: UIUtils.spacing16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2 * UIUtils.widthMultiplier,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              ReportTheme.primaryText,
                            ),
                          ),
                        ),
                      )
                      : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            icon,
                            color: isSelected ? Colors.white : Colors.black,
                            size: ReportTheme.thumbIconSize,
                          ),
                          UIUtils.horizontalSpace8,
                          Text(
                            label, 
                            style: ReportTheme.votingButtonStyle.copyWith(
                              color: isSelected ? Colors.white : Colors.black,
                              fontSize: isSelected ? UIUtils.responsiveFontSize(12) : UIUtils.responsiveFontSize(13),
                            ),
                          ),
                        ],
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
