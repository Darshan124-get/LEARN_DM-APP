import '../../models/content_model.dart';

final Map<String, TopicContent> u2Topic2Content = {
  'Social Media Platforms and Their Features': TopicContent(
    topicId: 'u2_t2',
    topicTitle: 'Social Media Platforms and Their Features',
    pages: [
      ContentPage(
        subTopicTitle: 'Main Platforms (1-4)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '1. Facebook',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Facebook has more than 2.27 billion active monthly users, which makes it your number one choice for a social media marketing platform.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'With the Facebook Ads Manager, you can create ads that target users based on factors such as age, location, gender, relationship status, level of education, interests, job title, purchase behaviour, device usage, etc.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '2. Twitter',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Twitter has an average of 186 million daily active users. It is a fast-paced platform, and many users visit it to get new information.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* It makes it a good marketing platform for companies that publish original content regularly.\n* Twitter also makes it easy for its users to share links to new blog posts and pages.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '3. LinkedIn',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'LinkedIn is known as the primary social networking site for professionals. User can use it to update customers about the business, recruit new team members, and connect with industry partners.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            content: '* Since it’s a professional network, it makes the best choice for B2B social media marketing.\n* Forbes ranks it as the best platform for generating leads, and it accounts for 46% of the social media traffic that generates on company websites for B2B firms.',
            title: 'LinkedIn for B2B',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '4. Instagram',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Instagram is owned by Facebook, and it boasts of more than a million monthly active users. It has similar advertising options as Facebook.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Instagram is a visual platform that allows user to showcase the personality of the business\n* It is not a text-heavy platform, and it doesn’t allow links within posts.\n* You have access to several tools that you can use to improve the creative experience of your audience.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Instagram is the best platform for your business if you need to reach your customers through photos and videos. You can post photos of your products in use and ask your followers to do the same.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Main Platforms (5-7)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '5. YouTube',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'YouTube has over 2 billion registered users. It is the best social media platform for highlighting the company culture and creating tutorials and demonstrations.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'If your company is capable of creating its content, YouTube can be a great platform for connecting to users. Apart from the views that you get directly on the platform, you can also use YouTube to host videos to be embedded to your site.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '6. Pinterest',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Pinterest has over 400 million monthly active users, and it’s a social media platform for sharing products. If you have an eCommerce business, Pinterest is must for you.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* 87% of pinners have purchased an item because of Pinterest.\n* You can upload individual photos alongside short descriptions and links to the product page.\n* Pinterest also has a built-in shopping feature that makes it easier for businesses to promote their products on their site.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '7. Reddit',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Reddit has more than 430 million monthly active users. It is a good platform for audience or content reach and interacting with niche audiences.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'The users can share links, content, or ask questions on topic groups known as subreddits. Marketers can use Reddit as a research tool to know what their audience is talking about and then create content based on that.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Alternative Platforms (8-9)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '8. Snapchat',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Snapchat has more than 238 million daily active users. It is a good platform for sending real-time updates and promoting events.',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* Photos and videos remain active on the platform for 24 hours.\n* Good for promoting timely events, like product launches or a conference.\n* Allows custom, branded geotags to promote events in particular locations.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Snapchat is a well-known platform for an audience that skews younger, making it the best platform to target college students.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: '9. Tumblr',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Tumblr is a microblogging platform to help you reach a target audience aged between 16 and 34 years. It has 507.2 million registered blogs.',
          ),
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'It has the youngest demographic of all social media sites and its users are very active. However, if you’re not familiar with the platform, it can be challenging for you to market your brand on it.',
          ),
        ],
      ),
    ],
  ),
};
