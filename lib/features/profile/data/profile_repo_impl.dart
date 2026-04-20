import '../../../../core/supabase/supabase_client.dart';
import '../../../../core/errors/app_failure.dart';
import 'models/profile.dart';
import 'profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  @override
  Future<Profile> getProfile() async {
    try {
      final user = SupabaseClientManager.client.auth.currentUser;
      if (user == null) {
        throw const AuthFailure('User not logged in');
      }

      final response = await SupabaseClientManager.client
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      return Profile.fromJson(response);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> updateProfile(String? fullName, String? avatarUrl) async {
    try {
      final user = SupabaseClientManager.client.auth.currentUser;
      if (user == null) {
        throw const AuthFailure('User not logged in');
      }

      final updates = <String, dynamic>{};
      if (fullName != null) updates['full_name'] = fullName;
      if (avatarUrl != null) updates['avatar_url'] = avatarUrl;

      await SupabaseClientManager.client
          .from('profiles')
          .update(updates)
          .eq('id', user.id);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
