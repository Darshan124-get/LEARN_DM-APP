import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic18Content = {
  'Content Distribution': TopicContent(
    topicId: 'u3_t18',
    topicTitle: 'Content Distribution',
    pages: [
      ContentPage(
        subTopicTitle: 'The Distribution Mix',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Content distribution is the process of promoting your content to your audience in a variety of formats across multiple channels and media platforms. It falls into three categories: owned, earned, and paid distribution.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Owned Content Distribution Channels',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Owned channels are the brand’s content properties. Marketers have complete control over how and when content will be published over this type of channel.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Eg: blogs, landing pages, social media profiles, and email newsletters.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Earned Content Distribution Channels',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Earned channels, also referred to as shared channels, include third parties promoting and sharing a brand’s content. These could be customers, journalists, and bloggers who share content for free; hence, the term “earned”.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Eg: social media shares, brand mentions, guest posts, product reviews, and posting on community platforms like Reddit and Quora.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Paid Content Distribution Channels',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Paid channels are those that a brand purchases to distribute its content.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Eg: Pay-Per-Click (PPC) ads, sponsored media, and sponsored influencer content are some examples of paid channels.',
          ),
        ],
      ),
    ],
  ),
};
