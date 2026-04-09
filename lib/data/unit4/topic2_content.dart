import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic2Content = {
  'Types of Mobile Marketing': TopicContent(
    topicId: 'u4_t2',
    topicTitle: 'Types of Mobile Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Types of Mobile Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Mobile App Marketing:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'In this type, advertisements are displayed within mobile applications. These can include banner ads, video ads, pop-ups, or interactive demos. It helps businesses engage users while they use apps and encourages downloads or in-app purchases.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Social Media Promotion:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It involves promoting ads through social media platforms. Examples include Facebook boosted posts, Twitter promoted tweets, Pinterest shoppable pins, and LinkedIn ads.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Location-Based Marketing:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Displays ads based on a user’s current location, helping brands target nearby customers.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Mobile Search Ads:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Search engines show mobile-specific ads with features like click-to-call or instant directions for better user experience.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. SMS Marketing:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Sends promotional messages or alerts via text. It can also be location-based to reach nearby users.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. QR Code Marketing:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Uses scan able QR codes on products or ads to direct users to websites, offers, social profiles, or locations.',
          ),
        ],
      ),
    ],
  ),
};
