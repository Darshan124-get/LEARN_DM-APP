import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic22Content = {
  'Content Marketing Metrics & Analytics': TopicContent(
    topicId: 'u3_t22',
    topicTitle: 'Content Marketing Metrics and Analytics',
    pages: [
      ContentPage(
        subTopicTitle: 'Performance Metrics (1-4)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Content marketing metrics are the measurable data points used to evaluate how well your content is performing in achieving your marketing goals — such as increasing brand awareness, driving engagement, generating leads, or boosting sales.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Awareness Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Measure how many people are discovering your content.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Website Traffic: Number of visitors to your website or content pages.\n* Unique Visitors: Counts individuals rather than total visits.\n* Page Views: Total times a page or post was viewed.\n* Impressions: How often your content is displayed (e.g., on social media or search).\n* Organic Search Traffic: Visitors coming from search engines (SEO performance).\n* Referral Traffic: Visitors from external sites linking to your content.\n* Social Reach: Number of people who saw your content on social media.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Engagement Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Show how effectively your content captures audience interest.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Average Time on Page: How long users stay on a content page.\n* Bounce Rate: Percentage of visitors leaving without interacting further.\n* Scroll Depth: How far down a page readers scroll.\n* Comments & Shares: Indicators of community interaction and virality.\n* Likes, Reactions, Saves: Engagement signals on social media.\n* Pages per Session: How many pages a user visits per site session.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Conversion Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Measure how well your content drives desired actions.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Click-Through Rate (CTR): Percentage of people who clicked on a link or CTA.\n* Lead Conversion Rate: Percentage of visitors converting into leads (e.g., signing up, downloading an ebook).\n* Sales Conversion Rate: Percentage of leads turning into paying customers.\n* Cost per Conversion (CPC): How much you spend to gain a lead or customer.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Retention & Loyalty Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Assess how content helps maintain audience interest and loyalty.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Returning Visitors: Percentage of repeat site visitors.\n* Email Open & Click Rates: Engagement with content distributed via email.\n* Customer Retention Rate: How well you keep customers over time.\n* Content Downloads / Resource Access: Ongoing engagement with your materials.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'SEO, ROI & Analytics Tools',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. SEO Performance Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Track how content contributes to search visibility.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Keyword Rankings: Position of targeted keywords in search results.\n* Backlinks: Number and quality of external sites linking to your content.\n* Domain Authority (DA): Measure of overall SEO strength.\n* Organic CTR: Click-through rate from search results.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. ROI & Financial Metrics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Determine the overall return on content marketing investment.',
          ),
          ContentBlock(
            type: ContentBlockType.formula,
            content: 'Content Marketing ROI = ((Revenue − Cost) / Cost) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Cost per Lead: How much it costs to generate a lead through content.\n* Customer Acquisition Cost (CAC): Total cost of acquiring a customer.\n* Revenue Influenced by Content: Attribution of sales or deals influenced by content touchpoints.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Content Marketing Analytics',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Refers to the process of collecting, measuring, analyzing, and interpreting data related to your content marketing efforts — to understand how well your content is performing and how it contributes to your business goals.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Tools for Content Marketing Analytics',
          ),
          ContentBlock(
            type: ContentBlockType.table,
            content: '''| Purpose | Popular Tools |
| :--- | :--- |
| Website Analytics | Google Analytics 4, Adobe Analytics |
| Social Media Analytics | Hootsuite, Sprout Social, Buffer |
| SEO | Ahrefs, SEMrush, Moz, Google Search Console |
| Email Marketing | HubSpot, Mailchimp, ActiveCampaign |
| Attribution & ROI | HubSpot, Google Looker Studio, Supermetrics |''',
          ),
        ],
      ),
    ],
  ),
};
