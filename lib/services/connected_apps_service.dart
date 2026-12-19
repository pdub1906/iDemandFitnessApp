import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/connected_app.dart';

/// Reads/writes the `connected_apps` and `feature_flags` Supabase tables.
/// Connected Apps is entirely account-based (every row is scoped to
/// auth.uid() via RLS) — unlike profile sync, there's no local fallback,
/// since "which fitness apps are connected" only makes sense per-account.
class ConnectedAppsService {
  static bool get isAvailable =>
      SupabaseConfig.isConfigured && Supabase.instance.client.auth.currentUser != null;

  static SupabaseClient get _client => Supabase.instance.client;

  /// One row per [FitnessProvider], defaulting to disconnected for any
  /// provider that doesn't have a row yet (i.e. never connected).
  static Future<Map<FitnessProvider, ConnectedApp>> fetchAll() async {
    final result = <FitnessProvider, ConnectedApp>{
      for (final p in FitnessProvider.values) p: ConnectedApp.disconnected(p),
    };
    final user = _client.auth.currentUser;
    if (user == null) return result;

    final rows = await _client.from('connected_apps').select().eq('user_id', user.id);
    for (final row in rows as List) {
      final app = ConnectedApp.fromRow(row as Map<String, dynamic>);
      result[app.provider] = app;
    }
    return result;
  }

  /// Which providers are switched on server-side (spec section 38). Every
  /// provider is off until its integration phase actually ships — the
  /// Connect button stays disabled ("Coming Soon") until then, even though
  /// the row/UI already exists.
  static Future<Set<FitnessProvider>> fetchEnabledProviders() async {
    final rows = await _client
        .from('feature_flags')
        .select()
        .inFilter('key', [for (final p in FitnessProvider.values) p.featureFlagKey]);
    final enabledKeys = {
      for (final row in rows as List)
        if (row['enabled'] as bool? ?? false) row['key'] as String,
    };
    return FitnessProvider.values
        .where((p) => enabledKeys.contains(p.featureFlagKey))
        .toSet();
  }

  /// Marks a provider disconnected and clears its sync state. Actually
  /// revoking the provider-side OAuth grant happens server-side (the
  /// disconnect-provider Edge Function, not yet built) — this just updates
  /// the status row so the UI reflects it immediately.
  static Future<void> disconnect(FitnessProvider provider) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client.from('connected_apps').upsert({
      'user_id': user.id,
      'provider': provider.id,
      'connected': false,
      'sync_status': SyncStatus.idle.id,
      'updated_at': DateTime.now().toIso8601String(),
    }, onConflict: 'user_id,provider');
  }
}
