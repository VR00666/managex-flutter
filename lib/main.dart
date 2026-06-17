import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:managex/core/theme/app_theme.dart';
import 'package:managex/core/routes/app_routes.dart';
import 'package:managex/providers/task_provider.dart';
import 'package:managex/providers/theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const ManageXApp(),
    ),
  );
}

class ManageXApp extends StatelessWidget {
  const ManageXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'ManageX',
          debugShowCheckedModeBanner: false,
          theme: themeProvider.themeData,
          initialRoute: AppRoutes.onboarding,
          routes: AppRoutes.routes,
        );
      },
    );
  }
}
