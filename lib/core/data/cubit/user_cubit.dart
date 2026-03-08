// ignore_for_file: strict_top_level_inference, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_api/core/utils/pret_helper.dart';
import 'package:tech_api/data/cubit/user_state.dart';
import 'package:tech_api/data/models/SignInModel.dart';
import 'package:tech_api/data/models/UserProfileModel.dart';
import 'package:tech_api/data/web_services/api_error.dart';
import 'package:tech_api/data/web_services/api_services.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());
  final ApiService apiService = ApiService();
  final PrefHelper prefHelper = PrefHelper();
  late SignInModel user;
  late UserProfileModel userProfile;
  //Sign in Form key
  GlobalKey<FormState> signInFormKey = GlobalKey();
  //Sign in email
  TextEditingController signInEmail = TextEditingController(
    text: 'user@example.com',
  );
  //Sign in password
  TextEditingController signInPassword = TextEditingController(
    text: 'Password123',
  );
  //Sign Up Form key
  GlobalKey<FormState> signUpFormKey = GlobalKey();
  //Profile Pic
  //XFile? profilePic;
  //Sign up name
  TextEditingController signUpName = TextEditingController();
  //Sign up phone number
  TextEditingController signUpPhoneNumber = TextEditingController();
  //Sign up email
  TextEditingController signUpEmail = TextEditingController();
  //Sign up password
  TextEditingController signUpPassword = TextEditingController();
  //Sign up confirm password
  TextEditingController confirmPassword = TextEditingController();
  // storeImage(XFile image) {
  //   profilePic = image;
  //   emit(storImage());
  // }

  signIn() async {
    try {
      emit(signInLoading());
      final response = await apiService.post('auth/login', {
        "email": signInEmail.text,
        "password": signInPassword.text,
      });
      user = SignInModel.fromJson(response);
      await PrefHelper.saveToken(user.token!);
      await PrefHelper.saveUserId(user.user!.id!);
      emit(signInSuccess());
    } catch (e) {
      emit(signInFaliur(message: e.toString()));
      if (e is ApiError) {
        print(e.message);
      }
    }
  }

  getUser() async {
    try {
      emit(getUserLoading());
      final id = await PrefHelper.getUserId();
      final response = await apiService.get('users/$id');
      userProfile = UserProfileModel.fromJson(response);
      emit(getUserSuccess());
    } catch (e) {
      emit(getUserFaliur(message: e.toString()));
      if (e is ApiError) {
        print(e.message);
      }
    }
  }
}
