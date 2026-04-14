class Project {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<String> platforms;
  final StoreLinks storeLinks;
  final DateTime launchDate;
  final List<String> skills;
  final String status;
  final bool featured;

  Project({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.platforms,
    required this.storeLinks,
    required this.launchDate,
    required this.skills,
    required this.status,
    this.featured = false,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      platforms: List<String>.from(json['platforms'] as List),
      storeLinks: StoreLinks.fromJson(json['storeLinks'] as Map<String, dynamic>),
      launchDate: DateTime.parse(json['launchDate'] as String),
      skills: List<String>.from(json['skills'] as List),
      status: json['status'] as String,
      featured: json['featured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'description': description,
    'platforms': platforms,
    'storeLinks': storeLinks.toJson(),
    'launchDate': launchDate.toIso8601String(),
    'skills': skills,
    'status': status,
    'featured': featured,
  };
}

class StoreLinks {
  final String? playStore;
  final String? appStore;

  StoreLinks({
    this.playStore,
    this.appStore,
  });

  factory StoreLinks.fromJson(Map<String, dynamic> json) {
    return StoreLinks(
      playStore: json['playStore'] as String?,
      appStore: json['appStore'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'playStore': playStore,
    'appStore': appStore,
  };
}
