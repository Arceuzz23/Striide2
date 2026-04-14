import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.freezed.dart';
part 'auth_state.g.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(null) User? user,
    @Default(false) bool isLoading,
    @Default(false) bool isAuthenticated,
    @Default(null) String? error,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(null) Session? session,
  }) = _AuthState;

  factory AuthState.fromJson(Map<String, dynamic> json) =>
      _$AuthStateFromJson(json);
}

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signIn({required String email, String? password}) =
      SignInEvent;

  const factory AuthEvent.signOut() = SignOutEvent;

  const factory AuthEvent.verifyOTP({
    required String email,
    required String token,
  }) = VerifyOTPEvent;

  const factory AuthEvent.updateProfile({
    required String userId,
    Map<String, dynamic>? attributes,
  }) = UpdateProfileEvent;

  const factory AuthEvent.sessionChanged({Session? session}) =
      SessionChangedEvent;
}
