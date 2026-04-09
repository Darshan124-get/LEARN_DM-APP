import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic4Content = {
  'Disadvantages of Using Mobile Marketing': TopicContent(
    topicId: 'u4_t4',
    topicTitle: 'Disadvantages of Using Mobile Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Disadvantages of Using Mobile Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'While mobile marketing has many benefits, it also comes with some drawbacks:',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Lack of Consumer Attention',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile users scroll quickly and often skip ads, making it difficult for brands to capture attention.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Technology Dependence',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile marketing relies on users having smartphones and internet access, limiting reach among less tech-oriented audiences.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Ad Blockers',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Many users use ad-blocking tools, preventing brands from displaying their ads effectively.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Landing Page Issues',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Not all mobile websites work smoothly on every device. Poor optimization can reduce user engagement.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Navigation Problems',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Different screen sizes and orientations can affect how ads and buttons appear, leading to usability issues.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. User Costs',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'setting up effective mobile marketing campaigns takes time, skill, and testing, which may increase costs.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '7. No Room for Error',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Mobile users forms opinions quickly; irrelevant or poorly designed ads can harm brand image.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '8. Too Invasive',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Too many pop-ups or push ads can irritate users, creating a negative impression of the brand.',
          ),
        ],
      ),
    ],
  ),
};
