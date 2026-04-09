import '../../models/content_model.dart';

final Map<String, TopicContent> topic4Content = {
  'Challenges': TopicContent(
    topicId: 'u1_t4',
    topicTitle: 'Challenges',
    pages: [
      ContentPage(
        subTopicTitle: 'Digital Marketing Challenges or Disadvantages',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Some of the most common digital marketing challenges include:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: '1. Keeping Up with Technology: Digital marketing is constantly evolving, with new technologies and platforms emerging all the time. It can be difficult to stay up to date on the latest trends and make sure your campaigns are optimized for the best performance.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: '2. Reaching Your Audience: Knowing who your target audience is and how to reach them can be a challenge in itself. You need to know where your audience is online, what platforms they are using, and how to effectively engage them with your content or message.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: '3. Measuring ROI: Digital marketing campaigns are often difficult to measure in terms of return on investment (ROI). This can make it difficult to determine which campaigns are working and which ones need to be improved or changed.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: '4. Managing Multiple Channels: Managing multiple digital marketing channels at once can be a challenge for marketers. It requires a lot of time and effort to make sure all channels are properly managed and updated with fresh content or messages.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: '5. Adapting Quickly: Digital marketing trends move quickly, so you need to be able to adapt quickly in order to stay ahead of the competition.',
          ),
        ],
      ),
    ],
  ),
};
