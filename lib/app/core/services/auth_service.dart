import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';
import 'package:get/get.dart';

class AuthService {
  final SupabaseClient _client =
      Get.find<SupabaseService>().client;

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<AuthResponse> register({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
    );
  }

  User? get currentUser => _client.auth.currentUser;

  Future<void> logout() async {
    await _client.auth.signOut();
  }
}
