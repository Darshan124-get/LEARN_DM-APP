import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic3Content = {
  'E-Mail Campaigns': TopicContent(
    topicId: 'u3_t3',
    topicTitle: 'E-Mail Campaigns',
    pages: [
      ContentPage(
        subTopicTitle: 'Overview of Campaigns',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'An email campaign is a planned series of emails sent to multiple recipients to share valuable content, offers, or updates. It helps build strong customer relationships and increase engagement.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Types of Email Campaigns',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Drip Campaign: Automated series of emails sent when users take specific actions on a website.\n* E-Mail Newsletter: Regular emails sent to subscribers with news, updates, or promotions.',
          ),
        ],
      ),
    ],
  ),
};
