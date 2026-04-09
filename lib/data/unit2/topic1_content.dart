import '../../models/content_model.dart';

final Map<String, TopicContent> u2Topic1Content = {
  'Overview of Social Media Marketing (SMM)': TopicContent(
    topicId: 'u2_t1',
    topicTitle: 'Overview of Social Media Marketing (SMM)',
    pages: [
      ContentPage(
        subTopicTitle: 'Introduction to SMM',
        blocks: [
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Social media marketing, or SMM, is a form of internet marketing that involves creating and sharing content on social media networks in order to achieve your marketing and branding goals.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Social media marketing includes activities like posting text and image updates, videos, and other content that drives audience engagement, as well as paid social media advertising. The goal of SMM is to produce content that users will share with their social network to help a company increase brand exposure and broaden customer reach.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'One of the key components of SMM is social media optimization (SMO). Like search engine optimization (SEO), SMO is a strategy for drawing new and unique visitors to a website.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* SMO can be done two ways: adding social media links to content, such as RSS feeds and sharing buttons.\n* Promoting activity through social media by updating statuses or tweets, or blog posts.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'SMM helps a company to get direct feedback from potential customers. The interactive parts of social media give customers the opportunity to ask questions or voice complaints and feel they are being heard. This aspect of SMM is called social customer relationship management (social CRM).',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'SMM became more common with the increased popularity of websites such as Twitter, Facebook, LinkedIn, and YouTube.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Social media marketing (SMM) refers to techniques that target social networks and applications to spread brand awareness or promote particular products. Social media marketing campaigns usually center around:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Establishing a social media presence on major platforms\n* Creating shareable content and advertorials\n* Cultivating customer feedback throughout the campaign through surveys and contests',
          ),
        ],
      ),
    ],
  ),
};
