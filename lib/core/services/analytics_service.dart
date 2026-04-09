import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  // Log App Opened
  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  // Log Custom Event
  Future<void> logEvent({required String name, Map<String, Object>? parameters}) async {
    await _analytics.logEvent(name: name, parameters: parameters);
  }

  // Log Screen View
  Future<void> logScreenView({required String screenName}) async {
    await _analytics.setCurrentScreen(screenName: screenName);
  }

  // Log Content Interaction
  Future<void> logContentInteraction({required String contentType, required String contentId}) async {
    await _analytics.logSelectContent(
      contentType: contentType,
      itemId: contentId,
    );
  }
}
