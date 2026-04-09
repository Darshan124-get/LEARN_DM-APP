import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic9Content = {
  'Measuring Email Marketing Success': TopicContent(
    topicId: 'u3_t9',
    topicTitle: 'Measuring Email Marketing Success',
    pages: [
      ContentPage(
        subTopicTitle: 'Measuring Performance',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Steps to Measure Email Marketing Success',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 1: Understand What to Measure',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Identify key performance indicators (KPIs) like open rate, click rate, conversions, and unsubscribes. Know what each metric means and how it affects decisions.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 2: Create Goals',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Set clear goals (e.g., increasing sales, brand awareness, or customer engagement). These goals guide what metrics to focus on.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 3: Define KPIs',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Establish both positive KPIs (like open or conversion rate uplift) and negative ones (like unsubscribe or bounce rate) to get a full performance view.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 4: Track Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Use your email platform to automatically track delivery, engagement, and conversion data to evaluate campaign performance.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Evaluation & Improvement',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 5: Evaluate Regularly',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Daily: Open rate, bounce rate, and delivery performance.\n* Weekly: Overall campaign results, conversions, click-throughs, unsubscribes, and spam complaints.\n* Monthly: Opens per customer, revenue per email, mobile open rate, and email client trends.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Step 6: Improve Continuously',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Compare results with benchmarks to identify weak areas. Focus efforts where improvements can have the biggest impact. Understanding how metrics influence one another helps refine strategies and boost overall campaign success.',
          ),
        ],
      ),
    ],
  ),
};
