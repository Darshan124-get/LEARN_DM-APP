import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic2Content = {
  'Building an Email List': TopicContent(
    topicId: 'u3_t2',
    topicTitle: 'Building an Email List',
    pages: [
      ContentPage(
        subTopicTitle: 'The First Step',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Building an email list is the first step in email marketing. It helps businesses reach customers and promote offers effectively.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Embedding Sign-Up Forms',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Place sign-up forms on websites, blogs, or social media to collect emails easily.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Ways to encourage sign-ups:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Keep it simple: Ask only for basic details like name and email to make sign-up quick and easy. Long forms can discourage people from subscribing.\n* Offer discounts: Attract new subscribers by giving them special discounts or promo codes as a reward for signing up.\n* Provide exclusives: Encourage sign-ups by offering early access to new products, events, or special deals available only to subscribers.\n* Share useful content: Send valuable tips, guides, or information so subscribers feel they benefit from your emails, not just promotions.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Asking In-Person',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Businesses can collect email addresses directly from customers during purchases. Politely ask if they’d like to receive exclusive deals, special offers, or updates on new products.',
          ),
        ],
      ),
    ],
  ),
};
