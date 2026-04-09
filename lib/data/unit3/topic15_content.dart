import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic15Content = {
  'Content Strategy & Planning': TopicContent(
    topicId: 'u3_t15',
    topicTitle: 'Content Strategy and Planning',
    pages: [
      ContentPage(
        subTopicTitle: 'Strategy Overview',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A content marketing strategy is a high-level plan that an organization uses to create and share content (like blogs, videos, social media posts, etc.) in order to:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Grow the audience\n* Build trust\n* Achieve business goals',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Creation of Content Marketing Strategy',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Here are six universal steps that any business takes to organize their content marketing from a clean sheet into a structured strategy.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Define your goals',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'There are four most common goals that content marketing strategy may help you achieve: increase brand awareness, nurture loyalty to your brand, educate the audience, and increase customer engagement. Ideally, you need to combine all these goals in your strategy since they fit different buyer journey stages.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Develop your buyer persona',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Create a customer profile by understanding their characteristics and the difficulties they face. This will help you decide what kind of content to create and how to present it in a way that matches their preferences.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Brainstorm and Select Ideas',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'First, list as many content ideas as you can without judging them. Then review your list and select only the ideas that best match your goals and audience needs.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Choose the Right Channels',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Share your content on the platforms where your target audience is most active and engaged. This ensures your content reaches the right people at the right time.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Use CMS and Content Calendar',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Use a Content Management System (CMS) like WordPress or Shopify to create, organize, and publish your content. Maintain a content calendar to schedule posts, track deadlines, and ensure consistent posting.',
          ),
        ],
      ),
    ],
  ),
};
