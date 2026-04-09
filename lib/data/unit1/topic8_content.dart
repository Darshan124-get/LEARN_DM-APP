import '../../models/content_model.dart';

final Map<String, TopicContent> topic8Content = {
  'Media Types': TopicContent(
    topicId: 'u1_t8',
    topicTitle: 'Media Types',
    pages: [
      ContentPage(
        subTopicTitle: 'Owned & Earned Media',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Owned Media: This refers to the digital assets your brand or company owns -whether that\'s your website, social media profiles, blog content, or imagery. Owned channels are what your business has complete control over.',
            isBold: true,
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Earned Media: Earned media refers to the exposure you earn through word-of-mouth marketing. Whether that\'s content you\'ve distributed on other websites (e.g. guest posts), PR work you\'ve been doing, or the customer experience you\'ve delivered. Earned media is the recognition you receive as a result of these efforts. You can earn media by getting press mentions and positive reviews as well as by people sharing your content via their networks (e.g. social media channels).',
            isBold: true,
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Paid Media: Paid media refers to any vehicle or channel you spend money on to catch the attention of your buyer personas. This includes things like Google Ads, paid social media posts, native advertising etc.',
            isBold: true,
          ),
        ],
      ),
    ],
  ),
};
