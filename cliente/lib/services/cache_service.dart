import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/zone.dart';
import '../models/driver.dart';

class CacheService {
  static const String _zonesKey = 'cached_zones';
  static const String _driversKeyPrefix = 'cached_drivers_';
  static const Duration _cacheDuration = Duration(minutes: 15);

  Future<void> cacheZones(List<Zone> zones) async {
    final prefs = await SharedPreferences.getInstance();
    final zonesJson = zones.map((zone) => zone.toJson()).toList();
    final cacheData = {
      'data': zonesJson,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await prefs.setString(_zonesKey, json.encode(cacheData));
  }

  Future<List<Zone>?> getCachedZones() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedString = prefs.getString(_zonesKey);
    if (cachedString == null) return null;

    try {
      final cacheData = json.decode(cachedString);
      final timestamp = DateTime.fromMillisecondsSinceEpoch(cacheData['timestamp']);
      if (DateTime.now().difference(timestamp) > _cacheDuration) {
        return null; // Cache expired
      }

      final zonesJson = cacheData['data'] as List;
      return zonesJson.map((json) => Zone.fromJson(json)).toList();
    } catch (e) {
      return null; // Invalid cache
    }
  }

  Future<void> cacheDrivers(String zoneId, List<Driver> drivers) async {
    final prefs = await SharedPreferences.getInstance();
    final driversJson = drivers.map((driver) => driver.toJson()).toList();
    final cacheData = {
      'data': driversJson,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await prefs.setString('$_driversKeyPrefix$zoneId', json.encode(cacheData));
  }

  Future<List<Driver>?> getCachedDrivers(String zoneId) async {
    final prefs = await SharedPreferences.getInstance();
    final cachedString = prefs.getString('$_driversKeyPrefix$zoneId');
    if (cachedString == null) return null;

    try {
      final cacheData = json.decode(cachedString);
      final timestamp = DateTime.fromMillisecondsSinceEpoch(cacheData['timestamp']);
      if (DateTime.now().difference(timestamp) > _cacheDuration) {
        return null; // Cache expired
      }

      final driversJson = cacheData['data'] as List;
      return driversJson.map((json) => Driver.fromJson(json)).toList();
    } catch (e) {
      return null; // Invalid cache
    }
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    for (final key in keys) {
      if (key.startsWith(_driversKeyPrefix) || key == _zonesKey) {
        await prefs.remove(key);
      }
    }
  }
}