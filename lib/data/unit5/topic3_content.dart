import '../../models/content_model.dart';

final Map<String, TopicContent> u5Topic3Content = {
  'Tracking and Measuring Key Performance Indicators (KPIs)': TopicContent(
    topicId: 'u5_t3',
    topicTitle: 'Tracking and Measuring Key Performance Indicators (KPIs)',
    pages: [
      ContentPage(
        subTopicTitle: 'Tracking and Measuring Key Performance Indicators (KPIs) ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'KPIs are quantifiable metrics that indicate progress toward objectives. Choose KPIs that are relevant to business goals and the customer journey stage.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'KPI selection framework',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Align with business objective (awareness, acquisition, conversion, retention).\n2. Make metrics SMART — Specific, Measurable, Achievable, Relevant, Time-bound.\n3. Limit to a few leading and lagging indicators — leading (traffic, signups), lagging (sales, revenue).',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Common KPIs (with definitions & formula where relevant)',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Tracking and Measuring Key Performance Indicators (KPIs) ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Acquisition / Traffic',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Users / Unique visitors — number of distinct people visiting.\n• Sessions — total visits (one user can have many sessions).\n• New vs Returning Users — proportion of first-time vs repeat visitors.\n• Traffic by Source/Medium — channel breakdown (organic, paid, direct, referral, social).',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Engagement',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Pageviews — total pages viewed.\n• Pages per Session — average depth of visit. Formula: total pageviews ÷ sessions.\n• Average Session Duration — average time of a session.\n• Bounce Rate — % sessions with no interaction (single-page). Note: GA4 uses engagement rate instead (1 - engaged sessions/sessions).',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Conversion / Revenue',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Conversion Rate — % sessions/users completing goal. Formula: conversions ÷ sessions (or users) × 100.\n• Leads — number of captured contacts or form submissions.\n• Transactions — count of completed purchases.\n• Revenue — gross sales amount (use e-commerce tracking).\n• Average Order Value (AOV) — revenue ÷ transactions.\n• Customer Acquisition Cost (CAC) — total marketing spend ÷ number of new customers.\n• Return on Ad Spend (ROAS) — revenue from ads ÷ ad spend.\n• Cost Per Acquisition (CPA) — ad spend ÷ conversions.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Retention & Lifetime Value',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Churn Rate — % customers lost over a period.\n• Customer Lifetime Value (CLV) — predicted net profit from a customer over lifetime.\n• Repeat Purchase Rate — % customers who bought more than once.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Tracking and Measuring Key Performance Indicators (KPIs) ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Channel-specific KPIs',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• SEO: organic sessions, impressions, CTR, ranking positions.\n• Paid Search: CPC, CTR, quality score, CPA, impression share.\n• Social: engagement rate, reach, shares, video view-through rate.\n• Email: open rate, click-through rate (CTR), deliverability, unsubscribe rate.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'KPI measurement considerations',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Define scope and denominator (e.g., conversion rate per sessions vs per users).\n• Use consistent naming and time windows when reporting.\n• Segment KPIs: by channel, campaign, device, geography — segments reveal deeper insights.\n• Control for seasonality: compare week-over-week and year-over-year as relevant.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Examples of KPI dashboards (what to include)',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '• Executive dashboard: users, conversion rate, revenue, ROAS (Return On Ad Spend), top channel performance.\n• Channel dashboard: impressions, clicks, CPC (Cost Per Click), CTR (Click through Rate), CPA (Cost per Acquisition), conversions per campaign.\n• E-commerce dashboard: revenue, AOV (Average Order Value), transactions, product performance, cart abandonment.\n• Acquisition funnel: sessions → product views → add-to-cart → checkout → purchase (with drop-off % between steps).',
          ),
        ],
      ),
    ],
  ),
};
