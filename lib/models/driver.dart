class Driver {
  final String id;
  final String name;
  final String phone;
  final String status; // 'available', 'busy'
  final String profileImageUrl;
  final String zoneId;
  final String carType; // 'sedan', 'suv', 'van', 'motorcycle'
  final String carModel;
  final String carColor;
  final String licensePlate;
  final String serviceType; // 'standard', 'premium', 'economy'
  final double rating;
  final int totalTrips;
  final int yearsExperience;
  final String languages; // 'Spanish, English'
  final bool hasAirConditioning;
  final bool acceptsCards;
  final String bio;

  Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.status,
    required this.profileImageUrl,
    required this.zoneId,
    required this.carType,
    required this.carModel,
    required this.carColor,
    required this.licensePlate,
    required this.serviceType,
    required this.rating,
    required this.totalTrips,
    required this.yearsExperience,
    required this.languages,
    required this.hasAirConditioning,
    required this.acceptsCards,
    required this.bio,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      status: json['status']?.toString() ?? 'available',
      profileImageUrl: json['profileImageUrl']?.toString() ?? 'https://via.placeholder.com/150',
      zoneId: json['zoneId']?.toString() ?? '',
      carType: json['carType']?.toString() ?? 'sedan',
      carModel: json['carModel']?.toString() ?? '',
      carColor: json['carColor']?.toString() ?? '',
      licensePlate: json['licensePlate']?.toString() ?? '',
      serviceType: json['serviceType']?.toString() ?? 'standard',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalTrips: (json['totalTrips'] as num?)?.toInt() ?? 0,
      yearsExperience: (json['yearsExperience'] as num?)?.toInt() ?? 0,
      languages: json['languages']?.toString() ?? 'Spanish',
      hasAirConditioning: json['hasAirConditioning'] as bool? ?? false,
      acceptsCards: json['acceptsCards'] as bool? ?? false,
      bio: json['bio']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'status': status,
      'profileImageUrl': profileImageUrl,
      'zoneId': zoneId,
      'carType': carType,
      'carModel': carModel,
      'carColor': carColor,
      'licensePlate': licensePlate,
      'serviceType': serviceType,
      'rating': rating,
      'totalTrips': totalTrips,
      'yearsExperience': yearsExperience,
      'languages': languages,
      'hasAirConditioning': hasAirConditioning,
      'acceptsCards': acceptsCards,
      'bio': bio,
    };
  }
}