import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic10Content = {
  'Email Marketing Metrics': TopicContent(
    topicId: 'u3_t10',
    topicTitle: 'Email Marketing Metrics',
    pages: [
      ContentPage(
        subTopicTitle: 'Core Performance Metrics (1-8)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Email marketing metrics are key indicators that help evaluate the performance and success of email campaigns.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Bounce Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Bounce rate is the percentage of emails that failed to reach recipients. It helps monitor email deliverability and list quality.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Hard bounces: Permanent errors (invalid or closed email addresses).\n* Soft bounces: Temporary issues (full inbox or server error).',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Bounced emails / Emails sent) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Delivery Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Shows how many emails were successfully delivered to recipients (including inbox, promotions, or spam folders).',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Delivered emails / Emails sent) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Deliverability Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Indicates how many emails reached subscribers’ inboxes rather than the spam folder.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Emails delivered to inbox / Emails sent) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Spam Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Measures how many recipients marked your email as spam — a crucial indicator of sender reputation.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Spam complaints / Emails delivered) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Open Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Shows the percentage of delivered emails that were opened by recipients. It reflects how effective your subject line and timing are.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Opened emails / Emails delivered) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. Click-Through Rate (CTR)',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The percentage of recipients who clicked one or more links within your email, showing engagement and interest.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Total clicks / Emails delivered) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '7. Click-to-Open Rate (CTOR)',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Measures the percentage of people who clicked links out of those who opened the email, indicating content effectiveness.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Total clicks / Emails opened) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '8. Conversion Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Percentage of recipients who completed the desired action (e.g., purchase, signup). This is the key measure of campaign success.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Conversions / Emails delivered) × 100',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Advanced & Business Metrics (9-16)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '9. Unsubscribe Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Shows how many recipients opted out of your mailing list. Keeping this low maintains good deliverability.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Unsubscribes / Emails delivered) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '10. List Growth Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Measures how your subscriber list is expanding. A growing list shows healthy engagement.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: [(New subscribers − (Unsubscribes + Spam complaints)) / Total list size] × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '11. Churn Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Indicates how many subscribers are lost (through unsubscribes, bounces, or inactivity).',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Churned subscribers / Starting list size) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '12. Return on Investment (ROI)',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Evaluates the profitability of an email campaign by comparing revenue and cost.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: [(Sales generated − Campaign cost) / Campaign cost] × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '13. Read Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Tracks how many subscribers actually read your email (spent time on it), not just opened it. It shows content relevance.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '14. Reply Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Percentage of recipients who replied to your email, showing engagement and content quality.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Replies / Emails delivered) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '15. Submission Rate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Used for AMP or interactive emails to track form submissions, polls, or surveys.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Formula: (Unique submissions / Emails opened) × 100',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '16. Email Client Share',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Analyzes which email platforms (like Gmail, Outlook, Apple Mail) your audience uses. It helps optimize design and compatibility for better engagement.',
          ),
        ],
      ),
    ],
  ),
};
