import 'package:flutter/material.dart';

import '../main.dart';
import '../widgets/common.dart';

/// Intentionally empty for Sprint 1.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const BrandTitle(),
        actions: [
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.login,
              (_) => false,
            ),
          ),
        ],
      ),
      body: const SizedBox.expand(),
    );
  }
}
