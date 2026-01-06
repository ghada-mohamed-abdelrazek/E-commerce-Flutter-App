import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/dio_helper.dart';
import '../../core/network/end_points.dart';
import '../../core/resourses/cache_helper.dart';
import '../model/newuser_model.dart';
import '../model/user_model.dart';


part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confrimpasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  Future<void> login() async {
    try {
      emit(LoginLoading());
      final Response response = await DioHelper.postRequest(
          endPoint: AppEndPoints.login,
          data: {
            "username": userNameController.text.trim(),
            "password": passwordController.text,

          });
      if (response.statusCode == 200 || response.statusCode == 201) {
        UserToken model = UserToken.fromJson(response.data);
        print("=================${response.statusCode}");

        if (model.token != null) {
          await CacheHelper.saveToken(model.token!);
        } else {
          emit(LoginFailure("No Token Found"));
        }
        emit(LoginSuccess());
        print("=================${model.token}");
      } else {
        emit(LoginFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(LoginFailure(e.message ?? ""));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
  Future<void> signup() async {
    try {
      emit(SignUpLoading());
      final Response response = await DioHelper.postRequest(
          endPoint: AppEndPoints.signup,
          data: {
            "id": 0,
            "username":userNameController.text.trim(),
            "email": emailController.text.trim(),
            "password": passwordController.text,
            "password": confrimpasswordController.text
          });
      if (response.statusCode == 200 || response.statusCode == 201) {
        NewUserModel model = NewUserModel.fromJson(response.data);
        print("=================${response.statusCode}");

        if (model.id != null) {
          emit(SignUpSuccess());
          print("================= User ID: ${model.id}");
        } else {
          emit(SignUpFailure("User created but no id returned"));
        }
      } else {
        emit(SignUpFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(SignUpFailure(e.message ?? ""));
    } catch (e) {
      emit(SignUpFailure(e.toString()));
    }
  }

}




