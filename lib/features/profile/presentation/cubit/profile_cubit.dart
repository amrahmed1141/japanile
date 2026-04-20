import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/profile_repo.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo profileRepo;

  ProfileCubit({required this.profileRepo}) : super(ProfileInitial());

  Future<void> loadProfile() async {
    emit(ProfileLoading());
    try {
      final profile = await profileRepo.getProfile();
      emit(ProfileLoaded(profile: profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> updateProfile(String? fullName, String? avatarUrl) async {
    try {
      await profileRepo.updateProfile(fullName, avatarUrl);
      await loadProfile();
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
