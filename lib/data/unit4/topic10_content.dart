import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic10Content = {
  'Trends in Location-Based Marketing': TopicContent(
    topicId: 'u4_t10',
    topicTitle: 'Trends in Location-Based Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Trends in Location-Based Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Marketers are now using advanced trends to make location-based marketing more engaging and effective.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Augmented Location',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Goes beyond just sending location alerts.\n• Creates interactive experiences using real-world surroundings.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'IKEA’s “IKEA Place” app uses augmented reality (AR) and location data to let users see how furniture would look in their own rooms before buying it.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. More Investment',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Many businesses, especially retailers, are increasing spending on location-based marketing.\n• However, marketers are also focusing on protecting user privacy while using location data.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Beacon Technology / Proximity Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Uses Bluetooth beacons to send highly targeted messages to users nearby.\n• Helps deliver offers or information within a small range, like inside stores.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'Apple’s iBeacon and Google’s Eddystone are popular beacon systems.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Hyperlocal Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Targets customers in a very small area, such as a neighborhood or street.\n• Makes ads more personalized, timely, and easy to measure.\n• Ideal for promoting local offers and events.',
          ),
        ],
      ),
    ],
  ),
};
