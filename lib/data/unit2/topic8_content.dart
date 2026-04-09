import '../../models/content_model.dart';

final Map<String, TopicContent> u2Topic8Content = {
  'Metrics for Social Media Analytics': TopicContent(
    topicId: 'u2_t8',
    topicTitle: 'Metrics for Social Media Analytics',
    pages: [
      ContentPage(
        subTopicTitle: 'Engagement & Conversion Metrics',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Video Views & Watch Time',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Indicates how many people watched your videos and for how long.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Conversion Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Conversions: The actions users take after seeing your content, such as making a purchase, filling out a form, or signing up for a newsletter.\n* Cost Per Click (CPC): The amount of money you pay each time someone clicks on your advertisement.\n* Conversion Rate: The percentage of users who complete a desired action after interacting with your social content.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Customer Service Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Response Rate: The percentage of inquiries your brand responds to via social media.\n* Response Time: How quickly your brand responds to audience inquiries.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Other Key Metrics',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Key Performance Indicators',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Audience Demographics: Information about your followers\' age, gender, location, and interests.\n* Sentiment Analysis: Uses AI to gauge the overall tone (positive, negative, or neutral) of conversations about your brand.\n* Share of Voice (SOV): Compares the volume of mentions for your brand to the total mentions of your competitors.\n* Referral Traffic: The amount of website traffic that originates from your social media channels.',
          ),
        ],
      ),
    ],
  ),
};
