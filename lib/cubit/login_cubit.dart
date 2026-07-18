import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_task/data/user_data.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login(String email, String password) {
  emit(LoginLoading());

  Future.delayed(const Duration(seconds: 2), () {
    print("Entered Email: '$email'");
    print("Entered Password: '$password'");

    print("Saved Email: '${UserData.email}'");
    print("Saved Password: '${UserData.password}'");
    

    if (email.trim() == UserData.email.trim() &&
        password.trim() == UserData.password.trim()) {
      emit(LoginSuccess());
    } else {
      emit(LoginFailure("Invalid email or password"));
    }
  });
}
}

