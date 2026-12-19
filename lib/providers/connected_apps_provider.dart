import 'package:flutter/foundation.dart';
import '../models/connected_app.dart';
import '../services/connected_apps_service.dart';

/// State for the Connected Apps screen — one entry per [FitnessProvider],
/// plus which providers are currently enabled server-side.
class ConnectedAppsProvider extends ChangeNotifier {
  Map<FitnessProvider, ConnectedApp> _apps = {
    for (final p in FitnessProvider.values) p: ConnectedApp.disconnected(p),
  };
  Set<FitnessProvider> _enabledProviders = {};
  bool _loading = false;
  String? _error;

  Map<FitnessProvider, ConnectedApp> get apps => _apps;
  bool get loading => _loading;
  String? get error => _error;

  bool isEnabled(FitnessProvider provider) => _enabledProviders.contains(provider);

  Future<void> load() async {
    if (!ConnectedAppsService.isAvailable) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        ConnectedAppsService.fetchAll(),
        ConnectedAppsService.fetchEnabledProviders(),
      ]);
      _apps = results[0] as Map<FitnessProvider, ConnectedApp>;
      _enabledProviders = results[1] as Set<FitnessProvider>;
    } catch (e) {
      _error = 'Could not load connected apps: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> disconnect(FitnessProvider provider) async {
    try {
      await ConnectedAppsService.disconnect(provider);
      _apps[provider] = ConnectedApp.disconnected(provider);
      notifyListeners();
    } catch (e) {
      _error = 'Could not disconnect ${provider.label}: $e';
      notifyListeners();
    }
  }
}
