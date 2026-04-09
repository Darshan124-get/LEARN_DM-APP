import '../../models/content_model.dart';

final Map<String, TopicContent> u3Topic14Content = {
  'Disadvantages of Content Marketing': TopicContent(
    topicId: 'u3_t14',
    topicTitle: 'Disadvantages of Content Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Challenges to Consider',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. The benefits aren\'t immediate',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Content marketing can be a long process. There is normally a period of trial and error to discover what works best before you see results.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Skills and resource',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Content marketing can be time-consuming. You need to create content, publish it across your marketing channels and analyse the impact. To create certain kinds of content such as infographics and videos, you may need to outsource or develop your in-house skills.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. Finding content ideas',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It can be tricky to come up with ideas for effective new topics and formats. This will become easier as you go along and can analyse the impact of previous content.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Evaluation',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It\'s relatively easy to measure the effect your content marketing has on web traffic and online conversions. It can be harder to determine the impact of your content on brand reputation, awareness and loyalty.',
          ),
        ],
      ),
    ],
  ),
};
