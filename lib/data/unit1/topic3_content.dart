import '../../models/content_model.dart';

final Map<String, TopicContent> topic3Content = {
  'Importance & Benefits': TopicContent(
    topicId: 'u1_t3',
    topicTitle: 'Importance & Benefits',
    pages: [
      ContentPage(
        subTopicTitle: 'Importance and Benefits of Digital Marketing',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Digital marketing is an important component of any successful business strategy. Some of the benefits of Digital Marketing are',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* It allows companies to reach a wider audience and create a personalized connection with customers.\n* It also provides businesses with an opportunity to engage with customers on a more personal level, creating a sense of trust and loyalty.\n* Digital marketing gives businesses access to real-time analytics, enabling them to make informed decisions and track the success of their campaigns.\n* Increased brand awareness: With higher numbers of people being able to access your brand, awareness of your products or services will be higher. than if you were using traditional methods of increasing brand awareness. The number of times a brand gets seen is directly related to brand recognition.\n* Improved customer engagement: Unlike conventional marketing, it is not intrusive, and consumers are also able to convey their reviews, concerns, grievances, and so on back to the business. This two-way communication is very useful for consumers and businesses alike.\n* Lower marketing costs: digital marketing is a lot cheaper than traditional marketing, since you\'re able to reach the right customers at a much lower cost. Other than staff salaries, a lot of digital marketing methods online are actually free.\n* Increased customer loyalty, and higher ROI: compared to traditional marketing, digital methods cost less for the reach it gets. This makes it affordable for small businesses too.\n* Digital marketing can potentially increase sales and profits, as well as build lasting relationships with customers.',
          ),
        ],
      ),
    ],
  ),
};
