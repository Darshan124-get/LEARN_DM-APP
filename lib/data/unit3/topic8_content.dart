import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic8Content = {
  'Email Segmentation': TopicContent(
    topicId: 'u3_t8',
    topicTitle: 'Email Segmentation',
    pages: [
      ContentPage(
        subTopicTitle: 'Concept & Types',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Email segmentation is the practice of dividing an email subscriber list into smaller groups based on common characteristics like interests, behavior, or demographics to send more relevant and personalized messages that meet their specific needs.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Types of Email Segmentation',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Geographic Segmentation: Divides customers based on location such as country, region, city, or climate to send location-specific emails.\n* Customer Lifecycle Segmentation: Groups customers based on their stage in the buyer journey (new, active, or inactive) to send relevant messages and boost engagement.\n* Purchase History Segmentation: Uses past buying behavior to predict future purchases and send personalized product recommendations or offers.\n* Engagement-Based Segmentation: Segments subscribers by their interaction level (opens, clicks, etc.) to target active users and re-engage inactive ones.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Steps to Segment',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Steps to Segment Your Email List',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Define Goals',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Decide what you want to achieve (e.g., more demo requests or sales) and how segmentation supports that goal.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Set Segmentation Criteria',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Choose how to divide your audience — by demographics, behavior, or customer journey stage. Ensure segments are meaningful and large enough to be effective.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Collect Data',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Identify what data you need and where to get it (e.g., age, location, or purchase history). Use marketing tools to track this information.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Implement and Test',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Create segments in your email software and send targeted messages. Refine your approach based on audience response and performance.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Measure and Improve',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Regularly review results, update segments, and adjust strategies as your audience and goals evolve.',
          ),
        ],
      ),
    ],
  ),
};
