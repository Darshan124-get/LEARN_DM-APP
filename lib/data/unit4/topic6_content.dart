import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic6Content = {
  'Mobile App Marketing': TopicContent(
    topicId: 'u4_t6',
    topicTitle: 'Mobile App Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Mobile App Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile app marketing is the process of promoting an app to reach more people and increase downloads. It uses channels like social media, ads, app store optimization, influencer promotions, and email marketing.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'To succeed, you must identify your target audience, where they are, and what message will attract them.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Think of app usage as a funnel with key stages:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Acquisition: Getting users to download and install the app.\n• Activation: Encouraging users to take their first action, like signing up or making a purchase.\n• Engagement: Interacting with users to keep them active and generate revenue.\n• Loyalty: Building long-term satisfaction and encouraging repeat use or advocacy.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'In reality, users move between these stages, forming what’s often called the mobile engagement loop or app lifecycle.',
          ),
        ],
      ),
    ],
  ),
};
