import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/connected_app.dart';
import '../providers/connected_apps_provider.dart';
import '../theme/app_colors.dart';
import 'account_screen.dart';

const _providerIcons = {
  FitnessProvider.appleHealth: Icons.favorite,
  FitnessProvider.appleWatch: Icons.watch,
  FitnessProvider.strava: Icons.directions_run,
  FitnessProvider.garmin: Icons.gps_fixed,
  FitnessProvider.whoop: Icons.monitor_heart,
  FitnessProvider.oura: Icons.circle_outlined,
  FitnessProvider.fitbit: Icons.fitness_center,
  FitnessProvider.healthConnect: Icons.health_and_safety,
};

/// Profile → Connected Apps (spec section 3). Lets the user see/manage
/// which fitness platforms are linked. Every provider is real UI wired to
/// the live `connected_apps` table, but Connect stays disabled
/// ("Coming Soon") until that provider's integration phase actually ships
/// and its feature flag flips on server-side — no fake/stubbed OAuth.
class ConnectedAppsScreen extends StatefulWidget {
  const ConnectedAppsScreen({super.key});

  @override
  State<ConnectedAppsScreen> createState() => _ConnectedAppsScreenState();
}

class _ConnectedAppsScreenState extends State<ConnectedAppsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_signedIn) {
        context.read<ConnectedAppsProvider>().load();
      }
    });
  }

  bool get _signedIn =>
      SupabaseConfig.isConfigured && Supabase.instance.client.auth.currentUser != null;

  @override
  Widget build(BuildContext context) {
    final signedIn = _signedIn;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text('Connected Apps', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: SafeArea(
        child: signedIn ? _buildConnected(context) : _buildSignedOut(context),
      ),
    );
  }

  Widget _buildSignedOut(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sign in to connect fitness apps',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Apple Health, Strava, Garmin and more sync to your account — '
            'sign in first so they can follow you across devices.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountScreen()),
              ),
              child: const Text('Go to Account'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnected(BuildContext context) {
    return Consumer<ConnectedAppsProvider>(
      builder: (context, provider, _) {
        if (provider.loading && provider.apps.values.every((a) => !a.connected)) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: provider.load,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (provider.error != null) ...[
                Text(provider.error!, style: TextStyle(color: Colors.red.shade400)),
                const SizedBox(height: 12),
              ],
              for (final p in FitnessProvider.values) ...[
                _ProviderCard(
                  provider: p,
                  app: provider.apps[p]!,
                  enabled: provider.isEnabled(p),
                  onDisconnect: () => provider.disconnect(p),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final FitnessProvider provider;
  final ConnectedApp app;
  final bool enabled;
  final VoidCallback onDisconnect;

  const _ProviderCard({
    required this.provider,
    required this.app,
    required this.enabled,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: c.fill, borderRadius: BorderRadius.circular(10)),
              child: Icon(_providerIcons[provider], color: c.accent, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(provider.label, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  _StatusLine(app: app, enabled: enabled),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _ActionButtons(app: app, enabled: enabled, onDisconnect: onDisconnect),
          ],
        ),
      ),
    );
  }
}

class _StatusLine extends StatelessWidget {
  final ConnectedApp app;
  final bool enabled;

  const _StatusLine({required this.app, required this.enabled});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    if (!enabled) {
      return Text('Coming Soon', style: TextStyle(color: c.faint));
    }
    if (app.syncStatus == SyncStatus.needsReauth) {
      return Text('Needs reauthorization', style: TextStyle(color: c.warm));
    }
    if (app.syncStatus == SyncStatus.error) {
      return Text('Sync error', style: TextStyle(color: Colors.red.shade400));
    }
    if (!app.connected) {
      return Text('Not Connected', style: TextStyle(color: c.muted));
    }
    final lastSync = app.lastSyncAt;
    return Text(
      lastSync != null ? 'Connected · Last Sync: ${_formatSync(lastSync)}' : 'Connected',
      style: TextStyle(color: c.green),
    );
  }

  static String _formatSync(DateTime dt) {
    final now = DateTime.now();
    final isToday = dt.year == now.year && dt.month == now.month && dt.day == now.day;
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    final time = '$hour:$minute $ampm';
    return isToday ? 'Today $time' : '${dt.month}/${dt.day} $time';
  }
}

class _ActionButtons extends StatelessWidget {
  final ConnectedApp app;
  final bool enabled;
  final VoidCallback onDisconnect;

  const _ActionButtons({required this.app, required this.enabled, required this.onDisconnect});

  @override
  Widget build(BuildContext context) {
    if (!enabled) {
      return OutlinedButton(onPressed: null, child: const Text('Connect'));
    }
    if (!app.connected) {
      // Real OAuth/HealthKit wiring lands with each provider's own phase —
      // intentionally not implemented here yet.
      return OutlinedButton(onPressed: null, child: const Text('Connect'));
    }
    return TextButton(
      onPressed: onDisconnect,
      style: TextButton.styleFrom(foregroundColor: Colors.red.shade400),
      child: const Text('Disconnect'),
    );
  }
}
