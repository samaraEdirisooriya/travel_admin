import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      // TODO: Implement Auth check logic against Supabase
      // For MVP, we pass it quickly
      await Future.delayed(const Duration(seconds: 1));
      emit(AuthAuthenticated(userId: 'dev_hira_rand'));
    });

    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        // TODO: Implement actual Supabase sign-in
        await Future.delayed(const Duration(seconds: 1));
        emit(AuthAuthenticated(userId: 'dev_hira_rand'));
      } catch (e) {
        emit(AuthError(message: e.toString()));
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      // TODO: Implement Supabase sign-out
      emit(AuthUnauthenticated());
    });
  }
}
