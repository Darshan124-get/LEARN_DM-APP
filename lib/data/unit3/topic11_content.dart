import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic11Content = {
  'Introduction to Content Marketing': TopicContent(
    topicId: 'u3_t11',
    topicTitle: 'Introduction to Content Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'The Strategy of Content',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Content marketing is a marketing strategy used to attract, engage, and retain an audience by creating and sharing relevant articles, videos, podcasts, and other media.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'This approach establishes expertise, promotes brand awareness, and keeps your business top of mind when it’s time to buy what you sell.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A content marketing campaign builds relationships with your audience, whether they’re ready to buy or not.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Objectives of Content Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Attracting top-of-the-funnel customers: Bringing new people to know your brand by sharing useful content.\n* Building trust: Sharing helpful information for free establishes your credibility.\n* Contributing to an SEO strategy: Search engines prefer (and rank) websites with useful content.\n* Improving the customer experience: Content helps customers see how others use your product, understand what’s going wrong, and more.',
          ),
        ],
      ),
    ],
  ),
};
