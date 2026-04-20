import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/supabase/supabase_client.dart';
import '../../../core/errors/app_failure.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  @override
  Future<void> signIn(String email, String password) async {
    try {
      final response =
          await SupabaseClientManager.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw const AuthFailure('Failed to sign in');
      }
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<void> signUp(String email, String password) async {
    try {
      final response = await SupabaseClientManager.client.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw const AuthFailure('Failed to sign up');
      }
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await SupabaseClientManager.client.auth.signOut();
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final session = SupabaseClientManager.client.auth.currentSession;
    return session != null;
  }
}
