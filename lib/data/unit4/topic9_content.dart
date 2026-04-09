import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic9Content = {
  'Need for Location-Based Marketing': TopicContent(
    topicId: 'u4_t9',
    topicTitle: 'Need for Location-Based Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Need for Location-Based Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Location-based marketing benefits both marketers and consumers. It allows businesses to send targeted and personalized messages to customers based on their location, improving engagement and reducing wasted ad spend.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Key Reasons for Using Location-Based Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '1. Increase Immediate Foot Traffic',
            content: '• Helps local businesses like retail stores or restaurants attract nearby customers by sending offers and alerts about proximity.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '2. Deliver More Relevant Ads',
            content: '• Uses real-time location data to create personalized ads based on where users are and what they’re doing.\n• Helps decide the right timing, content, and images for ads, making them more effective.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '3. Drive Consumers Away from Competitors',
            content: '• Targets users near competitor locations and encourages them to visit your store instead, increasing market share.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '4. Create a Better User Experience',
            content: '• Sends useful messages when customers are most likely to need your services, improving satisfaction and trust',
          ),
        ],
      ),
    ],
  ),
};
