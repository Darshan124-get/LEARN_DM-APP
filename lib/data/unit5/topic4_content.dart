import '../../models/content_model.dart';

final Map<String, TopicContent> u5Topic4Content = {
  'Conversion Tracking and Optimization': TopicContent(
    topicId: 'u5_t4',
    topicTitle: 'Conversion Tracking and Optimization',
    pages: [
      ContentPage(
        subTopicTitle: 'Conversion Tracking and Optimization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Conversion Tracking and Optimization refers to the process of monitoring user actions that represent desired goals (such as purchases, sign-ups, or leads) and continuously improving website or campaign elements to increase the percentage of users who complete these actions.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'A. Conversion tracking methods:',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '1. Event-based tracking (GA4)',
            content: 'Event-based tracking in GA4 is a data measurement model where every user interaction—such as page views, clicks, scrolls, and purchases—is recorded as an event, allowing more precise and flexible analysis of user behavior across websites and apps.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '2. Pageview / URL-based goals',
            content: '• A pageview or URL-based goal records a conversion when a user reaches a specific webpage, usually a thank-you or confirmation page after completing a desired action.\n• A URL-based goal tracks conversions by detecting visits to a particular URL, indicating that a user has successfully completed a predefined action such as form submission or purchase.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Conversion Tracking and Optimization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '3. E-commerce (Enhanced ecommerce)',
            content: 'E-commerce tracking is the process of measuring online shopping behavior such as product impressions, clicks, add-to-cart events, transactions, and revenue within analytics platforms like Google Analytics.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '4. Pixels and platform tracking',
            content: '• A pixel is a small piece of tracking code (usually a 1×1 transparent image or JavaScript snippet) placed on a website to collect data about user actions such as page views, clicks, conversions, sign-ups, purchases, and more.\n• It sends this data back to digital marketing platforms such as Facebook Ads, Google Ads, LinkedIn Ads, TikTok Ads, etc., for measuring performance and optimizing campaigns.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '5. UTM parameters & campaign tagging',
            content: 'UTM parameters (Urchin Tracking Module parameters) are small text codes added to the end of a URL to track how users reach your website from different marketing campaigns.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '6. Server-side tracking',
            content: 'Server-side tracking is a method of sending tracking data from your server instead of the browser, ensuring more accurate, secure, and reliable analytics.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Conversion Tracking and Optimization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '7. Offline conversion imports',
            content: 'Offline Conversion Import is the process of sending real-world conversion data (store sales, phone sales, CRM updates) back to advertising platforms to more accurately measure and optimize online campaigns.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'B. Conversion Rate Optimization (CRO) — process & tactics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'CRO Process is a systematic approach to improving the percentage of users who perform desired actions by analyzing data, identifying problems, testing solutions, and implementing winning optimizations.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Define goal & metric (e.g., increase checkout conversion by X%).\n2. Analyze — use analytics, funnels, and heatmaps to identify high-friction steps.\n3. Hypothesize — form testable hypotheses (e.g., “Shortening checkout to one page will reduce abandonment”).\n4. Prioritize — rank experiments by potential impact × ease (ICE or PIE scoring).\n5. Experiment — run A/B/n tests or multivariate tests.\n6. Measure — use statistical significance and track primary & secondary metrics.\n7. Roll out — implement winning variation sitewide.\n8. Iterate — continue experimenting and optimizing.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Tools for CRO & tracking',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• A/B testing: Google Optimize (deprecated), Optimizely, VWO.\n• Heatmaps & recordings: Hotjar, Crazy Egg, FullStory.\n• Surveys & feedback: Qualaroo, Typeform, On-site polls.\n• Session replay: FullStory, Hotjar.',
          ),
        ],
      ),
    ],
  ),
};
