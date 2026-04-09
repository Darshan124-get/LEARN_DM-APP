import '../../models/content_model.dart';

final Map<String, TopicContent> topic7Content = {
  'Buyer Persona': TopicContent(
    topicId: 'u1_t7',
    topicTitle: 'Buyer Persona',
    pages: [
      ContentPage(
        subTopicTitle: 'Build Your Buyer Persona',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Build your buyer personas.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Buyer personas represent your ideal customer(s) and can be created by researching, surveying, and interviewing your business\'s target audience. The information you need to learn about your personas includes:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: 'Name of the persona, Job title, Company size and industry, Title/ details of role, Gender, Salary, Education, Location, Age, Education',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Pain points - these are specific problems that your current or prospective customers face e.g. they want to save money or time and are looking for a product or service to help them do that.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Goals, What types of content/promotion they like/dislike\n• Fears/motivations, Common objections during the sales processes',
          ),
        ],
      ),
    ],
  ),
};
