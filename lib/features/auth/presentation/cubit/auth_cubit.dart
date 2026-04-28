import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domin/use_cases/login.dart';
import 'package:ecommerce/features/auth/domin/use_cases/register.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit( this.loginUseCase, this.registerUseCase) : super(AuthInitial());
  final Login loginUseCase;
  final Register registerUseCase;

  Future<void> register(RegisterRequest request) async {
    emit(RegisterLoading());

    final result = await registerUseCase(request);
    result.fold(
      (_) => emit(RegisterSuccess()),
      (failure) => emit(RegisterError(failure.massage)),
    );
  }

  Future<void> login(LoginRequest request) async {
    emit(LoginLoading());

    final result = await  loginUseCase(request);
    result.fold(
      (_) => emit(LoginSuccess()),
      (failure) => emit(LoginError(failure.massage)),
    );
  }
}
