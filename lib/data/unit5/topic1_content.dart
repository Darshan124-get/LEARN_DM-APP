import '../../models/content_model.dart';

final Map<String, TopicContent> u5Topic1Content = {
  'Introduction to Digital Marketing Analytics': TopicContent(
    topicId: 'u5_t1',
    topicTitle: 'Introduction to Digital Marketing Analytics',
    pages: [
      ContentPage(
        subTopicTitle: 'Introduction to Digital Marketing Analytics ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Definition',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Digital marketing analytics is the systematic process of collecting, measuring, analyzing, and interpreting data from digital channels (website, apps, paid ads, email, social) to evaluate marketing performance and guide decisions.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Core goals of analytics',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Measure effectiveness of campaigns and channels.\n• Understand user behavior and the customer journey.\n• Optimize spend and improve ROI.\n• Drive continuous improvement through testing and learning.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Introduction to Digital Marketing Analytics ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Need of Analytics:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Evidence-based decision making — replaces guesswork with measurable facts; decisions are supported by data (e.g., which ad creative yields higher ROAS).\n2. Attribution & budget allocation — identifies which channels and campaigns generate value so budgets can be reallocated to high-performing activities.\n3. Customer understanding — demographic, geographic, device and behavior data reveal audience segments, interests, and friction points.\n4. Performance measurement & accountability — KPIs show progress towards business goals (sales, leads, sign-ups).\n5. Optimization & personalization — enables A/B testing and personalization to increase conversion rates and LTV.\n6. Risk reduction & forecasting — historical data enables forecasting, seasonal planning, and spotting anomalies early.\n7. Cross-channel visibility — unifies data from search, social, email, and onsite behavior to see the whole funnel.',
          ),
        ],
      ),
    ],
  ),
};
