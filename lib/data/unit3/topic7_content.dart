import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic7Content = {
  'Email Marketing Automation': TopicContent(
    topicId: 'u3_t7',
    topicTitle: 'Email Marketing Automation',
    pages: [
      ContentPage(
        subTopicTitle: 'Overview & Advantages',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Email Marketing Automation is the process of using software to automatically send personalized and timely emails to customers based on specific actions or criteria, without manual effort.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It can welcome new subscribers, remind customers of abandoned carts, send purchase summaries, or share follow-up content like case studies.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Advantages of email marketing automation',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Time savings: Email marketing automation reduces the time you spend manually compiling email lists, scheduling sends, monitoring responses, etc.\n* Scalability: Automated workflows can serve many users at once. As your audience grows, the same setup continues to reach new subscribers.\n* Cost Efficiency: You pay only for the number of emails sent or contacts managed. This makes it a budget-friendly and adjustable option.\n* Personalization capabilities: You send emails in response to individual customers’ behavior, interests, and previous interactions with your brand.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Types of Automation',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Types of Email Marketing Automation',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Abandoned Cart Emails: Automatically sent to users who add items to their cart but don’t complete the purchase, encouraging them to return and buy.\n* Post-Purchase Cross-Sell and Upsell Emails: Sent to existing customers to suggest related or upgraded products. Cross-selling promotes additional items, while upselling encourages purchasing higher-value versions.\n* Product or Feature View Emails: Triggered when users view certain products or pages on your site. These emails share more details or offers to encourage purchase.\n* Welcome Emails: Automatically sent to new subscribers or customers to greet them and introduce your brand.\n* Drip Email Campaigns: A sequence of automated emails sent over time based on user actions or behavior, guiding them through the customer journey.',
          ),
        ],
      ),
    ],
  ),
};
