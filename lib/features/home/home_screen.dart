import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/progress_service.dart';
import '../../ads/admob_service.dart';
import '../../core/services/analytics_service.dart';
import '../../data/content_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final ProgressService _progressService = ProgressService();
  final AdmobService _admobService = AdmobService();
  
  BannerAd? _homeBannerAd;
  bool _isHomeBannerLoaded = false;
  
  BannerAd? _bookmarksBannerAd;
  bool _isBookmarksBannerLoaded = false;

  // Unit Data (Static)
  static const List<Map<String, dynamic>> _units = [
    {
      'id': 'Unit 1',
      'title': 'Introduction to Digital Marketing',
      'description': 'Fundamental concepts, landscape, and career paths.',
      'color': Colors.blue,
      'topics': [
        'Introduction & Traditional Marketing',
        'Evolution & Timeline',
        'Importance & Benefits',
        'Challenges',
        'Channels & Platforms',
        'Strategy & Planning',
        'Buyer Persona',
        'Media Types',
        'Goals & SMART',
        'Budget Allocation',
        'Campaign Planning',
        'Monitoring & Metrics',
      ],
    },
    {
      'id': 'Unit 2',
      'title': 'Social Media Marketing',
      'description': 'Facebook, Instagram, LinkedIn, and Content Strategy.',
      'color': Colors.purple,
      'topics': [
        'Overview of Social Media Marketing (SMM)',
        'Social Media Platforms and Their Features',
        'Limitations of Social Media Marketing',
        'Creating & Optimizing Social Media Profiles',
        'Social Media Content Strategy',
        'Social Media Advertising',
        'Social Media Analytics',
        'Metrics for Social Media Analytics',
      ],
    },
    {
      'id': 'Unit 3',
      'title': 'Email & Content Marketing',
      'description': 'Copywriting, Campaigns, and Automation tools.',
      'color': Colors.orange,
      'topics': [
        'Introduction to Email Marketing',
        'Building an Email List',
        'E-Mail Campaigns',
        'Creating Effective Email Campaigns',
        'Types of Email Campaigns (Detailed)',
        'Structure of a Successful Email Campaign',
        'Email Marketing Automation',
        'Email Segmentation',
        'Measuring Email Marketing Success',
        'Email Marketing Metrics',
        'Introduction to Content Marketing',
        'Types of Content Marketing',
        'Benefits of Content Marketing',
        'Disadvantages of Content Marketing',
        'Content Strategy & Planning',
        'Content Marketing Plan',
        'Content Creation Strategy',
        'Content Distribution',
        'Content Distribution Strategy',
        'Content Distribution Tools',
        'Content Promotion & Amplification',
        'Content Marketing Metrics & Analytics',
      ],
    },
    {
      'id': 'Unit 4',
      'title': 'Mobile Marketing',
      'description': 'App Marketing, SMS, and Mobile-first UX.',
      'color': Colors.green,
      'topics': [
        'Introduction to Mobile Marketing',
        'Types of Mobile Marketing',
        'Advantages of Mobile Marketing',
        'Disadvantages of Using Mobile Marketing',
        'Mobile Marketing Strategies',
        'Mobile App Marketing',
        'Mobile App Marketing Lifecycle',
        'Location-Based Marketing',
        'Need for Location-Based Marketing',
        'Trends in Location-Based Marketing',
        'Mobile Marketing Analytics',
        'Mobile Marketing Measurement and Analysis: Key Phases',
        'Mobile Marketing Analytics Techniques:',
      ],
    },
    {
      'id': 'Unit 5',
      'title': 'Analytics & Reporting',
      'description': 'Google Analytics, KPIs, and ROI measurement.',
      'color': Colors.red,
      'topics': [
        'Introduction to Digital Marketing Analytics',
        'Setting Up Web Analytics Tools (Example: GA4)',
        'Tracking and Measuring Key Performance Indicators (KPIs)',
        'Conversion Tracking and Optimization',
        'Reporting and Data Visualization',
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadAds();
  }

  void _loadAds() {
    _homeBannerAd = _admobService.createBannerAd(
      onAdLoaded: (ad) {
        if (mounted) setState(() => _isHomeBannerLoaded = true);
      },
      onAdFailed: (ad, error) {
        ad.dispose();
        if (mounted) setState(() => _isHomeBannerLoaded = false);
      },
    )..load();

    _bookmarksBannerAd = _admobService.createBannerAd(
      onAdLoaded: (ad) {
        if (mounted) setState(() => _isBookmarksBannerLoaded = true);
      },
      onAdFailed: (ad, error) {
        ad.dispose();
        if (mounted) setState(() => _isBookmarksBannerLoaded = false);
      },
    )..load();
  }

  @override
  void dispose() {
    _homeBannerAd?.dispose();
    _bookmarksBannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const _HomeDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(_currentIndex == 0 ? 'Digital Marketing Academy' : 'My Bookmarks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              final allTopics = _units.map((u) => u['topics'] as List<String>).expand((e) => e).toList();
              showSearch(
                context: context,
                delegate: TopicSearchDelegate(allTopics),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _HomeTab(
            units: _units,
            progressService: _progressService,
            bannerAd: _isHomeBannerLoaded ? _homeBannerAd : null,
          ),
          _BookmarksTab(
            progressService: _progressService,
            bannerAd: _isBookmarksBannerLoaded ? _bookmarksBannerAd : null,
          ),
          const Center(child: Text('Profile coming soon')),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.subtitleColor,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            activeIcon: Icon(Icons.bookmark),
            label: 'Bookmarks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final List<Map<String, dynamic>> units;
  final ProgressService progressService;
  final BannerAd? bannerAd;

  const _HomeTab({
    required this.units,
    required this.progressService,
    this.bannerAd,
  });

  @override
  Widget build(BuildContext context) {
    final List<List<String>> allTopics = units.map((u) => u['topics'] as List<String>).toList();

    return AnimatedBuilder(
      animation: progressService,
      builder: (context, _) {
        final double overallProgress = progressService.calculateOverallProgress(allTopics);

        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: _OverallProgressCard(progress: overallProgress),
          ),
        ),
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Learning Path',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final unit = units[index];
                final unitTopics = unit['topics'] as List<String>;
                final bool isUnlocked = progressService.isUnitUnlocked(index);
                final double progress = progressService.calculateUnitProgress(unitTopics);

                final unitCard = _UnitCard(
                  index: index,
                  unitId: unit['id'],
                  title: unit['title'],
                  description: unit['description'],
                  topicsCount: unitTopics.length,
                  progress: (progress * 100).toInt(),
                  color: unit['color'],
                  topics: unitTopics,
                  isUnlocked: isUnlocked,
                );

                if (index == 1 && bannerAd != null) {
                  return Column(
                    children: [
                      unitCard,
                      const SizedBox(height: 20),
                      _BannerAdContainer(ad: bannerAd!),
                      const SizedBox(height: 20),
                    ],
                  );
                }

                return unitCard;
              },
              childCount: units.length,
            ),
          ),
        ),
      ],
    );
  },
);
}
}

class _OverallProgressCard extends StatelessWidget {
  final double progress;
  const _OverallProgressCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(28),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Overall Progress',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            progress >= 1.0
                ? 'Congratulations! You have completed the course.'
                : 'Keep going! You are doing great.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _UnitCard extends StatelessWidget {
  final int index;
  final String unitId;
  final String title;
  final String description;
  final int topicsCount;
  final int progress;
  final Color color;
  final List<String> topics;
  final bool isUnlocked;

  const _UnitCard({
    required this.index,
    required this.unitId,
    required this.title,
    required this.description,
    required this.topicsCount,
    required this.progress,
    required this.color,
    required this.topics,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isUnlocked
              ? () async {
                  AnalyticsService().logEvent(
                    name: 'unit_selected',
                    parameters: {'unit_id': unitId, 'unit_title': title},
                  );
                  await Navigator.pushNamed(
                    context,
                    '/unit-details',
                    arguments: {
                      'unitId': unitId,
                      'unitTitle': title,
                      'description': description,
                      'progress': progress,
                      'topics': topics,
                    },
                  );
                }
              : () => _showUnlockDialog(context),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: isUnlocked
                        ? Text(
                            unitId.split(' ')[1],
                            style: TextStyle(
                              color: color,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : Icon(Icons.lock_rounded, color: color, size: 28),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.subtitleColor,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.collections_bookmark_rounded,
                              size: 14, color: AppTheme.subtitleColor.withOpacity(0.6)),
                          const SizedBox(width: 6),
                          Text(
                            '$topicsCount Topics',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.subtitleColor.withOpacity(0.8),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          _ProgressBar(progress: progress, color: color),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showUnlockDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unlock Unit'),
        content: Text('To unlock "$title", you can either complete the previous unit quiz OR watch a short video ad.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              AdmobService().showRewardedAd(
                onRewardEarned: (reward) async {
                  await ProgressService().unlockUnitViaAd(index);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Unit unlocked successfully!')),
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
}

class _ProgressBar extends StatelessWidget {
  final int progress;
  final Color color;
  const _ProgressBar({required this.progress, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: (progress == 100 ? Colors.green : color).withOpacity(0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        '$progress%',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: progress == 100 ? Colors.green : color,
        ),
      ),
    );
  }
}

class _BookmarksTab extends StatelessWidget {
  final ProgressService progressService;
  final BannerAd? bannerAd;

  const _BookmarksTab({required this.progressService, this.bannerAd});

  @override
  Widget build(BuildContext context) {
    final Set<String> bookmarkedTitles = progressService.getBookmarkedTopics();

    if (bookmarkedTitles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (bannerAd != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: _BannerAdContainer(ad: bannerAd!),
              ),
            Icon(Icons.bookmark_border_rounded, size: 80, color: Colors.grey[200]),
            const SizedBox(height: 20),
            const Text(
              'No bookmarks yet',
              style: TextStyle(fontSize: 18, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Topics you bookmark will appear here.',
              style: TextStyle(fontSize: 14, color: Color(0xFFCBD5E1)),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: bookmarkedTitles.length,
      itemBuilder: (context, index) {
        final String title = bookmarkedTitles.elementAt(index);
        return _BookmarkTile(title: title);
      },
    );
  }
}

class _BookmarkTile extends StatelessWidget {
  final String title;
  const _BookmarkTile({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.bookmark_rounded, color: AppTheme.primaryColor),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1)),
        onTap: () async {
          final content = ContentData.topicContentMap[title.trim()];
          if (content != null) {
            await Navigator.pushNamed(context, '/topic-content', arguments: {'content': content});
          }
        },
      ),
    );
  }
}

class _HomeDrawer extends StatelessWidget {
  const _HomeDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person_rounded, size: 35, color: Colors.white),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Learn DM',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Master Digital Marketing',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _DrawerItem(
            icon: Icons.settings_rounded,
            title: 'Settings',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings');
            },
          ),
          _DrawerItem(
            icon: Icons.share_rounded,
            title: 'Share App',
            onTap: () {
              Navigator.pop(context);
              _showShareDialog(context);
            },
          ),
          _DrawerItem(
            icon: Icons.star_outline_rounded,
            title: 'Rate App',
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Rating coming soon!'), behavior: SnackBarBehavior.floating),
              );
            },
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Made with ❤️ for Marketers',
              style: TextStyle(color: AppTheme.subtitleColor, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _showShareDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share Learn DM'),
        content: const Text('Spread the knowledge! Help your friends master Digital Marketing.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor, foregroundColor: Colors.white),
            child: const Text('Share Now'),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textColor)),
      onTap: onTap,
      horizontalTitleGap: 0,
    );
  }
}

class _BannerAdContainer extends StatelessWidget {
  final BannerAd ad;
  const _BannerAdContainer({required this.ad});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: ad.size.width.toDouble(),
      height: ad.size.height.toDouble(),
      child: AdWidget(ad: ad),
    );
  }
}

class TopicSearchDelegate extends SearchDelegate {
  final List<String> topics;
  final AdmobService _admobService = AdmobService();
  BannerAd? _searchBannerAd;

  TopicSearchDelegate(this.topics) {
    _searchBannerAd = _admobService.createBannerAd(
      onAdLoaded: (ad) {},
      onAdFailed: (ad, error) => ad.dispose(),
    )..load();
  }

  @override
  void dispose() {
    _searchBannerAd?.dispose();
    super.dispose();
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(icon: const Icon(Icons.clear_rounded), onPressed: () => query = ''),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => close(context, null));
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = topics.where((t) => t.toLowerCase().contains(query.toLowerCase())).toList();
    return _buildList(results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = topics.where((t) => t.toLowerCase().contains(query.toLowerCase())).toList();
    return _buildList(suggestions);
  }

  Widget _buildList(List<String> items) {
    if (items.isEmpty) return const Center(child: Text('No results found'));
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(items[index]),
          leading: const Icon(Icons.menu_book_rounded),
          onTap: () async {
            final content = ContentData.topicContentMap[items[index].trim()];
            if (content != null) {
              await Navigator.pushNamed(context, '/topic-content', arguments: {'content': content});
            }
          },
        );
      },
    );
  }
}
