import 'package:freezed_annotation/freezed_annotation.dart';

part 'friends_state.freezed.dart';
part 'friends_state.g.dart';

@freezed
abstract class FriendsState with _$FriendsState {
  const factory FriendsState({
    @Default([]) List<Map<String, dynamic>> friends,
    @Default([]) List<Map<String, dynamic>> pendingRequests,
    @Default([]) List<Map<String, dynamic>> sentRequests,
    @Default([]) List<Map<String, dynamic>> suggestions,
    @Default([]) List<Map<String, dynamic>> mutualFriends,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingSuggestions,
    @Default(null) String? error,
    @Default(null) DateTime? lastUpdated,
    @Default({})
    Map<String, String> relationshipCache, // userId -> relationship
  }) = _FriendsState;

  factory FriendsState.fromJson(Map<String, dynamic> json) =>
      _$FriendsStateFromJson(json);
}

@freezed
class FriendsEvent with _$FriendsEvent {
  const factory FriendsEvent.load() = LoadFriendsEvent;

  const factory FriendsEvent.loadSuggestions() = LoadSuggestionsEvent;

  const factory FriendsEvent.sendRequest({required String userId}) =
      SendRequestEvent;

  const factory FriendsEvent.acceptRequest({required String requestId}) =
      AcceptRequestEvent;

  const factory FriendsEvent.declineRequest({required String requestId}) =
      DeclineRequestEvent;

  const factory FriendsEvent.cancelRequest({required String requestId}) =
      CancelRequestEvent;

  const factory FriendsEvent.removeFriend({required String friendId}) =
      RemoveFriendEvent;

  const factory FriendsEvent.loadMutualFriends({required String userId}) =
      LoadMutualFriendsEvent;

  const factory FriendsEvent.refresh() = RefreshFriendsEvent;
}
