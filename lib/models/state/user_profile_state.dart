import 'package:freezed_annotation/freezed_annotation.dart';
import '../../features/profile/models/profile_model.dart';

part 'user_profile_state.freezed.dart';
part 'user_profile_state.g.dart';

@freezed
abstract class UserProfileState with _$UserProfileState {
  const factory UserProfileState({
    @Default(null) ProfileModel? profile,
    @Default(false) bool isLoading,
    @Default(false) bool isUpdating,
    @Default(null) String? error,
    @Default(null) DateTime? lastUpdated,
  }) = _UserProfileState;

  factory UserProfileState.fromJson(Map<String, dynamic> json) =>
      _$UserProfileStateFromJson(json);
}

@freezed
class UserProfileEvent with _$UserProfileEvent {
  const factory UserProfileEvent.load() = LoadUserProfileEvent;

  const factory UserProfileEvent.update({required Map<String, dynamic> data}) =
      UpdateUserProfileEvent;

  const factory UserProfileEvent.refresh() = RefreshUserProfileEvent;

  const factory UserProfileEvent.clear() = ClearUserProfileEvent;
}
