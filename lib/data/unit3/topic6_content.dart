import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic6Content = {
  'Structure of a Successful Email Campaign': TopicContent(
    topicId: 'u3_t6',
    topicTitle: 'Structure of a Successful Email Marketing Campaign',
    pages: [
      ContentPage(
        subTopicTitle: 'Email Sections',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'An effective email marketing campaign combines good design, relevant content, and a clear purpose. Whether it’s a short promotional message or a detailed newsletter, every campaign should have three essential sections: Header, Body, and Footer.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'The Header',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'In email marketing, your header describes everything your audience sees before they open your email. The goal here is to entice your recipients to open the email and read your message.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* From Name: Sending from a recognizable name, instead of an anonymous account, will increase your open and click-through rates.\n* Subject Line: Your subject line should be personal, action-oriented, and honest. It also needs to be short so that it can attract the user’s attention.\n* Pre-header: Provide short preview of the email in addition to the subject line so that user gets idea about the content of the mail. Customize it with six to eleven words that describe why your message is valuable.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'The Body & Footer',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'The Body',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Clearly present the main message and organize content to guide the reader toward your goal.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Company Logo: Add your logo at the top of your email and make it clickable, so it leads back to your website.\n* Body Text: You must add short, clear statements to define the information want to communicate. You may choose short paragraphs, bullet lists, Q&A, or simple text links.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'The Footer',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The end of your body content does not mean the end of your email. Your footer is vital, both for compliance and maximum impact.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Social Media Links: Include links to all your active social media channels like Facebook, Twitter, LinkedIn and more.\n* Address and Contact Information: Always make it easy for your audience to respond to the email or contact you in a different way.\n* Unsubscribe Option: Provide a clear, visible link for users to opt out of future emails.',
          ),
        ],
      ),
    ],
  ),
};
