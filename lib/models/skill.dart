class Skill {
  final String id;
  final String name;
  final String category;
  final String proficiency;
  final int yearsOfExperience;
  final String description;
  final bool featured;

  Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.proficiency,
    required this.yearsOfExperience,
    required this.description,
    this.featured = false,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      proficiency: json['proficiency'] as String,
      yearsOfExperience: json['yearsOfExperience'] as int,
      description: json['description'] as String,
      featured: json['featured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'proficiency': proficiency,
    'yearsOfExperience': yearsOfExperience,
    'description': description,
    'featured': featured,
  };
}
