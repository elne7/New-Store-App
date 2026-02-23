import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/features/login/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.dio) : super(LoginInitial());

  final Dio dio;

  Future<void> login(String username, String password) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    emit(LoginLoading());
    try {
      final response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': username, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );
      if (response.statusCode == 200) {
        await prefs.setString('access_token', response.data['accessToken']);
        emit(LoginSuccess());
      } else {
        emit(LoginFailure('Login failed. Please try again.'));
      }
    } catch (e) {
      emit(LoginFailure(e.toString()));
      print('Login error: $e');
    }
  }
}
