import '../../models/content_model.dart';

final Map<String, TopicContent> topic10Content = {
  'Budget Allocation': TopicContent(
    topicId: 'u1_t10',
    topicTitle: 'Budget Allocation',
    pages: [
      ContentPage(
        subTopicTitle: 'Budgeting and Resource Allocation',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Essentially, budgets comprise media costs, creative production, agency fees, and digital tools and technology for the purpose of delivering on a campaign or strategy. Additionally, staff costs, training and processes can be included as part of the overall budget though this isn\'t always the case.',
          ),
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Digital marketing budget allocation is the amount of budget an organization allocates to each item of expenditure in a marketing plan. Essentially, it is a limit of money that employees cannot exceed when charging expenses in a specified amount of time.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Your digital marketing budget should support your marketing needs and set up your business to increase the net profit. However, allocating funds to marketing can be tricky if you don\'t have a clear strategy on how to invest.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Before settling on a budget, consider the stages in your sales cycle and determine which areas need a financial boost. You should also understand the overall costs of your strategies, your business goals, and the different marketing options available. You should also review your past results and determine what worked and what failed. This should guide you when allocating money for your marketing needs.',
          ),
        ],
      ),
    ],
  ),
};
