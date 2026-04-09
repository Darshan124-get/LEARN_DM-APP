import 'dart:async';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/home/home_screen.dart';
import 'features/unit/unit_screen.dart';
import 'features/content/content_reader_screen.dart';
import 'features/quiz/quiz_screen.dart';
import 'models/content_model.dart';
import 'models/mcq_model.dart';
import 'features/settings/settings_screen.dart';

import 'core/services/progress_service.dart';
import 'core/services/notification_service.dart';
import 'core/services/connectivity_service.dart';
import 'core/widgets/no_internet_dialog.dart';
import 'ads/admob_service.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/services/analytics_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize only critical services needed for the initial frame
  // This reduces the 'white screen' time significantly.
  final results = await Future.wait([
    Firebase.initializeApp(),
    SharedPreferences.getInstance(),
    ProgressService().init(),
  ]);

  final prefs = results[1] as SharedPreferences;
  final bool seenOnboarding = prefs.getBool('onboarding_seen') ?? false;
  final String initialRoute = seenOnboarding ? '/home' : '/onboarding';

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatefulWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<bool>? _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    _initBackgroundServices();
  }

  Future<void> _initBackgroundServices() async {
    // Non-critical services: initialize in background after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Initialize Analytics
      final analyticsService = AnalyticsService();
      analyticsService.logAppOpen();

      // Initialize Ads
      final admobService = AdmobService();
      await admobService.initialize();
      admobService.loadInterstitialAd();
      admobService.loadRewardedAd();

      // Initialize Notifications
      final notificationService = NotificationService();
      await notificationService.init();

      // Initialize Connectivity
      final connectivityService = ConnectivityService();
      await connectivityService.init();
      _connectivitySubscription = connectivityService.connectivityStream.listen((isConnected) {
        if (!isConnected && _navigatorKey.currentState != null) {
          NoInternetDialog.show(_navigatorKey.currentState!.context);
        }
      });

      // Handle last open date & smart reminders
      final progressService = ProgressService();
      await progressService.updateLastOpenDate();
      if (progressService.areSmartRemindersEnabled()) {
        await notificationService.scheduleSmartAutoReminder(hour: 18, minute: 0);
      }
    });
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Digital Marketing Academy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: widget.initialRoute,
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name) {
          case '/onboarding':
            page = const OnboardingScreen();
            break;
          case '/home':
            page = const HomeScreen();
            break;
          case '/unit-details':
            final args = settings.arguments as Map<String, dynamic>;
            page = UnitScreen(
              unitId: args['unitId'],
              unitTitle: args['unitTitle'],
              description: args['description'],
              progress: args['progress'],
              topics: List<String>.from(args['topics']),
            );
            break;
          case '/topic-content':
            final args = settings.arguments as Map<String, dynamic>;
            page = ContentReaderScreen(
              content: args['content'] as TopicContent,
            );
            break;
          case '/settings':
            page = const SettingsScreen();
            break;
          case '/quiz':
            final args = settings.arguments as Map<String, dynamic>;
            page = QuizScreen(
              unitId: args['unitId'],
              unitTitle: args['unitTitle'],
              questions: args['questions'] as List<McqModel>,
            );
            break;
          default:
            page = const HomeScreen();
        }

        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curve = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );

            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.05, 0.0), // Subtle slide
                end: Offset.zero,
              ).animate(curve),
              child: FadeTransition(
                opacity: curve,
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 450),
        );
      },
    );
  }
}
