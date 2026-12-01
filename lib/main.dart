import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'data/transaction_store.dart';
import 'screens/app_shell.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await TransactionStore.instance.init();
  runApp(const AllowanceTrackerApp());
}

class AllowanceTrackerApp extends StatelessWidget {
  const AllowanceTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Allowance Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system, // follows the phone's light/dark setting
      home: const AppShell(),
    );
  }
}