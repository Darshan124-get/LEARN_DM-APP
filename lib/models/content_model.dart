
enum ContentBlockType {
  title,
  definition,
  sectionHeading,
  paragraph,
  bulletPoints,
  keyPoints,
  formula,
  example,
  image,
  table,
}

class ContentBlock {
  final ContentBlockType type;
  final String content;
  final String? title; // Optional title for blocks like Example or Key Points
  final bool isBold;

  ContentBlock({
    required this.type,
    required this.content,
    this.title,
    this.isBold = false,
  });
}

class ContentPage {
  final String subTopicTitle;
  final List<ContentBlock> blocks;

  ContentPage({
    required this.subTopicTitle,
    required this.blocks,
  });
}

class TopicContent {
  final String topicId;
  final String topicTitle;
  final List<ContentPage> pages;

  TopicContent({
    required this.topicId,
    required this.topicTitle,
    required this.pages,
  });
}
