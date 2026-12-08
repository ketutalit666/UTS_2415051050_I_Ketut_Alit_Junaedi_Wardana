
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Mengambil session pengguna
  Session? get currentSession => _supabase.auth.currentSession;

  // Mengambil data pengguna
  User? get currentUser => _supabase.auth.currentUser;

  // Memantau perubahan status autentikasi
  Stream<AuthState> get authStateChanges =>
      _supabase.auth.onAuthStateChange;

  // Registrasi akun baru
  Future<AuthResponse> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    return await _supabase.auth.signUp(
      email: email.trim(),
      password: password,
      data: {
        'full_name': name.trim(),
      },
    );
  }

  // Login pengguna
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  // Logout pengguna
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
