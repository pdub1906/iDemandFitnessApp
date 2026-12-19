/// Fill these in once you've created a Supabase project: Project Settings
/// → API → copy the Project URL and the "anon" / "public" key.
///
/// The anon key is safe to ship in the app (it's the public client key,
/// gated by row-level-security policies you set up in Supabase) — never
/// put the `service_role` key here, that one must stay server-side only.
class SupabaseConfig {
  static const String url = 'https://trpbehnzyegxqrlrhvbi.supabase.co';
  static const String anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRycGJlaG56eWVneHFybHJodmJpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODYzNjEwNDksImV4cCI6MjEwMTkzNzA0OX0.2v3E8660X6HM0yWgo5v7CcvL6D3Gf31tvKpBJ5NNu7Y';

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
