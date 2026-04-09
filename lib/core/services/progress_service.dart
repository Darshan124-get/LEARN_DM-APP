import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ProgressService extends ChangeNotifier {
  static final ProgressService _instance = ProgressService._internal();
  factory ProgressService() => _instance;
  ProgressService._internal();

  late SharedPreferences _prefs;
  bool _isInitialized = false;

  // In-memory caches
  Set<String> _completedTopicsCache = {};
  Set<String> _bookmarkedTopicsCache = {};
  Map<String, int> _quizScoresCache = {};

  Future<void> init() async {
    if (_isInitialized) return;
    _prefs = await SharedPreferences.getInstance();
    
    // Load caches
    _completedTopicsCache = _prefs.getStringList(_completedTopicsKey)?.toSet() ?? {};
    _bookmarkedTopicsCache = _prefs.getStringList(_bookmarkedTopicsKey)?.toSet() ?? {};
    
    final String? quizScoresJson = _prefs.getString(_quizScoresKey);
    if (quizScoresJson != null) {
      try {
        _quizScoresCache = Map<String, int>.from(json.decode(quizScoresJson));
      } catch (e) {
        _quizScoresCache = {};
      }
    }
    
    _isInitialized = true;
    notifyListeners();
  }

  // Keys
  static const String _completedTopicsKey = 'completed_topics';
  static const String _bookmarkedTopicsKey = 'bookmarked_topics';
  static const String _quizScoresKey = 'quiz_scores';
  static const String _fontSizeKey = 'font_size_multiplier';
  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _notificationHourKey = 'notification_hour';
  static const String _notificationMinuteKey = 'notification_minute';
  static const String _lastOpenDateKey = 'last_open_date';


  // Settings
  double getFontSizeMultiplier() {
    return _prefs.getDouble(_fontSizeKey) ?? 1.0;
  }

  Future<void> setFontSizeMultiplier(double value) async {
    await _prefs.setDouble(_fontSizeKey, value);
    notifyListeners();
  }

  bool areNotificationsEnabled() {
    return _prefs.getBool(_notificationsEnabledKey) ?? false;
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await _prefs.setBool(_notificationsEnabledKey, value);
    notifyListeners();
  }

  int getNotificationHour() {
    return _prefs.getInt(_notificationHourKey) ?? 19; // Default 7 PM
  }

  int getNotificationMinute() {
    return _prefs.getInt(_notificationMinuteKey) ?? 0;
  }

  Future<void> setNotificationTime(int hour, int minute) async {
    await _prefs.setInt(_notificationHourKey, hour);
    await _prefs.setInt(_notificationMinuteKey, minute);
    notifyListeners();
  }

  bool areSmartRemindersEnabled() {
    return true; // Always enabled for app promotion
  }

  String? getLastOpenDate() {
    return _prefs.getString(_lastOpenDateKey);
  }

  Future<void> updateLastOpenDate() async {
    final String today = DateTime.now().toIso8601String().split('T')[0];
    await _prefs.setString(_lastOpenDateKey, today);
    // Don't necessarily need notifyListeners here as it's background
  }

  // Topic Completion
  Set<String> getCompletedTopics() {
    return _completedTopicsCache;
  }

  bool isTopicCompleted(String topicId) {
    return _completedTopicsCache.contains(topicId);
  }

  Future<void> markTopicAsCompleted(String topicId) async {
    if (_completedTopicsCache.contains(topicId)) return;
    _completedTopicsCache.add(topicId);
    await _prefs.setStringList(_completedTopicsKey, _completedTopicsCache.toList());
    notifyListeners();
  }

  // Bookmarks
  Set<String> getBookmarkedTopics() {
    return _bookmarkedTopicsCache;
  }

  bool isTopicBookmarked(String topicId) {
    return _bookmarkedTopicsCache.contains(topicId);
  }

  Future<void> toggleBookmark(String topicId) async {
    if (_bookmarkedTopicsCache.contains(topicId)) {
      _bookmarkedTopicsCache.remove(topicId);
    } else {
      _bookmarkedTopicsCache.add(topicId);
    }
    await _prefs.setStringList(_bookmarkedTopicsKey, _bookmarkedTopicsCache.toList());
    notifyListeners();
  }

  // Quiz Scores
  Map<String, int> getQuizScores() {
    return _quizScoresCache;
  }

  int getQuizScore(String unitId) {
    return _quizScoresCache[unitId] ?? -1;
  }

  Future<void> saveQuizScore(String unitId, int score) async {
    _quizScoresCache[unitId] = score;
    await _prefs.setString(_quizScoresKey, json.encode(_quizScoresCache));
    notifyListeners();
  }

  // Logic for Locking/Unlocking
  bool isUnitUnlocked(int unitIndex) {
    if (unitIndex == 0) return true; // First unit is always unlocked
    if (isUnitUnlockedViaAd(unitIndex)) return true;
    
    // Check if the previous unit's quiz was passed (score >= 70)
    final String prevUnitId = 'Unit $unitIndex';
    final int score = getQuizScore(prevUnitId);
    return score >= 70;
  }

  bool isTopicUnlocked(String unitId, int topicIndex, List<String> unitTopics) {
    if (topicIndex == 0) return true; // First topic is always unlocked
    
    final String topicId = unitTopics[topicIndex];
    if (isTopicUnlockedViaAd(topicId)) return true;

    // Check if the previous topic in this unit was completed
    return isTopicCompleted(unitTopics[topicIndex - 1]);
  }

  // Ad-based Unlocking
  bool isUnitUnlockedViaAd(int unitIndex) {
    return _prefs.getBool('unit_unlocked_ad_$unitIndex') ?? false;
  }

  Future<void> unlockUnitViaAd(int unitIndex) async {
    await _prefs.setBool('unit_unlocked_ad_$unitIndex', true);
    notifyListeners();
  }

  bool isTopicUnlockedViaAd(String topicId) {
    return _prefs.getBool('topic_unlocked_ad_$topicId') ?? false;
  }

  Future<void> unlockTopicViaAd(String topicId) async {
    await _prefs.setBool('topic_unlocked_ad_$topicId', true);
    notifyListeners();
  }


  double calculateUnitProgress(List<String> topicTitles) {
    if (topicTitles.isEmpty) return 0.0;
    int count = 0;
    for (var title in topicTitles) {
      if (_completedTopicsCache.contains(title)) count++;
    }
    return count / topicTitles.length;
  }

  double calculateOverallProgress(List<List<String>> allUnitTopics) {
    int totalTopics = 0;
    int completedTopicsCount = 0;

    for (var unitTopics in allUnitTopics) {
      totalTopics += unitTopics.length;
      for (var title in unitTopics) {
        if (_completedTopicsCache.contains(title)) completedTopicsCount++;
      }
    }

    if (totalTopics == 0) return 0.0;
    return completedTopicsCount / totalTopics;
  }
}

