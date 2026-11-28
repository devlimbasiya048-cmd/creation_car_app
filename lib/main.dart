import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'resources/app_colors.dart';
import 'resources/app_constants.dart';
import 'screens/splash_screen.dart';
import 'services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // Unit 6: Auto-seed initial data in Firestore if database is empty
    await DatabaseService.instance.seedDefaultDataIfEmpty();
  } catch (e) {
    debugPrint('Firebase initialize skipped or failed in offline/demo mode: $e');
  }

  runApp(const CreationCarCareApp());
}

class CreationCarCareApp extends StatelessWidget {
  const CreationCarCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundTop,
        primaryColor: AppColors.primaryOrange,

        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryOrange,
          primary: AppColors.primaryOrange,
        ),

        fontFamily: 'Roboto',

        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundTop,
          elevation: 0,
          centerTitle: true,

          iconTheme: IconThemeData(
            color: AppColors.textPrimary,
          ),

          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: const SplashScreen(),
    );
  }
}