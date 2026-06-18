class UserProfile {
  final int id;
  final String username;
  final String name;
  final String? avatarPath;
  final String? gravatarHash;

  UserProfile({
    required this.id,
    required this.username,
    required this.name,
    this.avatarPath,
    this.gravatarHash,
  });

  String get avatarUrl {
    if (avatarPath != null && avatarPath!.isNotEmpty) {
      return 'https://image.tmdb.org/t/p/w185$avatarPath';
    }
    if (gravatarHash != null && gravatarHash!.isNotEmpty) {
      return 'https://www.gravatar.com/avatar/$gravatarHash?d=mp';
    }
    return 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png';
  }
}
