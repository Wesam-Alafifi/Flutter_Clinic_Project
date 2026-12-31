import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ألوان التطبيق الحالية حسب الثيم
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Text(
          'سجل التقارير',
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}