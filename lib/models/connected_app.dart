/// Fitness/health platforms the app can sync with. Mirrors the `provider`
/// check constraint on the `connected_apps` Supabase table (spec section 6).
enum FitnessProvider {
  appleHealth,
  appleWatch,
  strava,
  garmin,
  whoop,
  oura,
  fitbit,
  healthConnect,
}

extension FitnessProviderInfo on FitnessProvider {
  /// The exact string stored in Supabase — must match the table's check
  /// constraint and the feature-flag keys.
  String get id {
    switch (this) {
      case FitnessProvider.appleHealth:
        return 'apple_health';
      case FitnessProvider.appleWatch:
        return 'apple_watch';
      case FitnessProvider.strava:
        return 'strava';
      case FitnessProvider.garmin:
        return 'garmin';
      case FitnessProvider.whoop:
        return 'whoop';
      case FitnessProvider.oura:
        return 'oura';
      case FitnessProvider.fitbit:
        return 'fitbit';
      case FitnessProvider.healthConnect:
        return 'health_connect';
    }
  }

  String get label {
    switch (this) {
      case FitnessProvider.appleHealth:
        return 'Apple Health';
      case FitnessProvider.appleWatch:
        return 'Apple Watch';
      case FitnessProvider.strava:
        return 'Strava';
      case FitnessProvider.garmin:
        return 'Garmin Connect';
      case FitnessProvider.whoop:
        return 'WHOOP';
      case FitnessProvider.oura:
        return 'Oura';
      case FitnessProvider.fitbit:
        return 'Fitbit';
      case FitnessProvider.healthConnect:
        return 'Health Connect';
    }
  }

  /// The `feature_flags.key` gating this provider's Connect button.
  String get featureFlagKey => '${id}_enabled';

  static FitnessProvider fromId(String id) => FitnessProvider.values.firstWhere(
        (p) => p.id == id,
        orElse: () => FitnessProvider.appleHealth,
      );
}

enum SyncStatus { idle, syncing, success, error, needsReauth }

extension SyncStatusInfo on SyncStatus {
  String get id {
    switch (this) {
      case SyncStatus.idle:
        return 'idle';
      case SyncStatus.syncing:
        return 'syncing';
      case SyncStatus.success:
        return 'success';
      case SyncStatus.error:
        return 'error';
      case SyncStatus.needsReauth:
        return 'needs_reauth';
    }
  }

  static SyncStatus fromId(String id) => SyncStatus.values.firstWhere(
        (s) => s.id == id,
        orElse: () => SyncStatus.idle,
      );
}

/// A user's connection state for one [FitnessProvider], mirroring one row
/// of the `connected_apps` table.
class ConnectedApp {
  final FitnessProvider provider;
  final bool connected;
  final DateTime? connectedAt;
  final DateTime? lastSyncAt;
  final SyncStatus syncStatus;

  const ConnectedApp({
    required this.provider,
    this.connected = false,
    this.connectedAt,
    this.lastSyncAt,
    this.syncStatus = SyncStatus.idle,
  });

  factory ConnectedApp.disconnected(FitnessProvider provider) =>
      ConnectedApp(provider: provider);

  factory ConnectedApp.fromRow(Map<String, dynamic> row) => ConnectedApp(
        provider: FitnessProviderInfo.fromId(row['provider'] as String),
        connected: row['connected'] as bool? ?? false,
        connectedAt: row['connected_at'] != null
            ? DateTime.tryParse(row['connected_at'] as String)
            : null,
        lastSyncAt: row['last_sync_at'] != null
            ? DateTime.tryParse(row['last_sync_at'] as String)
            : null,
        syncStatus: SyncStatusInfo.fromId(row['sync_status'] as String? ?? 'idle'),
      );
}
