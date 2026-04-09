import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../core/services/analytics_service.dart';
import '../core/services/connectivity_service.dart';

class AdmobService {
  static final AdmobService _instance = AdmobService._internal();
  factory AdmobService() => _instance;
  AdmobService._internal();

  final AnalyticsService _analytics = AnalyticsService();

  bool _isInitialized = false;

  // Use Test IDs in debug mode, Real IDs in release mode
  static const bool _useTestAds = kDebugMode;

  // --- Production IDs (Provided by user) ---
  static const String _prodAndroidBannerId = 'ca-app-pub-5165221633271822/2587638141';
  static const String _prodAndroidInterstitialId = 'ca-app-pub-5165221633271822/7977763875';
  static const String _prodAndroidRewardedId = 'ca-app-pub-5165221633271822/5906134309';

  // --- Test Ad Unit IDs (Google provided) ---
  // Android
  static const String _testAndroidBannerId = 'ca-app-pub-3940256099942544/6300978111';
  static const String _testAndroidInterstitialId = 'ca-app-pub-3940256099942544/1033173712';
  static const String _testAndroidRewardedId = 'ca-app-pub-3940256099942544/5224354917';

  // iOS (Test IDs)
  static const String _testIosBannerId = 'ca-app-pub-3940256099942544/2934735716';
  static const String _testIosInterstitialId = 'ca-app-pub-3940256099942544/4411468910';
  static const String _testIosRewardedId = 'ca-app-pub-3940256099942544/1712485313';

  String get bannerAdUnitId {
    if (_useTestAds) {
      return defaultTargetPlatform == TargetPlatform.android ? _testAndroidBannerId : _testIosBannerId;
    }
    return _prodAndroidBannerId;
  }

  String get interstitialAdUnitId {
    if (_useTestAds) {
      return defaultTargetPlatform == TargetPlatform.android ? _testAndroidInterstitialId : _testIosInterstitialId;
    }
    return _prodAndroidInterstitialId;
  }

  String get rewardedAdUnitId {
    if (_useTestAds) {
      return defaultTargetPlatform == TargetPlatform.android ? _testAndroidRewardedId : _testIosRewardedId;
    }
    return _prodAndroidRewardedId;
  }

  Future<void> initialize() async {
    if (_isInitialized) return;
    await MobileAds.instance.initialize();
    _isInitialized = true;
  }

  // Load a Banner Ad
  BannerAd createBannerAd({required Function(Ad) onAdLoaded, required Function(Ad, LoadAdError) onAdFailed}) {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _analytics.logEvent(name: 'ad_banner_loaded');
          onAdLoaded(ad);
        },
        onAdFailedToLoad: onAdFailed,
      ),
    );
  }

  // Interstitial Ad
  InterstitialAd? _interstitialAd;
  bool _isInterstitialAdLoading = false;

  void loadInterstitialAd() async {
    if (_isInterstitialAdLoading) return;
    if (!await ConnectivityService().hasInternet()) return;
    _isInterstitialAdLoading = true;
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialAdLoading = false;
          _analytics.logEvent(name: 'ad_interstitial_loaded');
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isInterstitialAdLoading = false;
        },
      ),
    );
  }

  void showInterstitialAd({VoidCallback? onDismissed}) {
    if (_interstitialAd == null) {
      loadInterstitialAd();
      onDismissed?.call();
      return;
    }
    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        // Give the native ad overlay a moment to fully dismiss 
        // before triggering the Flutter page transition.
        Future.delayed(const Duration(milliseconds: 150), () {
          onDismissed?.call();
          // Defer loading the next ad slightly to avoid thread contention
          Future.delayed(const Duration(seconds: 1), () => loadInterstitialAd());
        });
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        onDismissed?.call();
        loadInterstitialAd();
      },
    );
    _interstitialAd!.show();
    _interstitialAd = null;
  }

  // Rewarded Ad
  RewardedAd? _rewardedAd;
  bool _isRewardedAdLoading = false;

  void loadRewardedAd() async {
    if (_isRewardedAdLoading) return;
    if (!await ConnectivityService().hasInternet()) return;
    _isRewardedAdLoading = true;
    RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isRewardedAdLoading = false;
          _analytics.logEvent(name: 'ad_rewarded_loaded');
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          _isRewardedAdLoading = false;
        },
      ),
    );
  }

  void showRewardedAd({required Function(RewardItem) onRewardEarned, VoidCallback? onDismissed}) {
    if (_rewardedAd == null) {
      loadRewardedAd();
      onDismissed?.call();
      return;
    }
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        // Give the native ad overlay a moment to fully dismiss
        Future.delayed(const Duration(milliseconds: 150), () {
          onDismissed?.call();
          Future.delayed(const Duration(seconds: 1), () => loadRewardedAd());
        });
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        onDismissed?.call();
        loadRewardedAd();
      },
    );
    _rewardedAd!.show(onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
      onRewardEarned(reward);
    });
    _rewardedAd = null;
  }
}
