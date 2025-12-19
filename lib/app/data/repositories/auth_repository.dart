import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/supabase_service.dart';

class AuthRepository {
  final AuthService _authService = Get.find<AuthService>();
  final SupabaseClient _client =
      Get.find<SupabaseService>().client;
  
  Future<void> login({
    required String email,
    required String password,
  }) async {
    final res = await _authService.login(
      email: email,
      password: password,
    );

    if (res.user == null) {
      throw Exception('Email atau password salah');
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // 1. Register ke Supabase Auth
    final res = await _authService.register(
      email: email,
      password: password,
    );

    final user = res.user;
    if (user == null) {
      throw Exception('Register gagal');
    }

    // 2. Insert ke table users
    await _client.from('users').insert({
      'id': user.id,
      'name': name,
      'email': email,
    });
  }
}
