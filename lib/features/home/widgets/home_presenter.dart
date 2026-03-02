import 'package:flutter/material.dart';

/// Presenter: receives data and events from container; renders UI and sends events back.
class HomePresenter extends StatelessWidget {
  const HomePresenter({
    super.key,
    required this.onNavigateToProfile,
    required this.onNavigateToLogin,
  });

  final VoidCallback onNavigateToProfile;
  final VoidCallback onNavigateToLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Home Screen'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onNavigateToProfile,
              child: const Text('Go to Profile'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: onNavigateToLogin,
              child: const Text('Go to Login'),
            ),
          ],
        ),
      ),
    );
  }
}
