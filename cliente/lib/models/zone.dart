class Zone {
  final String id;
  final String name;
  final String description;
  final int availableDrivers;
  final int totalDrivers;
  final String color; // 'green', 'yellow', 'red'

  Zone({
    required this.id,
    required this.name,
    required this.description,
    required this.availableDrivers,
    required this.totalDrivers,
    required this.color,
  });

  factory Zone.fromJson(Map<String, dynamic> json) {
    return Zone(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      availableDrivers: (json['availableDrivers'] as num?)?.toInt() ?? 0,
      totalDrivers: (json['totalDrivers'] as num?)?.toInt() ?? 0,
      color: json['color']?.toString() ?? 'green',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'availableDrivers': availableDrivers,
      'totalDrivers': totalDrivers,
      'color': color,
    };
  }
}