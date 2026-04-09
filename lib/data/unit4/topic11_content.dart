import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic11Content = {
  'Mobile Marketing Analytics': TopicContent(
    topicId: 'u4_t11',
    topicTitle: 'Mobile Marketing Analytics',
    pages: [
      ContentPage(
        subTopicTitle: 'Mobile Marketing Analytics ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile marketing analytics is the process of collecting and analyzing data from mobile apps, websites, and campaigns to understand user behavior and improve marketing performance. It helps businesses create targeted campaigns, enhance user experience, and boost growth.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Types / Components of Mobile Marketing Analytics',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '1. Mobile App Analytics',
            content: '• Tracks how users interact with a mobile app.\n• Helps improve usability, engagement, and retention.\n• Common metrics: active users, retention rate, session time, and app crashes.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '2. Mobile Web Analytics',
            content: '• Analyzes user activity on mobile websites.\n• Helps optimize page speed, engagement, and conversions.\n• Common metrics: bounce rate, click-through rate (CTR), time on site, and conversion rate.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '3. Mobile Ad Analytics',
            content: '• Measures performance of mobile ad campaigns.\n• Helps improve ad targeting and Return on Investment.\n• Common metrics: impressions, clicks, CTR, conversion rate, and cost per click (CPC).',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '4. Mobile CRM Analytics',
            content: '• Tracks how users engage with a company’s Customer Relationship Management through mobile.\n• Helps improve customer retention and satisfaction.\n• Common metrics: customer engagement, lifetime value, and retention rate.',
          ),
        ],
      ),
    ],
  ),
};
