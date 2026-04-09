import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic1Content = {
  'Introduction to Email Marketing': TopicContent(
    topicId: 'u3_t1',
    topicTitle: 'Introduction to Email Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Overview',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Email marketing uses emails to promote products or services. It usually targets a group of subscribers through mailing lists. It helps engage customers at different stages, maintain interest, and build loyalty. Being cost-effective and versatile, it is a popular alternative to traditional direct mail.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Definition',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Email marketing is a digital marketing method that uses emails to promote products or services, build customer relationships, and engage with a target audience through personalized messages.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'E-Mail List',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'An email list is a collection of email addresses from people who have agreed to receive updates, offers, and information about a business through email.',
          ),
        ],
      ),
    ],
  ),
};
