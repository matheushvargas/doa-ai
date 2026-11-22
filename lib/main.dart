import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'repositories/doacao_repository.dart';

void main() {
  final repository = DoacaoRepository();
  runApp(DoaAiApp(repository: repository));
}

class DoaAiApp extends StatelessWidget {
  final DoacaoRepository repository;

  const DoaAiApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.buildRoutes(repository),
    );
  }
}
