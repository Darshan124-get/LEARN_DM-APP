import '../../models/content_model.dart';

final Map<String, TopicContent> u4Topic8Content = {
  'Location-Based Marketing': TopicContent(
    topicId: 'u4_t8',
    topicTitle: 'Location-Based Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Location-Based Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Location-based marketing targets consumers with personalized online or offline messages based on their physical location. Using location data, marketers can reach users near a store, event, or specific area, delivering timely and relevant offers.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            title: 'Definition:',
            content: 'Location-based marketing is a method of promoting products or services to people based on their current location, using mobile or GPS data to send them relevant offers or messages.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Geo-targeting',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Geo-targeting identifies a user’s location using IP addresses and sends personalized ads or messages.\n• It helps businesses connect with people based on their city, area, or country.\n• This improves customer experience as users receive offers or updates related to their local needs, weather, or nearby stores.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'When someone searches “coffee shops” on Google, it shows nearby cafés using location data.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Location-Based Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Geo-fencing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Geo-fencing uses GPS or RFID technology to create a virtual boundary around a specific area, such as a mall, stadium, or store.\n• When users enter this area, they receive notifications, ads, or special offers instantly.\n• It helps attract nearby customers and increase store visits.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'A clothing store sends a discount notification when users are close to the mall where it’s located.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Beaconing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Beaconing uses small Bluetooth or Wi-Fi devices called beacons placed in physical locations.\n• When a user with the brand’s app and Bluetooth on comes close, they receive messages or deals.\n• It’s useful for indoor marketing and gives marketers detailed data about user movements and behavior.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'A supermarket sends a deal on snacks when the shopper enters the snacks aisle.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Location-Based Marketing ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Mobile Targeting',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Mobile targeting delivers ads directly to mobile users based on their behavior, device type, time, or location.\n• It allows businesses to send more relevant and timely ads to their audience.\n• Marketers often get better results since users see offers suited to their interests and location.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'A food delivery app sends lunch offers to users near office areas at noon.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Geo-Conquesting',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Geo-conquesting targets customers near competitor locations to attract them to your own store.\n• It uses GPS data to detect when users are close to a competitor and sends them a special deal or ad.\n• This strategy helps increase market share and drive customer conversions.',
          ),
          ContentBlock(
            type: ContentBlockType.example,
            content: 'Burger King sent users near McDonald’s a message offering a coupon through its app, guiding them to the nearest Burger King outlet.',
          ),
        ],
      ),
    ],
  ),
};
