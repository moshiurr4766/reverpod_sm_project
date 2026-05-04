import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_project/core/constants/app_strings.dart';
import 'package:riverpod_sm_project/core/routes/app_routes.dart';
import 'package:riverpod_sm_project/shared/providers/loading_provider.dart';
import 'package:riverpod_sm_project/features/auth/providers/auth_provider.dart';
import 'package:riverpod_sm_project/features/auth/widgets/login_form.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(loadingProvider);

    ref.listen<AuthState>(authStateProvider, (previous, next) {
      if (next.status == AuthStatus.authenticated) {
        Navigator.pushReplacementNamed(context, AppRoutes.products);
      }
      if (next.status == AuthStatus.error && next.errorMessage != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.loginTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Welcome back',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('Sign in to continue to Riverpod Shop.'),
            const SizedBox(height: 32),
            LoginForm(
              isLoading: isLoading,
              onLogin: (email, password) {
                ref.read(authStateProvider.notifier).login(email, password);
              },
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.register);
              },
              child: const Text('Don\'t have an account? Register'),
            ),
            if (isLoading) const LinearProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
