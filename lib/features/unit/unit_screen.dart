import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/progress_service.dart';
import '../../ads/admob_service.dart';
import '../../core/services/analytics_service.dart';
import '../../data/mcq_data.dart';
import '../../data/content_data.dart';

class UnitScreen extends StatefulWidget {
  final String unitId;
  final String unitTitle;
  final String description;
  final int progress;
  final List<String> topics;

  const UnitScreen({
    super.key,
    required this.unitId,
    required this.unitTitle,
    required this.description,
    required this.progress,
    required this.topics,
  });

  @override
  State<UnitScreen> createState() => _UnitScreenState();
}

class _UnitScreenState extends State<UnitScreen> {
  final ProgressService _progressService = ProgressService();
  final AdmobService _admobService = AdmobService();
  
  // --- Ad Management ---
  final Map<int, BannerAd> _topicBannerAds = {};
  final Set<int> _loadedAdIndices = {};

  @override
  void initState() {
    super.initState();
    _loadAds();
  }

  void _loadAds() {
    _loadTopicBannerAds();
    _admobService.loadInterstitialAd();
  }

  void _loadTopicBannerAds() {
    // Show banner after every 2 topics (index 1, 3, 5, ...)
    for (int i = 1; i < widget.topics.length; i += 2) {
      final int adIndex = i;
      final BannerAd ad = _admobService.createBannerAd(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() => _loadedAdIndices.add(adIndex));
          }
        },
        onAdFailed: (ad, error) {
          ad.dispose();
        },
      );
      _topicBannerAds[adIndex] = ad..load();
    }
  }

  @override
  void dispose() {
    for (final ad in _topicBannerAds.values) {
      ad.dispose();
    }
    _topicBannerAds.clear();
    super.dispose();
  }

  void _showTopicUnlockDialog(BuildContext context, String topicId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unlock Topic'),
        content: Text('To unlock "$topicId", you can either read the previous topic OR watch a short video ad.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _admobService.showRewardedAd(
                onRewardEarned: (reward) async {
                  await _progressService.unlockTopicViaAd(topicId);
                  if (mounted) setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Topic unlocked successfully!')),
                  );
                },
              );
            },
            icon: const Icon(Icons.play_circle_fill_rounded),
            label: const Text('Watch Ad to Unlock'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progressService,
      builder: (context, _) {
        final double currentProgress = _progressService.calculateUnitProgress(widget.topics);
        final int progressPercent = (currentProgress * 100).toInt();
        final bool allTopicsCompleted = currentProgress >= 1.0;

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textColor, size: 20),
          onPressed: () {
            _admobService.showInterstitialAd(
              onDismissed: () => Navigator.pop(context),
            );
          },
        ),
        title: Text(
          widget.unitId,
          style: const TextStyle(
            color: AppTheme.textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: _UnitHeaderCard(
              unitTitle: widget.unitTitle,
              description: widget.description,
              topicsCount: widget.topics.length,
              progress: progressPercent,
            ),
          ),
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(24, 8, 24, 16),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Structured Topics',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  // Final item is the Quiz Button
                  if (index == widget.topics.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 40),
                      child: _QuizButton(
                        unitId: widget.unitId,
                        unitTitle: widget.unitTitle,
                        isEnabled: allTopicsCompleted,
                        onQuizCompleted: () {
                          if (mounted) setState(() {});
                        },
                      ),
                    );
                  }

                  final title = widget.topics[index];
                  final bool isCompleted = _progressService.isTopicCompleted(title);
                  final bool isUnlocked = _progressService.isTopicUnlocked(widget.unitId, index, widget.topics);
                  
                  final Widget tile = _TopicTile(
                    index: index + 1,
                    title: title,
                    isCompleted: isCompleted,
                    isUnlocked: isUnlocked,
                    onTap: () async {
                      if (isUnlocked) {
                        AnalyticsService().logContentInteraction(
                          contentType: 'topic',
                          contentId: title,
                        );
                        final content = ContentData.topicContentMap[title.trim()];
                        if (content != null) {
                          await Navigator.pushNamed(
                            context,
                            '/topic-content',
                            arguments: {'content': content},
                          );
                          if (mounted) setState(() {});
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Content for "$title" coming soon!'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      } else {
                        _showTopicUnlockDialog(context, title);
                      }
                    },
                  );

                  // Show Banner Ad after every 2 topics (index 1, 3, 5, etc.)
                  if ((index + 1) % 2 == 0 && _loadedAdIndices.contains(index)) {
                    final ad = _topicBannerAds[index];
                    if (ad != null) {
                      return Column(
                        children: [
                          tile,
                          const SizedBox(height: 16),
                          Container(
                            alignment: Alignment.center,
                            width: ad.size.width.toDouble(),
                            height: ad.size.height.toDouble(),
                            child: AdWidget(ad: ad),
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: tile,
                  );
                },
                childCount: widget.topics.length + 1,
              ),
            ),
          ),
        ],
      ),
    );
      },
    );
  }
}

class _UnitHeaderCard extends StatelessWidget {
  final String unitTitle;
  final String description;
  final int topicsCount;
  final int progress;

  const _UnitHeaderCard({
    required this.unitTitle,
    required this.description,
    required this.topicsCount,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Text(
              'Course Overview',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            unitTitle,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _StatChip(icon: Icons.collections_bookmark_rounded, label: '$topicsCount Topics'),
              _StatChip(icon: Icons.stars_rounded, label: '$progress% Done'),
            ],
          ),
          const SizedBox(height: 24),
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    height: 8,
                    width: constraints.maxWidth * (progress / 100),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  final int index;
  final String title;
  final bool isCompleted;
  final bool isUnlocked;
  final VoidCallback onTap;

  const _TopicTile({
    required this.index,
    required this.title,
    required this.isCompleted,
    required this.isUnlocked,
    required this.onTap,
  });

  IconData _getIconForTopic(String title) {
    final t = title.toLowerCase();
    if (t.contains('introduction')) return Icons.rocket_launch_rounded;
    if (t.contains('types')) return Icons.category_rounded;
    if (t.contains('advantage') || t.contains('benefit')) return Icons.thumb_up_alt_rounded;
    if (t.contains('disadvantage')) return Icons.thumb_down_alt_rounded;
    if (t.contains('strategy') || t.contains('planning')) return Icons.shutter_speed_rounded;
    if (t.contains('app')) return Icons.stay_current_portrait_rounded;
    if (t.contains('location')) return Icons.location_on_rounded;
    if (t.contains('analytics') || t.contains('measurement')) return Icons.analytics_rounded;
    if (t.contains('ga4') || t.contains('tools')) return Icons.handyman_rounded;
    if (t.contains('kpi')) return Icons.ads_click_rounded;
    if (t.contains('conversion') || t.contains('optimization')) return Icons.auto_graph_rounded;
    if (t.contains('reporting') || t.contains('visualization')) return Icons.insert_chart_rounded;
    if (t.contains('trend')) return Icons.trending_up_rounded;
    return Icons.menu_book_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final IconData topicIcon = _getIconForTopic(title);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isCompleted ? AppTheme.primaryColor.withOpacity(0.08) : Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? AppTheme.primaryColor.withOpacity(0.1)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      isUnlocked ? topicIcon : Icons.lock_rounded,
                      color: AppTheme.primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TOPIC ${index.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textColor,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isCompleted)
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFFDCFCE7),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Color(0xFF166534),
                        size: 16,
                      ),
                    )
                  else if (isUnlocked)
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFFCBD5E1),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizButton extends StatelessWidget {
  final String unitId;
  final String unitTitle;
  final bool isEnabled;
  final VoidCallback onQuizCompleted;

  const _QuizButton({
    required this.unitId,
    required this.unitTitle,
    required this.isEnabled,
    required this.onQuizCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 64,
      decoration: BoxDecoration(
        color: isEnabled ? AppTheme.primaryColor : Colors.grey[400],
        borderRadius: BorderRadius.circular(24),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: isEnabled
              ? () async {
                  AnalyticsService().logEvent(
                    name: 'unit_quiz_started',
                    parameters: {'unit_id': unitId},
                  );
                  final mcqs = McqData.unitMcqs[unitId];
                  if (mcqs != null && mcqs.isNotEmpty) {
                    await Navigator.pushNamed(
                      context,
                      '/quiz',
                      arguments: {
                        'unitId': unitId,
                        'unitTitle': unitTitle,
                        'questions': mcqs,
                      },
                    );
                    onQuizCompleted();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Quiz for this unit is coming soon!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              : () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Finish all topics in this unit to unlock the quiz!'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.quiz_rounded, color: Colors.white, size: 24),
                SizedBox(width: 12),
                Text(
                  'Take Unit Quiz',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
