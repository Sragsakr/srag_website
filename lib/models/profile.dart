class Profile {
  final String name;
  final String title;
  final String email;
  final String phone;
  final String location;
  final String bio;
  final int yearsOfExperience;
  final String profileImage;
  final ProfileLinks links;

  Profile({
    required this.name,
    required this.title,
    required this.email,
    required this.phone,
    required this.location,
    required this.bio,
    required this.yearsOfExperience,
    required this.profileImage,
    required this.links,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      name: json['name'] as String,
      title: json['title'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      location: json['location'] as String,
      bio: json['bio'] as String,
      yearsOfExperience: json['yearsOfExperience'] as int,
      profileImage: json['profileImage'] as String,
      links: ProfileLinks.fromJson(json['links'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'title': title,
    'email': email,
    'phone': phone,
    'location': location,
    'bio': bio,
    'yearsOfExperience': yearsOfExperience,
    'profileImage': profileImage,
    'links': links.toJson(),
  };
}

class ProfileLinks {
  final String? linkedin;
  final String? github;
  final String? twitter;

  ProfileLinks({
    this.linkedin,
    this.github,
    this.twitter,
  });

  factory ProfileLinks.fromJson(Map<String, dynamic> json) {
    return ProfileLinks(
      linkedin: json['linkedin'] as String?,
      github: json['github'] as String?,
      twitter: json['twitter'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'linkedin': linkedin,
    'github': github,
    'twitter': twitter,
  };
}
