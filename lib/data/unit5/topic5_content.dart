import '../../models/content_model.dart';

final Map<String, TopicContent> u5Topic5Content = {
  'Reporting and Data Visualization': TopicContent(
    topicId: 'u5_t5',
    topicTitle: 'Reporting and Data Visualization',
    pages: [
      ContentPage(
        subTopicTitle: 'Reporting and Data Visualization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Reporting converts data into insights and recommended actions. Good reports answer questions, not just display numbers.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'A. Types of reports',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Executive summary (C-level): High-level KPI snapshot — revenue, ROI, growth trends, major risks/opportunities.\n• Marketing manager report: Channel-level performance, campaign ROAS, lead quality metrics.\n• Campaign report: Ad impressions, clicks, CPC, CPA, conversions, creative performance.\n• E-commerce report: Product performance, funnel, cart abandonment, revenue by product/category.\n• Technical/implementation report: Data quality checks, tracking errors, validation logs.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Reporting and Data Visualization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'B. Visualization best practices',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '1. Choose the right chart',
            content: '• Time-series → line chart.\n• Category comparisons → bar chart.\n• Composition → stacked bar / area for parts of whole (use sparingly).\n• Distribution → histogram.\n• Relationship → scatter plot.\n• Funnels → funnel chart for stages.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '2. Keep dashboards goal-oriented',
            content: 'Each dashboard answers specific business questions. Avoid clutter.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '3. Use clear labels & context',
            content: 'Include time range, currency units, and comparisons (vs prior period or target).',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '4. Highlight insights',
            content: 'Use callouts, annotations, or short commentary to explain anomalies or recommended actions.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '5. Use segmentation & filters',
            content: 'Allow drilling by device, geography, channel, campaign.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '6. Use consistent color & naming',
            content: 'Ensures clarity across reports.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '7. Prioritize mobile-friendly reporting for on-the-go stakeholders.',
            content: '',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Reporting and Data Visualization ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'C. Tools for reporting & visualization',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Google Looker Studio — free, integrates with GA, Ads, Sheets. Good for interactive reports.\n• Tableau — advanced visualization and analytics.\n• Power BI — enterprise BI with deep Excel integration.\n• Excel / Google Sheets — quick ad-hoc analysis, pivot tables, charts.\n• GA4 built-in reports — Realtime, Life cycle, User, Events reports.\n• BI & data warehouses — BigQuery, Snowflake for big data and custom analysis.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'D. Structure of a good report',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Headline / Executive summary — 1–2 lines: “Sales down 8% month-over-month driven by drop in paid search conversions.”\n2. Top-level KPIs — current figures and % change vs target/previous period.\n3. What changed & why — concise analysis supported by charts.\n4. Segments & drivers — which campaigns, channels, or pages caused the change.\n5. Actions & recommendations — prioritized next steps and owners.\n6. Appendix / raw data links — for deeper inspection.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'E. Example report components (marketing funnel)',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Awareness: Impressions, reach, CPM, top channels.\n• Consideration: Clicks, CTR, pageviews, time on page.\n• Conversion: Conversion rate, goal completions, CPA, revenue.\n• Retention: Repeat purchase rate, churn, engagement.',
          ),
        ],
      ),
    ],
  ),
};
