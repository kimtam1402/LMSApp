import 'dart:async';

import 'package:flutter_application_1/bloc/auth/auth_bloc.dart';
import 'package:flutter_application_1/bloc/auth/auth_state.dart';
import 'package:flutter_application_1/bloc/profile/profile_event.dart';
import 'package:flutter_application_1/bloc/profile/profile_state.dart';
import 'package:flutter_application_1/models/profile_model.dart';
import 'package:flutter_application_1/repositories/auth_repository.dart';
import 'package:flutter_application_1/services/cloudinary_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthBloc _authBloc;
  final AuthRepository _authRepository;
  late final StreamSubscription<AuthState> _authSubscription;
  final CloudinaryService _cloudinaryService;

  ProfileBloc({
    required AuthBloc authBloc,
    AuthRepository? authRepository,
    CloudinaryService? cloudinaryService,
  })  : _authBloc = authBloc,
        _authRepository = authRepository ?? AuthRepository(),
        _cloudinaryService = cloudinaryService ?? CloudinaryService(),
        super(const ProfileState()) {
    on<LoadProfile>(_onLoadProfile);
    on<UpdateProfileRequested>(_onUpdateProfileRequested);
    on<UpdateProfilePhotoRequested>(_onUpdateProfilePhotoRequested);

    _authSubscription = _authBloc.stream.listen((authState) {
      if (authState.userModel != null) {
        add(LoadProfile());
      }
    });

    if (_authBloc.state.userModel != null) {
      add(LoadProfile());
    }
  }

  Future<void> _onLoadProfile(
    LoadProfile event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final userModel = _authBloc.state.userModel;

      if (userModel != null) {
        final profile = ProfileModel(
          fullName: userModel.fullName ?? '',
          email: userModel.email,
          photoUrl: userModel.photoUrl,
          phoneNumber: userModel.phoneNumber,
          bio: userModel.bio,
          stats: const ProfileStats(
            coursesCount: 0,
            hoursSpent: 0,
            successRate: 0,
          ),
        );

        emit(state.copyWith(isLoading: false, profile: profile));
      } else {
        emit(state.copyWith(isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onUpdateProfileRequested(
    UpdateProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      await _authRepository.updateProfile(
        fullName: event.fullName,
        photoUrl: event.photoUrl,
        phoneNumber: event.phoneNumber,
        bio: event.bio,
      );

      if (state.profile != null) {
        final updatedProfile = state.profile!.copyWith(
          fullName: event.fullName,
          photoUrl: event.photoUrl,
          phoneNumber: event.phoneNumber,
          bio: event.bio,
        );

        emit(state.copyWith(isLoading: false, profile: updatedProfile));
      } else {
        emit(state.copyWith(isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onUpdateProfilePhotoRequested(
    UpdateProfilePhotoRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(state.copyWith(isPhotoUploading: true, error: null));

      final photoUrl = await _cloudinaryService.uploadImage(event.photoPath, 'profile_picture');

      add(
        UpdateProfileRequested(
          fullName: state.profile?.fullName,
          phoneNumber: state.profile?.phoneNumber,
          bio: state.profile?.bio,
          photoUrl: photoUrl,
        ),
      );

      emit(state.copyWith(isPhotoUploading: false));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isPhotoUploading: false));
    }
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    return super.close();
  }
}