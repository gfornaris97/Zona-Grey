import 'dart:async';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import '../models/zone.dart';
import '../models/driver.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';

class AppState {
  final List<Zone> zones;
  final List<Driver> drivers;
  final bool isLoading;
  final String? error;
  final bool hasMoreDrivers;
  final int currentPage;
  final String? currentZoneId;

  const AppState({
    this.zones = const [],
    this.drivers = const [],
    this.isLoading = false,
    this.error,
    this.hasMoreDrivers = true,
    this.currentPage = 0,
    this.currentZoneId,
  });

  AppState copyWith({
    List<Zone>? zones,
    List<Driver>? drivers,
    bool? isLoading,
    String? error,
    bool? hasMoreDrivers,
    int? currentPage,
    String? currentZoneId,
  }) {
    return AppState(
      zones: zones ?? this.zones,
      drivers: drivers ?? this.drivers,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      hasMoreDrivers: hasMoreDrivers ?? this.hasMoreDrivers,
      currentPage: currentPage ?? this.currentPage,
      currentZoneId: currentZoneId ?? this.currentZoneId,
    );
  }
}

class AppProvider extends ChangeNotifier {
  static const int _pageSize = 20;
  final ApiService _apiService;
  final CacheService _cacheService;
  final Logger _logger;
  
  AppState _state = const AppState();
  AppState get state => _state;
  
  AppProvider({
    ApiService? apiService,
    CacheService? cacheService,
    Logger? logger,
  })  : _apiService = apiService ?? ApiService(),
        _cacheService = cacheService ?? CacheService(),
        _logger = logger ?? Logger(
          printer: PrettyPrinter(
            methodCount: 0,
            errorMethodCount: 5,
            colors: true,
            printEmojis: true,
          ),
        );

  void _updateState(AppState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> fetchZones() async {
    _updateState(_state.copyWith(
      isLoading: true,
      error: null,
    ));

    try {
      // Try to get cached data first
      final cachedZones = await _cacheService.getCachedZones();
      if (cachedZones != null && cachedZones.isNotEmpty) {
        _updateState(_state.copyWith(
          zones: cachedZones,
          isLoading: false,
        ));
        _logger.i('Loaded ${cachedZones.length} zones from cache');
      }

      // Always try to fetch fresh data
      final freshZones = await _apiService.fetchZones();
      await _cacheService.cacheZones(freshZones);
      
      _updateState(_state.copyWith(
        zones: freshZones,
        isLoading: false,
      ));
      _logger.i('Fetched ${freshZones.length} zones from API');
      
    } catch (e, stackTrace) {
      _logger.e('Error fetching zones', error: e, stackTrace: stackTrace);
      
      // Only show error if we don't have any cached data
      if (_state.zones.isEmpty) {
        _updateState(_state.copyWith(
          isLoading: false,
          error: e.toString(),
        ));
      } else {
        _updateState(_state.copyWith(isLoading: false));
      }
    }
  }

  Future<void> fetchDrivers(String zoneId, {bool loadMore = false}) async {
    if (loadMore && !_state.hasMoreDrivers) return;
    
    final nextPage = loadMore ? _state.currentPage + 1 : 0;
    
    _updateState(_state.copyWith(
      isLoading: true,
      error: null,
      currentZoneId: zoneId,
      currentPage: nextPage,
      drivers: loadMore ? _state.drivers : [],
    ));

    try {
      // Try to get cached data first (only for first page)
      if (!loadMore) {
        final cachedDrivers = await _cacheService.getCachedDrivers(zoneId);
        if (cachedDrivers != null && cachedDrivers.isNotEmpty) {
          _updateState(_state.copyWith(
            drivers: cachedDrivers,
            isLoading: false,
            hasMoreDrivers: true,
          ));
          _logger.i('Loaded ${cachedDrivers.length} drivers from cache for zone $zoneId');
          
          // Continue to fetch fresh data in background
          _fetchFreshDrivers(zoneId, nextPage);
          return;
        }
      }

      // Fetch fresh data from API with pagination
      await _fetchFreshDrivers(zoneId, nextPage);
      
    } catch (e, stackTrace) {
      _logger.e('Error fetching drivers for zone $zoneId', 
          error: e, stackTrace: stackTrace);
          
      _updateState(_state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }
  
  Future<void> _fetchFreshDrivers(String zoneId, int page) async {
    try {
      final newDrivers = await _apiService.fetchDrivers(
        zoneId, 
        page: page,
        pageSize: _pageSize,
      );
      
      final allDrivers = page > 0 
          ? [..._state.drivers, ...newDrivers]
          : newDrivers;
          
      _updateState(_state.copyWith(
        drivers: allDrivers,
        isLoading: false,
        hasMoreDrivers: newDrivers.length >= _pageSize,
      ));
      
      _logger.i('Fetched ${newDrivers.length} drivers for zone $zoneId (page $page)');
      
      // Cache the first page of results
      if (page == 0) {
        await _cacheService.cacheDrivers(zoneId, newDrivers);
      }
    } catch (e, stackTrace) {
      _logger.e('Error in _fetchFreshDrivers', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  void clearDrivers() {
    _updateState(_state.copyWith(
      drivers: [],
      currentZoneId: null,
      currentPage: 0,
      hasMoreDrivers: true,
    ));
  }
  
  void clearError() {
    if (_state.error != null) {
      _updateState(_state.copyWith(error: null));
    }
  }
}