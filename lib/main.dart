import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_registration/features/welcome/welcome_screen.dart';
import 'package:new_registration/features/auth/data/user_model.dart';
import 'package:new_registration/features/auth/infrastructure/auth_service.dart';
import 'package:new_registration/features/home/counter_page.dart';

import 'features/auth/application/auth_provider.dart';

final counterProvider = StateProvider<int>((ref) => 0);
final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthNotifier(authService);
});

class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Counter App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: user == null ? const WelcomeScreen() : const CounterPage(),
    );
  }
}

void main() {
  runApp(const ProviderScope(child: MyApp()));
}
