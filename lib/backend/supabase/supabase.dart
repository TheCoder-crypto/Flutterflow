import 'package:supabase_flutter/supabase_flutter.dart' hide Provider;

export 'database/database.dart';

const _kSupabaseUrl = 'https://kmvlarfdjlrwkjohagsq.supabase.co';
const _kSupabaseAnonKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImttdmxhcmZkamxyd2tqb2hhZ3NxIiwicm9sZSI6ImFub24iLCJpYXQiOjE2OTU4NTM3NjgsImV4cCI6MjAxMTQyOTc2OH0.C-dKlfJpN4O5C06Ms7ahGfvmngHKJ1dSMKB4BeM89xU';

class SupaFlow {
  SupaFlow._();

  static SupaFlow? _instance;
  static SupaFlow get instance => _instance ??= SupaFlow._();

  final _supabase = Supabase.instance.client;
  static SupabaseClient get client => instance._supabase;

  static Future initialize() => Supabase.initialize(
        url: _kSupabaseUrl,
        anonKey: _kSupabaseAnonKey,
        debug: false,
      );
}
