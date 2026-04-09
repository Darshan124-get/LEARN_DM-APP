import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/content_model.dart';
import 'widgets/content_blocks.dart';
import '../../core/services/progress_service.dart';
import '../../ads/admob_service.dart';
import '../../core/services/analytics_service.dart';

class ContentReaderScreen extends StatefulWidget {
  final TopicContent content;

  const ContentReaderScreen({super.key, required this.content});

  @override
  State<ContentReaderScreen> createState() => _ContentReaderScreenState();
}

class _ContentReaderScreenState extends State<ContentReaderScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  late bool _isBookmarked;
  final ProgressService _progressService = ProgressService();
  final AdmobService _admobService = AdmobService();
  late double _fontSizeMultiplier;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _isBookmarked = _progressService.isTopicBookmarked(widget.content.topicTitle);
    _fontSizeMultiplier = _progressService.getFontSizeMultiplier();
    _loadAds();
  }

  void _loadAds() {
    _admobService.loadInterstitialAd();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppTheme.textColor),
          onPressed: () {
            _admobService.showInterstitialAd(
              onDismissed: () => Navigator.pop(context),
            );
          },
        ),
        title: Column(
          children: [
            Text(
              widget.content.topicTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            Text(
              'Page ${_currentPage + 1} of ${widget.content.pages.length}',
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.subtitleColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: _isBookmarked ? AppTheme.primaryColor : AppTheme.subtitleColor,
            ),
            onPressed: () async {
              await _progressService.toggleBookmark(widget.content.topicTitle);
              setState(() {
                _isBookmarked = !_isBookmarked;
              });
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(_isBookmarked ? 'Bookmarked!' : 'Removed from bookmarks'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: widget.content.pages.length,
              itemBuilder: (context, index) {
                return _buildPage(widget.content.pages[index]);
              },
            ),
          ),
          _buildBottomNavigation(),
        ],
      ),
    );
  }

  Widget _buildPage(ContentPage page) {
    final bool isLastPage = _currentPage == widget.content.pages.length - 1;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(text: page.subTopicTitle),
          ...page.blocks.map((block) => _renderBlock(block)),
          const SizedBox(height: 60),
          if (isLastPage)
            _buildCompletionButton()
          else
            Center(
              child: Column(
                children: [
                  Text(
                    'Swipe for next sub-topic',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.subtitleColor.withOpacity(0.6),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: AppTheme.primaryColor.withOpacity(0.3),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildCompletionButton() {
     final bool isCompleted = _progressService.isTopicCompleted(widget.content.topicTitle);

     return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green : AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isCompleted ? Colors.green : AppTheme.primaryColor).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            if (!isCompleted) {
              AnalyticsService().logEvent(
                name: 'topic_completed',
                parameters: {'topic_title': widget.content.topicTitle},
              );
              await _progressService.markTopicAsCompleted(widget.content.topicTitle);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Topic marked as completed!'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                setState(() {});
              }
            }
            if (mounted) {
              _admobService.showInterstitialAd(
                onDismissed: () {
                  if (mounted) Navigator.pop(context);
                },
              );
            }
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isCompleted ? Icons.check_circle_rounded : Icons.task_alt_rounded, 
                  color: Colors.white,
                ),
                const SizedBox(width: 12),
                Text(
                  isCompleted ? 'Completed' : 'Finish Topic',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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

  Widget _renderBlock(ContentBlock block) {
    final double baseFontSize = 16.0 * _fontSizeMultiplier;

    switch (block.type) {
      case ContentBlockType.title:
        return Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Text(
            block.content,
            style: TextStyle(
              fontSize: 28 * _fontSizeMultiplier,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
        );
      case ContentBlockType.definition:
        return DefinitionBox(content: block.content, fontSize: 15 * _fontSizeMultiplier);
      case ContentBlockType.sectionHeading:
        return SectionHeading(text: block.content, fontSize: 22 * _fontSizeMultiplier);
      case ContentBlockType.paragraph:
        return ContentBlockWidget(content: block.content, isBold: block.isBold, fontSize: baseFontSize);
      case ContentBlockType.bulletPoints:
        return BulletList(content: block.content, fontSize: baseFontSize);
      case ContentBlockType.keyPoints:
        return KeyPointsBox(content: block.content, title: block.title, fontSize: 15 * _fontSizeMultiplier);
      case ContentBlockType.example:
        return ExampleBox(content: block.content, title: block.title, fontSize: 15 * _fontSizeMultiplier);
      case ContentBlockType.image:
        return ImageBlock(path: block.content, caption: block.title);
      case ContentBlockType.table:
        return ContentTable(content: block.content, fontSize: 14 * _fontSizeMultiplier);
      default:
        return ContentBlockWidget(content: block.content, isBold: block.isBold, fontSize: baseFontSize);
    }
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: _currentPage > 0
                ? () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    )
                : null,
            color: _currentPage > 0 ? AppTheme.primaryColor : Colors.grey[300],
          ),
          Row(
            children: List.generate(
              widget.content.pages.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index ? AppTheme.primaryColor : Colors.grey[200],
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_rounded),
            onPressed: _currentPage < widget.content.pages.length - 1
                ? () => _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    )
                : null,
            color: _currentPage < widget.content.pages.length - 1
                ? AppTheme.primaryColor
                : Colors.grey[300],
          ),
        ],
      ),
    );
  }
}
