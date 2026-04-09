import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic7Content = {
  'Mobile App Marketing Lifecycle': TopicContent(
    topicId: 'u4_t7',
    topicTitle: 'Mobile App Marketing Lifecycle',
    pages: [
      ContentPage(
        subTopicTitle: 'Mobile App Marketing Lifecycle ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Each stage of an app’s lifecycle needs different strategies to attract, activate, and retain users.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Mobile App Acquisition',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The first step is getting users to download your app. You must show how your app solves a problem.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: 'Common acquisition methods:',
            content: '• Social Media Ads: Promote your app through paid social campaigns.\n• Incentives: Offer giveaways or rewards for downloading the app.\n• Search Advertising: Use keywords and app store optimization to improve visibility.\n• Cross-Promotion: Promote one app through another app you own.\n• App Store Listing: Write clear, attractive app descriptions with strong visuals.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. User Activation',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Once installed, users need motivation to start using your app. Most users stop using apps within two weeks, so quick engagement is key.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            title: 'Activation Techniques:',
            content: '• Push Notifications: Send branded alerts that encourage users to take action.\n• In-App Messages: Appear while the user is active in the app.\n• Message Center: Acts like an inbox for non-urgent updates.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: 'Activation Strategies:',
            content: '• Welcome Messages: Thank users after installation and highlight app benefits.\n• Onboarding Flow: Give a short tutorial showing main features and how to use them.\n• User Registration: Encourage sign-up with email or phone to support re-engagement.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Mobile App Marketing Lifecycle ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Mobile App Retention',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Retention means keeping users active over time. It determines long-term profitability and customer lifetime value.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            title: 'Retention Strategies:',
            content: '• Discounts or Coupons: Send offers based on user interests or abandoned carts.\n• Exclusive Content: Provide app-only guides, tips, or media.\n• Feature Updates: Inform users about new tools or improvements.\n• Personalization: Use user data to send relevant recommendations or updates.\n• Social Connections: Notify users when friends or contacts join the app to encourage return visits.',
          ),
        ],
      ),
    ],
  ),
};
