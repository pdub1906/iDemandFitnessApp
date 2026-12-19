import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../providers/profile_provider.dart';
import '../services/supabase_profile_sync.dart';

/// A random string for Sign in with Apple's replay-protection nonce.
String _randomNonce([int length = 32]) {
  const charset =
      '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  final random = Random.secure();
  return List.generate(length, (_) => charset[random.nextInt(charset.length)])
      .join();
}

/// Optional account sign-in so a profile can follow the user across
/// devices. The app works fully offline/local without ever visiting this
/// screen — signing in is purely additive.
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _busy = false;
  String? _error;
  String? _info;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  User? get _user =>
      SupabaseConfig.isConfigured ? Supabase.instance.client.auth.currentUser : null;

  Future<void> _signIn({required bool isSignUp}) async {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;
    if (email.isEmpty || password.length < 6) {
      setState(() => _error = 'Enter a valid email and a password of 6+ characters.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    try {
      final auth = Supabase.instance.client.auth;
      final AuthResponse response;
      if (isSignUp) {
        response = await auth.signUp(email: email, password: password);
      } else {
        response = await auth.signInWithPassword(email: email, password: password);
      }
      if (response.session == null) {
        // Email confirmation is required before a session exists — nothing
        // to sync yet. Guide the user back here once they've confirmed.
        setState(() => _info =
            'Check your email to confirm your account, then come back and tap Sign In.');
        return;
      }
      await _syncAfterAuth();
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'Something went wrong: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) {
      setState(() => _error = 'Enter your email above first, then tap "Forgot password?".');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(email);
      if (mounted) {
        setState(() =>
            _info = 'Check your email for a link to reset your password.');
      }
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'Something went wrong: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signInWithApple() async {
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    try {
      final rawNonce = _randomNonce();
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );

      final idToken = credential.identityToken;
      if (idToken == null) {
        setState(() => _error = 'Apple sign-in did not return a token. Try again.');
        return;
      }

      await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );
      await _syncAfterAuth();
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code != AuthorizationErrorCode.canceled) {
        setState(() => _error = 'Apple sign-in failed: ${e.message}');
      }
    } catch (e) {
      setState(() => _error = 'Something went wrong: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// After signing in: if a remote profile already exists (returning on a
  /// new device), pull it down and use it. Otherwise, this is the first
  /// sync for this account — push whatever is on this device up.
  Future<void> _syncAfterAuth() async {
    if (!mounted) return;
    final profileProvider = context.read<ProfileProvider>();
    final remote = await SupabaseProfileSync.pull();
    if (remote != null) {
      await profileProvider.save(remote);
      if (mounted) {
        setState(() => _info = 'Signed in — synced your profile from your account.');
      }
    } else {
      await SupabaseProfileSync.push(profileProvider.profile);
      if (mounted) {
        setState(() =>
            _info = "Signed in — this device's profile is now your account profile.");
      }
    }
  }

  Future<void> _syncNow() async {
    setState(() => _busy = true);
    try {
      await SupabaseProfileSync.push(context.read<ProfileProvider>().profile);
      if (mounted) setState(() => _info = 'Synced.');
    } catch (e) {
      if (mounted) setState(() => _error = 'Sync failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signOut() async {
    setState(() => _busy = true);
    await Supabase.instance.client.auth.signOut();
    if (mounted) {
      setState(() {
        _busy = false;
        _info = null;
        _error = null;
      });
    }
  }

  Future<void> _deleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text(
          'This permanently deletes your account and synced profile. '
          'This cannot be undone. Your workout history stays on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red.shade400)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      await Supabase.instance.client.rpc('delete_user');
      await Supabase.instance.client.auth.signOut();
      if (mounted) {
        setState(() {
          _busy = false;
          _info = null;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = 'Could not delete account: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!SupabaseConfig.isConfigured) {
      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(title: const Text('Account')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              "Account sync isn't configured yet.",
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final user = _user;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text('Account', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: user != null
              ? _SignedInView(
                  email: user.email ?? '',
                  busy: _busy,
                  info: _info,
                  error: _error,
                  onSyncNow: _syncNow,
                  onSignOut: _signOut,
                  onDeleteAccount: _deleteAccount,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sign in to sync your profile',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(
                      'Optional — the app works fully offline without an account. '
                      'Signing in lets your profile follow you to a new device.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _busy ? null : _resetPassword,
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        child: const Text('Forgot password?'),
                      ),
                    ),
                    if (_info != null) ...[
                      Text(_info!, style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 4),
                    ],
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(_error!, style: TextStyle(color: Colors.red.shade400)),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _busy ? null : () => _signIn(isSignUp: false),
                        child: Text(_busy ? 'Please wait…' : 'Sign In'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _busy ? null : () => _signIn(isSignUp: true),
                        child: const Text('Create Account'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text('or',
                              style: Theme.of(context).textTheme.bodyMedium),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: SignInWithAppleButton(
                        onPressed: _busy ? () {} : _signInWithApple,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _SignedInView extends StatelessWidget {
  final String email;
  final bool busy;
  final String? info;
  final String? error;
  final VoidCallback onSyncNow;
  final VoidCallback onSignOut;
  final VoidCallback onDeleteAccount;

  const _SignedInView({
    required this.email,
    required this.busy,
    required this.info,
    required this.error,
    required this.onSyncNow,
    required this.onSignOut,
    required this.onDeleteAccount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Signed in', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(email, style: Theme.of(context).textTheme.bodyMedium),
        if (info != null) ...[
          const SizedBox(height: 12),
          Text(info!, style: Theme.of(context).textTheme.bodyMedium),
        ],
        if (error != null) ...[
          const SizedBox(height: 12),
          Text(error!, style: TextStyle(color: Colors.red.shade400)),
        ],
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: busy ? null : onSyncNow,
            child: Text(busy ? 'Syncing…' : 'Sync Profile Now'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: busy ? null : onSignOut,
            child: const Text('Sign Out'),
          ),
        ),
        const SizedBox(height: 24),
        const Divider(),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: busy ? null : onDeleteAccount,
            style: TextButton.styleFrom(foregroundColor: Colors.red.shade400),
            child: const Text('Delete Account'),
          ),
        ),
      ],
    );
  }
}
