import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/dashboard/bloc/dashboard_bloc.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'core/theme/theme_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TravelAdminApp());
}

class TravelAdminApp extends StatelessWidget {
  const TravelAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc()..add(AuthCheckRequested()),
        ),
        BlocProvider<DashboardBloc>(create: (_) => DashboardBloc()),
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              return MaterialApp(
                title: 'RAND Ops Core',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                home: _getHomeByAuthState(authState),
                debugShowCheckedModeBanner: false,
              );
            },
          );
        },
      ),
    );
  }

  Widget _getHomeByAuthState(AuthState state) {
    if (state is AuthAuthenticated) {
      return const DashboardScreen();
    } else if (state is AuthUnauthenticated || state is AuthError) {
      // Return Login Screen when implemented
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('RAND Ops Core Auth'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // ScaffoldMessenger.of(context).showSnackBar(...); // Needs context handling
                },
                child: const Text('Login Default (WIP)'),
              ),
            ],
          ),
        ),
      );
    }
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
