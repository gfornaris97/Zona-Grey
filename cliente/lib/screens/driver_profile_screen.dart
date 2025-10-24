import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vibration/vibration.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/driver.dart';

class DriverProfileScreen extends StatelessWidget {
  final Driver driver;

  const DriverProfileScreen({super.key, required this.driver});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar with driver image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                driver.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Driver profile image
                  Image.network(
                    driver.profileImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.person,
                          size: 100,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Driver details
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: driver.status == 'available' 
                                  ? Colors.green 
                                  : Colors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            driver.status == 'available' ? 'Disponible' : 'Ocupado',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: driver.status == 'available' 
                                  ? Colors.green 
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Contact information
                  Text(
                    'Información de Contacto',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.phone, color: Colors.green),
                            title: const Text('Teléfono'),
                            subtitle: Text(driver.phone),
                            trailing: IconButton(
                              onPressed: () => _callDriver(context),
                              icon: const Icon(Icons.call, color: Colors.green),
                              tooltip: 'Llamar',
                            ),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.message, color: Colors.green),
                            title: const Text('WhatsApp'),
                            subtitle: Text(driver.phone),
                            trailing: IconButton(
                              onPressed: () => _whatsappDriver(context),
                              icon: const Icon(Icons.message, color: Colors.green),
                              tooltip: 'Enviar WhatsApp',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Rating and experience
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 20),
                                    const SizedBox(width: 4),
                                    Text(
                                      driver.rating.toString(),
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Calificación',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 40,
                            color: Colors.grey[300],
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  '${driver.totalTrips}',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Viajes',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 40,
                            color: Colors.grey[300],
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  '${driver.yearsExperience}',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Años Exp.',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Vehicle information
                  Text(
                    'Información del Vehículo',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.directions_car, color: Colors.blue),
                            title: const Text('Tipo de Vehículo'),
                            subtitle: Text(_getCarTypeDisplayName(driver.carType)),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.car_rental, color: Colors.blue),
                            title: const Text('Modelo'),
                            subtitle: Text(driver.carModel),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.palette, color: Colors.blue),
                            title: const Text('Color'),
                            subtitle: Text(driver.carColor),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.confirmation_number, color: Colors.blue),
                            title: const Text('Placa'),
                            subtitle: Text(driver.licensePlate),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Service information
                  Text(
                    'Información del Servicio',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.star_border, color: Colors.orange),
                            title: const Text('Tipo de Servicio'),
                            subtitle: Text(_getServiceTypeDisplayName(driver.serviceType)),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.language, color: Colors.orange),
                            title: const Text('Idiomas'),
                            subtitle: Text(driver.languages),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.ac_unit, color: Colors.orange),
                            title: const Text('Aire Acondicionado'),
                            subtitle: Text(driver.hasAirConditioning ? 'Sí' : 'No'),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.credit_card, color: Colors.orange),
                            title: const Text('Acepta Tarjetas'),
                            subtitle: Text(driver.acceptsCards ? 'Sí' : 'No'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Bio
                  if (driver.bio.isNotEmpty) ...[
                    Text(
                      'Acerca del Conductor',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          driver.bio,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _callDriver(context),
                          icon: const Icon(Icons.call),
                          label: const Text('Llamar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _whatsappDriver(context),
                          icon: const Icon(Icons.message),
                          label: const Text('WhatsApp'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _callDriver(BuildContext context) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: driver.phone);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
      _vibrate();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se puede realizar la llamada')),
        );
      }
    }
  }

  Future<void> _whatsappDriver(BuildContext context) async {
    final String whatsappUrl = 'https://wa.me/${driver.phone.replaceAll('+', '')}';
    final Uri whatsappUri = Uri.parse(whatsappUrl);
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri);
      _vibrate();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('WhatsApp no está instalado')),
        );
      }
    }
  }

  Future<void> _vibrate() async {
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      Vibration.vibrate(duration: 100);
    }
  }

  String _getCarTypeDisplayName(String carType) {
    switch (carType) {
      case 'sedan':
        return 'Sedán';
      case 'suv':
        return 'SUV';
      case 'van':
        return 'Van';
      case 'motorcycle':
        return 'Motocicleta';
      default:
        return carType;
    }
  }

  String _getServiceTypeDisplayName(String serviceType) {
    switch (serviceType) {
      case 'economy':
        return 'Económico';
      case 'standard':
        return 'Estándar';
      case 'premium':
        return 'Premium';
      default:
        return serviceType;
    }
  }
}
