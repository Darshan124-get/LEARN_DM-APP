import '../../models/content_model.dart';

final Map<String, TopicContent> topic11Content = {
  'Campaign Planning': TopicContent(
    topicId: 'u1_t11',
    topicTitle: 'Campaign Planning',
    pages: [
      ContentPage(
        subTopicTitle: 'Digital Marketing Campaign Plan',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It\'s a bit challenging to plan digital marketing campaigns, so it needs your utmost attention and dedication from beginning to end. Here are some steps you can take when creating a logical and efficient digital marketing plan:',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Define Your Goals',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Specific goals depend on your business, current circumstances, and long-term goals. But in most cases, it\'s helpful to follow the SMART goal method, which stands for specific, measurable, achievable, relevant, and time-bound. Here are some examples of SMART goals you might create:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Brand Awareness: Build brand awareness by 30% in six months.\n2. Social Media Followers: Increase social media followers by 2000 in three months.\n3. Search Engine Optimization: Improve search engine ranking by 10% in four months.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Identify Your Target Audience',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Knowing your target audience helps you improve the effectiveness of your marketing campaign. It can also help you save resources by narrowing the focus of your marketing efforts.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Know What You\'re Creating:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Obviously, a digital marketing campaign requires some sort of digital media. That means you need to determine what you\'re creating and how exactly you plan to create it.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Choose a Channel Strategy:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Sharing content on different platforms builds brand awareness. There are several channels to target your audience based on their personas. Customers respond differently to each forum, so spreading your message across multiple channels ensures a broader reach.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Measure the Digital Campaign\'s Success:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It is essential to use a reliable system to measure the success of your campaign. For the best results, each channel should have a unique framework that enables you to measure effectiveness. That way, you get insights into core metrics indicating whether the campaign is on track or requires corrective actions to ensure you meet set targets.',
          ),
        ],
      ),
    ],
  ),
};
