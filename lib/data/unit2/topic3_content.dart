import '../../models/content_model.dart';

final Map<String, TopicContent> u2Topic3Content = {
  'Limitations of Social Media Marketing': TopicContent(
    topicId: 'u2_t3',
    topicTitle: 'Limitations of Social Media Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Challenges of SMM',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Some of the challenges of using social media marketing platforms include the following:',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Not Built for Business',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The social media marketing platforms were not built for business, but for connecting two or more people. Social media users don’t have “buying-intent”.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Costly',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It’s costly to create and run marketing ads on social media platforms. The ad costs also increase as you target a wider audience.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Time-Consuming',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'A lot of time is required to run social media marketing ads. One has to stay active and engage potential customers constantly.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Technical Expertise Needed',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Technical skills are needed for one to design, create, and run social media ads. If you don’t have it, it may be a challenge for you to market on social media marketing platforms.',
          ),
        ],
      ),
    ],
  ),
};
