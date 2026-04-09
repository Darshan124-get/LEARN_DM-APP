import '../../models/content_model.dart';

final Map<String, TopicContent> topic9Content = {
  'Goals & SMART': TopicContent(
    topicId: 'u1_t9',
    topicTitle: 'Goals & SMART',
    pages: [
      ContentPage(
        subTopicTitle: 'Digital Marketing Goals and Objectives',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Without setting clear digital marketing goals and objectives, it can be difficult to measure the success of your campaigns in any concrete way. It can also be a major struggle to optimize your return on investment for your digital advertisement spending.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Digital marketing goals and objectives are essentially the metrics that you will use to measure the success of your campaigns.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'They can include one or more of the following:',
            isBold: true,
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Generate more leads\n* Improve your conversion rate\n* Increase your sales\n* Boost your traffic',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'How to set digital marketing goals and objectives',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It is also important that your teams set SMART marketing goals. That is to say that all digital marketing goals and objectives should be:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Specific\n* Measurable\n* Attainable\n* Relevant\n* Time-bound',
          ),
        ],
      ),
    ],
  ),
};
