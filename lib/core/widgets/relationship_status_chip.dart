import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core.dart';

/// A reusable widget that displays the relationship status between current user and target user
class RelationshipStatusChip extends StatefulWidget {
  final String targetUserId;
  final bool showIcon;
  final TextStyle? textStyle;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const RelationshipStatusChip({
    super.key,
    required this.targetUserId,
    this.showIcon = true,
    this.textStyle,
    this.padding,
    this.borderRadius,
  });

  @override
  State<RelationshipStatusChip> createState() => _RelationshipStatusChipState();
}

class _RelationshipStatusChipState extends State<RelationshipStatusChip> {
  String _relationshipStatus = 'Loading...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRelationship();
  }

  @override
  void didUpdateWidget(RelationshipStatusChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetUserId != widget.targetUserId) {
      _loadRelationship();
    }
  }

  Future<void> _loadRelationship() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null) {
        setState(() {
          _relationshipStatus = 'Unknown';
          _isLoading = false;
        });
        return;
      }

      final relationship = await RelationsService.getDisplayRelation(
        currentUser.id,
        widget.targetUserId,
      );

      if (mounted) {
        setState(() {
          _relationshipStatus = relationship;
          _isLoading = false;
        });
      }
    } catch (e) {
      AppLogger.warning('Failed to load relationship status: $e');
      if (mounted) {
        setState(() {
          _relationshipStatus = 'Unknown';
          _isLoading = false;
        });
      }
    }
  }

  Color _getStatusColor() {
    switch (_relationshipStatus) {
      case 'Myself':
        return Colors.blue;
      case 'My friend':
        return Colors.green;
      case 'Loading...':
        return Colors.grey;
      case 'Unknown':
        return Colors.red.withOpacity(0.7);
      default:
        if (_relationshipStatus.contains('circle')) {
          return Colors.orange;
        }
        return Colors.grey;
    }
  }

  IconData _getStatusIcon() {
    switch (_relationshipStatus) {
      case 'Myself':
        return Icons.person;
      case 'My friend':
        return Icons.people;
      case 'Loading...':
        return Icons.hourglass_empty;
      case 'Unknown':
        return Icons.help_outline;
      default:
        if (_relationshipStatus.contains('circle')) {
          return Icons.group;
        }
        return Icons.person_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        padding:
            widget.padding ??
            const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: const SizedBox(
          width: 12,
          height: 12,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    final statusColor = _getStatusColor();
    final statusIcon = _getStatusIcon();

    return Container(
      padding:
          widget.padding ??
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.15),
        borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.5), width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showIcon) ...[
            Icon(statusIcon, color: statusColor, size: 12),
            const SizedBox(width: 4),
          ],
          Text(
            _relationshipStatus,
            style:
                widget.textStyle ??
                TextStyle(
                  color: statusColor,
                  fontSize: 11,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
