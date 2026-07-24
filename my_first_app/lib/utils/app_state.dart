import 'dart:async';
import 'package:flutter/material.dart';
import '../models.dart';
import '../services/api_service.dart';

// ════════════════════════════════════════════════════════
//  APP STATE — Dynamic Data Layer
//
//  This ChangeNotifier holds the single source of truth
//  for all live data in KidCloud. Any widget that calls
//  AppState.of(context) will rebuild automatically when
//  data changes — no manual setState() needed.
//
//  How it makes the app DYNAMIC:
//  - Children list updates → dashboard, map, emergency all
//    rebuild instantly
//  - Emergency state set → red banner appears everywhere
//    simultaneously
//  - Location polling → map pin moves every 8 seconds
//  - Alert count changes → notification badge updates live
//
//  TODO: Replace mock timers with real API/WebSocket calls
// ════════════════════════════════════════════════════════

class AppState extends ChangeNotifier {
  // ── Children ─────────────────────────────────────────
  List<ChildModel> children = List.from(kidsData);

  // ── Emergency / SOS ──────────────────────────────────
  bool  emergency    = false;
  String emergencyChildName = '';

  // ── Unread alert count ────────────────────────────────
  int unreadAlerts = 2;

  // ── Live location polling ─────────────────────────────
  Timer? _locationTimer;

  // ── Mock GPS drift for demo (replace with real API) ───
  double _mockLat = 7.2906;
  double _mockLng = 80.6337;

  AppState() {
    _startLocationPolling();
  }

  // ── Singleton access ──────────────────────────────────
  static AppState of(BuildContext context) =>
      context.findAncestorStateOfType<_AppStateProviderState>()!.state;

  // ── Children CRUD ─────────────────────────────────────
  void addChild(ChildModel c) {
    children = [...children, c];
    notifyListeners();
    // TODO: ApiService.addChild(c.toJson())
  }

  void updateChild(ChildModel updated) {
    children = children.map((c) => c.id == updated.id ? updated : c).toList();
    notifyListeners();
    // TODO: ApiService.updateChild(updated.toJson())
  }

  void deleteChild(int id) {
    children = children.where((c) => c.id != id).toList();
    notifyListeners();
    // TODO: ApiService.deleteChild(id)
  }

  // ── Emergency SOS ─────────────────────────────────────
  void triggerEmergency(String childName) {
    emergency = true;
    emergencyChildName = childName;
    notifyListeners();
  }

  void dismissEmergency() {
    emergency = false;
    emergencyChildName = '';
    notifyListeners();
  }

  // ── Alerts ────────────────────────────────────────────
  void markAlertsRead() {
    unreadAlerts = 0;
    notifyListeners();
  }

  void addAlert() {
    unreadAlerts++;
    notifyListeners();
  }

  // ── Live location polling (mock) ──────────────────────
  // In production: call ApiService.fetchChildLocation(id)
  // every few seconds and update child coordinates
  void _startLocationPolling() {
    _locationTimer = Timer.periodic(const Duration(seconds: 8), (_) {
      // Simulate tiny GPS drift for demo
      _mockLat += (0.001 - (0.002 * (0.5 - (DateTime.now().millisecond / 1000))));
      _mockLng += (0.001 - (0.002 * (0.5 - (DateTime.now().second / 60))));

      // Update first online child's "last seen"
      if (children.isNotEmpty) {
        final updated = children.first.copyWith(last: 'Just now');
        children = children.map((c) => c.id == updated.id ? updated : c).toList();
        notifyListeners();
      }
    });
  }

  // ── Load from backend ─────────────────────────────────
  Future<void> loadFromBackend() async {
    final result = await ApiService.fetchChildren();
    if (result.success && result.data!.isNotEmpty) {
      children = result.data!;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _locationTimer?.cancel();
    super.dispose();
  }
}

// ════════════════════════════════════════════════════════
//  APP STATE PROVIDER
//  Wrap your MaterialApp with this to make all children
//  able to read and react to live data changes.
//
//  Usage in any widget:
//    final state = AppState.of(context);
//    state.children   // live list
//    state.emergency  // true when SOS pressed
// ════════════════════════════════════════════════════════
class AppStateProvider extends StatefulWidget {
  final Widget child;
  const AppStateProvider({super.key, required this.child});

  @override
  State<AppStateProvider> createState() => _AppStateProviderState();
}

class _AppStateProviderState extends State<AppStateProvider> {
  final state = AppState();

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
