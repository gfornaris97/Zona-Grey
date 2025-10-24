import 'dart:async';
// import 'dart:convert'; // Unused for now since we're using mock data
// import 'package:http/http.dart' as http; // Unused for now since we're using mock data
// import 'package:retry/retry.dart'; // Unused for now since we're using mock data
import '../models/zone.dart';
import '../models/driver.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException: $message${statusCode != null ? ' ($statusCode)' : ''}';
}

class ApiService {
  static const String baseUrl = 'https://api.taxi-app.example.com'; // Update with your actual API URL
  static const Duration timeoutDuration = Duration(seconds: 30);
  
  // final http.Client _client = http.Client(); // Unused for now since we're using mock data
  // final RetryOptions _retryOptions = const RetryOptions(
  //   maxAttempts: 3,
  //   maxDelay: Duration(seconds: 5),
  //   delayFactor: Duration(seconds: 1),
  // );

  // Future<void> _validateResponse(http.Response response) async {
  //   if (response.statusCode >= 400) {
  //     String errorMessage = 'Request failed with status: ${response.statusCode}';
  //     try {
  //       final errorData = json.decode(utf8.decode(response.bodyBytes));
  //       errorMessage = errorData['message'] ?? errorMessage;
  //     } catch (_) {}
  //     throw ApiException(errorMessage, statusCode: response.statusCode);
  //   }
  // }

  // Future<http.Response> _retryRequest(Future<http.Response> Function() request) async {
  //   return _retryOptions.retry(
  //     () async {
  //       try {
  //         final response = await request();
  //         await _validateResponse(response);
  //         return response;
  //       } on ApiException {
  //         rethrow;
  //       } catch (e) {
  //         throw ApiException('Network request failed: ${e.toString()}');
  //       }
  //     },
  //     retryIf: (e) => e is TimeoutException || e is http.ClientException,
  //   );
  // }

  Future<List<Zone>> fetchZones() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      // For now, return mock data since no real API is available
      // In production, replace this with actual API call:
      /*
      final response = await _retryRequest(
        () => _client
            .get(Uri.parse('$baseUrl/zones'))
            .timeout(timeoutDuration),
      );
      
      final List<dynamic> data = json.decode(utf8.decode(response.bodyBytes));
      return data.map((json) => Zone.fromJson(json)).toList();
      */
      
      return getMockZones();
    } on TimeoutException {
      throw ApiException('Request timed out. Please check your internet connection.');
    } catch (e) {
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Future<List<Driver>> fetchDrivers(String zoneId, {int page = 0, int pageSize = 20}) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 300));
      
      // For now, return mock data since no real API is available
      // In production, replace this with actual API call:
      /*
      final response = await _retryRequest(
        () => _client
            .get(Uri.parse('$baseUrl/zones/$zoneId/drivers?page=$page&pageSize=$pageSize'))
            .timeout(timeoutDuration),
      );
      
      final List<dynamic> data = json.decode(utf8.decode(response.bodyBytes));
      return data.map((json) => Driver.fromJson(json)).toList();
      */
      
      return _getMockDrivers(zoneId, page: page, pageSize: pageSize);
    } on TimeoutException {
      throw ApiException('Request timed out. Please check your internet connection.');
    } catch (e) {
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  // Separate mock data service would be better for production
  static List<Zone> getMockZones() {
    return [
      Zone(
        id: 'camaguey-center',
        name: 'Centro Histórico',
        description: 'Historic center of Camagüey with colonial architecture and main attractions',
        availableDrivers: 18,
        totalDrivers: 25,
        color: 'green',
      ),
      Zone(
        id: 'camaguey-north',
        name: 'Zona Norte',
        description: 'Northern area including residential neighborhoods and shopping centers',
        availableDrivers: 12,
        totalDrivers: 18,
        color: 'green',
      ),
      Zone(
        id: 'camaguey-south',
        name: 'Zona Sur',
        description: 'Southern district with industrial areas and residential zones',
        availableDrivers: 8,
        totalDrivers: 15,
        color: 'yellow',
      ),
      Zone(
        id: 'camaguey-east',
        name: 'Zona Este',
        description: 'Eastern area including the university and educational institutions',
        availableDrivers: 6,
        totalDrivers: 12,
        color: 'yellow',
      ),
      Zone(
        id: 'camaguey-west',
        name: 'Zona Oeste',
        description: 'Western district with agricultural areas and outskirts',
        availableDrivers: 4,
        totalDrivers: 10,
        color: 'red',
      ),
      Zone(
        id: 'camaguey-airport',
        name: 'Aeropuerto Internacional',
        description: 'Ignacio Agramonte International Airport pickup and drop-off services',
        availableDrivers: 10,
        totalDrivers: 14,
        color: 'green',
      ),
      Zone(
        id: 'camaguey-bus-terminal',
        name: 'Terminal de Ómnibus',
        description: 'Main bus terminal for intercity and regional transportation',
        availableDrivers: 7,
        totalDrivers: 11,
        color: 'yellow',
      ),
      Zone(
        id: 'camaguey-mall',
        name: 'Centro Comercial',
        description: 'Shopping centers and commercial areas',
        availableDrivers: 9,
        totalDrivers: 13,
        color: 'green',
      ),
    ];
  }

  List<Driver> _getMockDrivers(String zoneId, {int page = 0, int pageSize = 20}) {
    final allDrivers = [
      Driver(
        id: '1',
        name: 'Carlos Rodríguez',
        phone: '+5351234567',
        status: 'available',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'sedan',
        carModel: 'Toyota Corolla',
        carColor: 'Blanco',
        licensePlate: 'ABC-123',
        serviceType: 'premium',
        rating: 4.8,
        totalTrips: 1250,
        yearsExperience: 8,
        languages: 'Español, Inglés',
        hasAirConditioning: true,
        acceptsCards: true,
        bio: 'Conductor profesional con 8 años de experiencia. Siempre puntual y con vehículo en excelente estado.',
      ),
      Driver(
        id: '2',
        name: 'María González',
        phone: '+5351234568',
        status: 'busy',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'suv',
        carModel: 'Hyundai Tucson',
        carColor: 'Azul',
        licensePlate: 'DEF-456',
        serviceType: 'standard',
        rating: 4.6,
        totalTrips: 890,
        yearsExperience: 5,
        languages: 'Español',
        hasAirConditioning: true,
        acceptsCards: false,
        bio: 'Conductora amable y responsable. Especializada en viajes familiares y turísticos.',
      ),
      Driver(
        id: '3',
        name: 'José Martínez',
        phone: '+5351234569',
        status: 'available',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'sedan',
        carModel: 'Nissan Versa',
        carColor: 'Gris',
        licensePlate: 'GHI-789',
        serviceType: 'economy',
        rating: 4.4,
        totalTrips: 2100,
        yearsExperience: 12,
        languages: 'Español',
        hasAirConditioning: false,
        acceptsCards: true,
        bio: 'Conductor experimentado con más de 12 años en el servicio. Precios accesibles y servicio confiable.',
      ),
      Driver(
        id: '4',
        name: 'Ana López',
        phone: '+5351234570',
        status: 'available',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'van',
        carModel: 'Ford Transit',
        carColor: 'Rojo',
        licensePlate: 'JKL-012',
        serviceType: 'premium',
        rating: 4.9,
        totalTrips: 680,
        yearsExperience: 6,
        languages: 'Español, Inglés, Francés',
        hasAirConditioning: true,
        acceptsCards: true,
        bio: 'Especializada en viajes grupales y turísticos. Vehículo espacioso y cómodo para hasta 8 pasajeros.',
      ),
      Driver(
        id: '5',
        name: 'Roberto Silva',
        phone: '+5351234571',
        status: 'busy',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'motorcycle',
        carModel: 'Honda CB 190',
        carColor: 'Negro',
        licensePlate: 'MNO-345',
        serviceType: 'economy',
        rating: 4.2,
        totalTrips: 3200,
        yearsExperience: 15,
        languages: 'Español',
        hasAirConditioning: false,
        acceptsCards: false,
        bio: 'Conductor de moto con amplia experiencia en la ciudad. Ideal para viajes rápidos y económicos.',
      ),
      Driver(
        id: '6',
        name: 'Carmen Herrera',
        phone: '+5351234572',
        status: 'available',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'sedan',
        carModel: 'Chevrolet Aveo',
        carColor: 'Verde',
        licensePlate: 'PQR-678',
        serviceType: 'standard',
        rating: 4.7,
        totalTrips: 1450,
        yearsExperience: 7,
        languages: 'Español, Inglés',
        hasAirConditioning: true,
        acceptsCards: true,
        bio: 'Conductora profesional y amable. Vehículo limpio y bien mantenido. Servicio de calidad.',
      ),
      Driver(
        id: '7',
        name: 'Luis Fernández',
        phone: '+5351234573',
        status: 'available',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'suv',
        carModel: 'Kia Sportage',
        carColor: 'Plata',
        licensePlate: 'STU-901',
        serviceType: 'premium',
        rating: 4.8,
        totalTrips: 980,
        yearsExperience: 4,
        languages: 'Español, Inglés',
        hasAirConditioning: true,
        acceptsCards: true,
        bio: 'Conductor joven y dinámico. Vehículo moderno con todas las comodidades. Servicio premium.',
      ),
      Driver(
        id: '8',
        name: 'Isabel Morales',
        phone: '+5351234574',
        status: 'busy',
        profileImageUrl: 'https://via.placeholder.com/150',
        zoneId: zoneId,
        carType: 'sedan',
        carModel: 'Volkswagen Jetta',
        carColor: 'Azul Marino',
        licensePlate: 'VWX-234',
        serviceType: 'standard',
        rating: 4.5,
        totalTrips: 1750,
        yearsExperience: 9,
        languages: 'Español',
        hasAirConditioning: true,
        acceptsCards: false,
        bio: 'Conductora experimentada y confiable. Conocimiento profundo de la ciudad y sus rutas.',
      ),
    ];

    final startIndex = page * pageSize;
    final endIndex = (startIndex + pageSize).clamp(0, allDrivers.length);
    
    if (startIndex >= allDrivers.length) {
      return []; // No more drivers to return
    }
    
    return allDrivers.sublist(startIndex, endIndex);
  }
}