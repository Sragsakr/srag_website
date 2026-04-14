class Achievement {
  final String id;
  final String title;
  final String description;
  final String impact;
  final String category;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.impact,
    required this.category,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      impact: json['impact'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'impact': impact,
    'category': category,
  };
}
