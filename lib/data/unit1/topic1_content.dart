import '../../models/content_model.dart';

final Map<String, TopicContent> topic1Content = {
  'Introduction & Traditional Marketing': TopicContent(
    topicId: 'u1_t1',
    topicTitle: 'Introduction & Traditional Marketing',
    pages: [
      ContentPage(
        subTopicTitle: 'Introduction',
        blocks: [
          ContentBlock(
            type: ContentBlockType.definition,
            content: 'Digital marketing is the use of digital technologies and platforms to promote products and services, as well as to connect with potential customers.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It is an incredibly versatile and powerful tool that can be used in various ways to reach people worldwide. Digital marketing utilizes multiple digital technologies like mobile phones, computers and other digital media and platforms to deliver promotional messages.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            content: '• Greater reach\n• Improved targeting\n• Personalized messaging\n• Better ROI (Return on Investment)',
            title: 'Advantages of Digital Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It can be used for B2B (Business to Business) and B2C (Business to Consumer) marketing, depending on the goal and objectives of the campaign.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Traditional Marketing',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'What is Traditional Marketing?',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The traditional way of marketing lets businesses market their products or administrations on print media, radio and TV commercials, bill boards, business cards, and in numerous other comparable ways where Internet or web-based social networking sites were not utilized for promoting.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Print Media (Newspapers, Magazines)\n* Broadcast (Radio, TV)\n* Direct Mail\n* Outdoor (Billboards, Posters)',
          ),
          ContentBlock(
            type: ContentBlockType.image,
            content: 'lib/data/unit1/traditional.png',
            title: 'Traditional Marketing Channels',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Key Characteristics',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* There are many facets of traditional marketing and examples might include tangible items such as business cards, print ads in newspapers or magazines. It can also include posters, commercials on TV and radio, billboards and brochures. Traditional marketing is anything except digital means to brand your product or logo.\n* Another overlooked means of traditional marketing is when people find a particular business through a referral or a network and eventually you build a rapport with them.\n* Because of its longevity, people are accustomed to traditional marketing. Finding ads in magazines and newspapers, or reading billboards are still familiar activities and people still do them all the time.\n* Most of the time, traditional marketing is reaching only a local audience even though it is not limited to one.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Advantage:',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'There are some aspects where traditional marketing wins over the online advertising battle, which include Target Local Audience, Materials are for keeps, More personal and Simpler process.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'DisAdvantages:',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '*The results are not easily measured, and in many cases cannot be measured at all.\n* Traditional marketing is also more costly than digital marketing.\n* Traditional marketing is static which means there is no way to interact with the audience. It\'s more like you are throwing information in front of people and hoping that they decide to take action.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Traditional vs Digital Marketing',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Traditional Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Communication is unidirectional in traditional marketing, which means, an organization communicates about its products services with its audiences.\n* Medium of communication in traditional marketing is generally phone calls, emails, and letters.\n* Campaign in Traditional marketing takes more time as designing, preparing, and launching are involved.\n* It is best for reaching local audience.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Digital Marketing',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Communication is bidirectional in Digital Marketing as businesses can communicate with customers and customers can ask queries or make suggestions to businesses as well.\n* Medium of communication is more powerful and involves social media websites, chats, apps and Email.\n* Digital marketing campaigns can be developed quite rapidly and with digital tools, channelizing Digital Marketing campaigns is easier.\n* It is very effective for reaching global audiences.',
          ),
        ],
      ),
    ],
  ),
};
