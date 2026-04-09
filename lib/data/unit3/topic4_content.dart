import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic4Content = {
  'Creating Effective Email Campaigns': TopicContent(
    topicId: 'u3_t4',
    topicTitle: 'Creating Effective Email Campaigns',
    pages: [
      ContentPage(
        subTopicTitle: 'Preparation & Branding',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Specify the Objective',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Before starting an email campaign, clearly define what you want to achieve, such as sales, brand awareness, or customer loyalty.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Choose a Relevant Email List',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Send your emails to the right audience for better engagement and results. Segment the list based on factors like location, age, or interests to make emails more personalized and effective.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Apply Branding',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Use your logo, brand colors, and fonts so your emails match your business identity.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Tips to create an engaging email design',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Add White Space: Leave some blank space around text and images to make emails look neat. It makes content easier to read and more professional.\n* Use Images: Add pictures or GIFs to make your email more attractive. They catch attention and make messages more engaging.\n* Make It Responsive: Design emails that look good on both mobile and desktop screens. Avoid large images that take too long to load.\n* Establish Visual Hierarchy: Use headings, font sizes, and alignment to organize your content. This helps readers quickly find important information.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Content & Best Practices',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Personalize Content',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Include the subscriber’s name or relevant details in your emails. Personal messages feel more engaging and build trust.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Be Conversational',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Write in a friendly and natural tone instead of being too formal. It helps create a personal connection with your readers.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Create Follow-Ups',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Send reminder or offer emails if someone doesn’t respond. Space them out properly to avoid annoying your subscribers.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Send Emails from a Real Person',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Avoid using generic addresses like no-reply@yourbusiness.com. Use a real name (e.g., Sathya from Sprout) to sound more personal and trustworthy.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'A/B Test Your Emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Test two versions of your email with small groups to see which performs better. Use the winning version to send to the rest of your audience for best results.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Follow Email and Spam Regulations',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Always follow rules like CAN-SPAM to stay compliant and avoid penalties. Don’t buy email lists, include an unsubscribe option, and use clear, honest content.',
          ),
        ],
      ),
    ],
  ),
};
