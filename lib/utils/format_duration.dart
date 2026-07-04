/// Formats a duration in seconds for display: under 60s shows seconds
/// (e.g. '45s'), 60s and over shows minutes (e.g. '5 min', or '1:30' for
/// a non-exact number of minutes).
String formatDuration(int seconds) {
  if (seconds < 60) return '${seconds}s';
  final m = seconds ~/ 60;
  final s = seconds % 60;
  if (s == 0) return '$m min';
  return '$m:${s.toString().padLeft(2, '0')}';
}
