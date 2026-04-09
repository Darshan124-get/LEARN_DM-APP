import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic16Content = {
  'Content Marketing Plan': TopicContent(
    topicId: 'u3_t16',
    topicTitle: 'Content Marketing Plan',
    pages: [
      ContentPage(
        subTopicTitle: 'The Documentation',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A content marketing plan is a documented strategy that details the who, what, when, where, why and how of your content.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Creating content marketing plan',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Set goals and KPIs',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'KPIs are measurable targets that help you check if your content is successful. You must clearly decide what you want to achieve, such as increasing brand awareness or getting leads.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'For example, if your goal is brand awareness, track reach, engagement, and website visits. If your goal is lead generation, track click-through rate and conversion rate.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Decide on target audiences',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Identify who you are creating the content for. If you have different types of audiences, choose the right content topics and formats that suit each group.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Audit your current content',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Check the content you already have and see how well it is performing. Identify which topics and posts work best and which need improvement. This helps you understand what to create next.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Identify the best content channels',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Choose the platforms where your audience is already active and engaging. Use the results from your content audit to see which channels work best and focus on those for sharing your content.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Decide on content types',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Choose the types of content you want to create, such as videos, blogs, photos, or podcasts. Different formats work better on different platforms, so select the ones that fit your audience.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Execution & Measurement',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. Determine budget, tools & resources',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Decide how much money, tools, and people you have for creating content. Identify what you already have and what additional resources you need.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '7. Create a content calendar',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Make a schedule to plan when and where you will post your content. This helps you stay organized and track progress.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '8. Create content',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Start producing the content based on your chosen formats and channels.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '9. Publish & promote',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Share your content across the selected platforms and promote it to reach your audience.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '10. Measure results',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Analyze the performance of your content to see if it meets your goals. Use analytics tools to track what works and what needs improvement.',
          ),
        ],
      ),
    ],
  ),
};
