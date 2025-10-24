import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vibration/vibration.dart';
import 'package:provider/provider.dart';
import '../models/driver.dart';
import '../providers/app_provider.dart';
import '../screens/driver_profile_screen.dart';

class DriverCard extends StatefulWidget {
  final Driver driver;

  const DriverCard({
    super.key,
    required this.driver,
  });

  @override
  State<DriverCard> createState() => _DriverCardState();
}

class _DriverCardState extends State<DriverCard> {
  bool _isImageLoading = true;

  @override
  void initState() {
    super.initState();
    // Preload image
    _preloadImage();
  }

  Future<void> _preloadImage() async {
    try {
      final image = NetworkImage(widget.driver.profileImageUrl);
      await precacheImage(image, context);
      if (mounted) {
        setState(() {
          _isImageLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isImageLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Only rebuild when driver data changes, not when app provider changes
    return Selector<AppProvider, Driver>(
      selector: (_, provider) => widget.driver, // Always return the same driver
      builder: (context, selectedDriver, child) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha:0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.3),
                blurRadius: 10,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DriverProfileScreen(driver: selectedDriver),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    // Driver profile image with optimized loading
                    _isImageLoading
                        ? Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha:0.1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha:0.2),
                                width: 1,
                              ),
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF007AFF)),
                              ),
                            ),
                          )
                        : Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha:0.2),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha:0.3),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(selectedDriver.profileImageUrl),
                              onBackgroundImageError: (error, stackTrace) {
                                // Fallback handled by precaching
                              },
                              child: const Icon(Icons.person, size: 30, color: Colors.white),
                            ),
                          ),
                    const SizedBox(width: 20),
                    // Driver info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedDriver.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.phone,
                                size: 16,
                                color: const Color(0xFF007AFF),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                selectedDriver.phone,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha:0.7),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: selectedDriver.status == 'available'
                                      ? Colors.green.withValues(alpha: 0.1)
                                      : Colors.orange.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  selectedDriver.status == 'available' ? 'Disponible' : 'Ocupado',
                                  style: TextStyle(
                                    color: selectedDriver.status == 'available' ? Colors.green : Colors.orange,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const SizedBox(width: 2),
                                  Text(
                                    selectedDriver.rating.toString(),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${_getCarTypeDisplayName(selectedDriver.carType)} • ${selectedDriver.carModel}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha:0.5),
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Action buttons
                    Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha:0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            onPressed: () => _callDriver(context, selectedDriver),
                            icon: const Icon(Icons.call, color: Colors.green),
                            tooltip: 'Llamar',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF25D366).withValues(alpha:0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            onPressed: () => _whatsappDriver(context, selectedDriver),
                            icon: const Icon(Icons.message, color: Color(0xFF25D366)),
                            tooltip: 'WhatsApp',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _callDriver(BuildContext context, Driver driver) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: driver.phone);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
      _vibrate();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to make phone call')),
        );
      }
    }
  }

  Future<void> _whatsappDriver(BuildContext context, Driver driver) async {
    final String whatsappUrl = 'https://wa.me/${driver.phone.replaceAll('+', '')}';
    final Uri whatsappUri = Uri.parse(whatsappUrl);
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri);
      _vibrate();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('WhatsApp not installed')),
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
}