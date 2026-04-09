import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic1Content = {
  'Introduction to Mobile Marketing': TopicContent(
    topicId: 'u4_t1',
    topicTitle: 'Introduction to Mobile Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Introduction to Mobile Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile marketing is a next-generation digital marketing approach that promotes products and services through mobile devices.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It uses multiple channels such as websites, emails, SMS, MMS, social media, and mobile apps to reach target audiences.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: 'Ex:',
            content: '• SMS and MMS messaging\n• Push notifications through apps\n• In-app or in-game ads\n• Mobile websites\n• QR code scanning\n• Location-based alerts',
          ),
        ],
      ),
    ],
  ),
};
