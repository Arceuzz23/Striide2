// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FriendsStateImpl _$$FriendsStateImplFromJson(Map<String, dynamic> json) =>
    _$FriendsStateImpl(
      friends: (json['friends'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      pendingRequests: (json['pendingRequests'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      sentRequests: (json['sentRequests'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      suggestions: (json['suggestions'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      mutualFriends: (json['mutualFriends'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      isLoading: json['isLoading'] as bool? ?? false,
      isLoadingSuggestions: json['isLoadingSuggestions'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
      relationshipCache:
          (json['relationshipCache'] as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as String),
              ) ??
              const {},
    );

Map<String, dynamic> _$$FriendsStateImplToJson(_$FriendsStateImpl instance) =>
    <String, dynamic>{
      'friends': instance.friends,
      'pendingRequests': instance.pendingRequests,
      'sentRequests': instance.sentRequests,
      'suggestions': instance.suggestions,
      'mutualFriends': instance.mutualFriends,
      'isLoading': instance.isLoading,
      'isLoadingSuggestions': instance.isLoadingSuggestions,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
      'relationshipCache': instance.relationshipCache,
    };
