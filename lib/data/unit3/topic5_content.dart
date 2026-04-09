import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic5Content = {
  'Types of Email Campaigns (Detailed)': TopicContent(
    topicId: 'u3_t5',
    topicTitle: 'Email Campaign Types',
    pages: [
      ContentPage(
        subTopicTitle: 'Common Campaign Types (1-5)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'There are many types of email campaigns, so it is necessary to choose a style that will help you achieve your goal.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Welcome emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A welcome email is sent when a user subscribes to your mailing list. Ask clients to set their preferences regarding email frequency and the content they are going to receive.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Announcement emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'These are sent to announce an upcoming holiday, event, release of a new product or feature, etc. The aim is to make subscribers interested, encourage them to buy or to visit.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Testimonial request emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'This email campaign is sent to ask clients to leave feedback by commenting, reviewing, or completing a survey to improve the service.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Holiday emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'This type of email campaign engages people with holiday discounts before any public holidays. It builds trust and strengthens positive emotions associated with your brand.\nInvitation emails: This email campaign invites subscribers to visit an online webinar, a party, a conference, etc.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. Seasonal emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Intended for sending relevant seasonal offers like umbrellas in Fall, or sunglasses in Summer, for instance.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Common Campaign Types (6-11)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. Reactivation emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Emails sent to inactive clients who lost interest or have forgotten about your company. Don’t just say goodbye to them, try to reactivate and remind them how much value you can share.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '7. Abandoned shopping cart emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Sometimes subscribers leave items in the shopping cart without buying them for some reason. An abandoned cart email suggests that subscribers return to their carts and inspires them to complete the purchase.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '8. Cross-selling emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'This type of email campaign promotes related products. If your client bought a smartphone, a phone case would be great to cross-sell.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '9. Up selling emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It describes and offers more advanced, upgrades, and expensive products than the customer considered or bought before.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '10. Newsletters',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A common type of email that shares useful, nonpromotional information. It helps build trust and long-term relationships with customers.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '11. Anniversary Emails',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Sent to celebrate company milestones and thank loyal customers, helping boost sales and brand loyalty.',
          ),
        ],
      ),
    ],
  ),
};
