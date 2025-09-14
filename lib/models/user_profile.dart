class UserProfile {
  final String name;
  final String email;
  final String avatar;
  final Map<String, String> measurements;
  final List<String> stylePreferences;
  final String skinTone;
  final String bodyType;

  UserProfile({
    required this.name,
    required this.email,
    required this.avatar,
    required this.measurements,
    required this.stylePreferences,
    required this.skinTone,
    required this.bodyType,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? avatar,
    Map<String, String>? measurements,
    List<String>? stylePreferences,
    String? skinTone,
    String? bodyType,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      measurements: measurements ?? this.measurements,
      stylePreferences: stylePreferences ?? this.stylePreferences,
      skinTone: skinTone ?? this.skinTone,
      bodyType: bodyType ?? this.bodyType,
    );
  }
}