import '../models/mcq_model.dart';

class McqData {
  static final Map<String, List<McqModel>> unitMcqs = {
    'Unit 1': [
      McqModel(
        question: 'Mobile marketing promotes products through which devices?',
        options: ['Television', 'Newspapers', 'Mobile devices', 'Radio'],
        correctAnswerIndex: 2,
        explanation: 'Mobile marketing specifically targets users on handheld devices like smartphones and tablets.',
      ),
      McqModel(
        question: 'Which of the following is NOT a mobile marketing channel?',
        options: ['SMS', 'MMS', 'Billboard', 'Mobile apps'],
        correctAnswerIndex: 2,
        explanation: 'Billboards are a form of traditional outdoor advertising, whereas SMS, MMS, and apps are mobile-specific channels.',
      ),
      McqModel(
        question: 'Push notifications are sent through:',
        options: ['Television', 'Apps', 'Newspapers', 'Magazines'],
        correctAnswerIndex: 1,
        explanation: 'Push notifications are clickable pop-up messages sent directly to a user\'s device through an installed application.',
      ),
      McqModel(
        question: 'QR code marketing directs users to:',
        options: ['TV programs', 'Websites or offers', 'Radio stations', 'Newspapers'],
        correctAnswerIndex: 1,
        explanation: 'QR codes are scanned by mobile devices to quickly navigate users to specific URLs, landing pages, or promotional offers.',
      ),
      McqModel(
        question: 'Mobile search ads often include:',
        options: ['Click-to-call feature', 'TV integration', 'Newspaper coupons', 'None'],
        correctAnswerIndex: 0,
        explanation: 'Mobile search ads leverage device capabilities by providing buttons that allow users to call the business directly from the search results.',
      ),
      McqModel(
        question: 'Ads displayed inside apps are called:',
        options: ['Mobile app marketing', 'Print marketing', 'Email marketing', 'Banner printing'],
        correctAnswerIndex: 0,
        explanation: 'Mobile app marketing involves delivering advertisements within mobile applications to engage active users.',
      ),
      McqModel(
        question: 'Facebook boosted posts are an example of:',
        options: ['Mobile search ads', 'Social media promotion', 'SMS marketing', 'QR marketing'],
        correctAnswerIndex: 1,
        explanation: 'Boosted posts are a form of paid social media promotion used to reach a wider audience on platforms like Facebook.',
      ),
      McqModel(
        question: 'Location-based marketing uses:',
        options: ['GPS data', 'Television ads', 'Magazines', 'Posters'],
        correctAnswerIndex: 0,
        explanation: 'Location-based marketing relies on GPS, Wi-Fi, or cellular data to deliver relevant messages to users based on their current physical position.',
      ),
      McqModel(
        question: 'SMS marketing is mainly used for:',
        options: ['Sending promotional messages', 'Television ads', 'Radio shows', 'Hoardings'],
        correctAnswerIndex: 0,
        explanation: 'SMS (Short Message Service) marketing is a direct method of sending promotional or informational messages to customers\' mobile phones.',
      ),
      McqModel(
        question: 'QR codes are scanned using:',
        options: ['Printer', 'Scanner machine', 'Mobile camera', 'Radio'],
        correctAnswerIndex: 2,
        explanation: 'The camera on a smartphone combined with a scanning app or built-in feature is used to interpret QR code data.',
      ),
      McqModel(
        question: 'Mobile marketing is more cost-effective than:',
        options: ['Email', 'SMS', 'TV advertising', 'Apps'],
        correctAnswerIndex: 2,
        explanation: 'Mobile marketing generally requires less investment than traditional TV commercials while reaching a more targeted audience.',
      ),
      McqModel(
        question: 'Geo-fencing helps in:',
        options: ['Email filtering', 'Location-based targeting', 'Printing', 'Web hosting'],
        correctAnswerIndex: 1,
        explanation: 'Geo-fencing creates a virtual boundary around a location, triggering ads when a user enters or exits that area.',
      ),
      McqModel(
        question: 'Push notifications ensure:',
        options: ['Delayed delivery', 'Instant delivery', 'No delivery', 'Printed messages'],
        correctAnswerIndex: 1,
        explanation: 'Push notifications are delivered in real-time to the user\'s screen, ensuring immediate visibility.',
      ),
      McqModel(
        question: 'Mobile personalization improves:',
        options: ['User experience', 'Printing cost', 'Radio ads', 'None'],
        correctAnswerIndex: 0,
        explanation: 'Tailoring content to individual user preferences and behavior creates a more relevant and satisfying user experience.',
      ),
      McqModel(
        question: 'Multi-channel marketing includes:',
        options: ['Only SMS', 'Only email', 'SMS, email, apps, social media', 'Only apps'],
        correctAnswerIndex: 2,
        explanation: 'Multi-channel marketing integrates various communication streams like SMS, email, and social media to reach the customer.',
      ),
      McqModel(
        question: 'One drawback of mobile marketing is:',
        options: ['Low cost', 'High engagement', 'Lack of attention', 'Easy sharing'],
        correctAnswerIndex: 2,
        explanation: 'Because mobile users are often on the go, their attention spans can be short, making it harder to capture their focus.',
      ),
      McqModel(
        question: 'Ad blockers prevent:',
        options: ['User login', 'Ad display', 'SMS sending', 'Push notification'],
        correctAnswerIndex: 1,
        explanation: 'Ad blockers are software designed to hide or prevent digital advertisements from appearing on websites or in apps.',
      ),
      McqModel(
        question: 'Poor mobile optimization causes:',
        options: ['Better UX', 'Landing page issues', 'Faster loading', 'Higher retention'],
        correctAnswerIndex: 1,
        explanation: 'If a site isn\'t optimized for mobile, it may lead to display errors and navigation issues on landing pages.',
      ),
      McqModel(
        question: 'Too many pop-ups can:',
        options: ['Improve trust', 'Increase loyalty', 'Irritate users', 'Reduce cost'],
        correctAnswerIndex: 2,
        explanation: 'Frequent or intrusive pop-up ads can disrupt the user\'s experience and lead to frustration or app abandonment.',
      ),
      McqModel(
        question: 'Mobile marketing depends heavily on:',
        options: ['Newspaper access', 'Smartphones & Internet', 'TV', 'Radio'],
        correctAnswerIndex: 1,
        explanation: 'Modern mobile marketing requires both compatible mobile hardware (smartphones) and a data connection (internet).',
      ),
      McqModel(
        question: 'Responsive design improves:',
        options: ['Bounce rate', 'User experience', 'Printing', 'Cost of paper'],
        correctAnswerIndex: 1,
        explanation: 'Responsive design ensures a website looks and functions well on all screen sizes, significantly improving user experience.',
      ),
      McqModel(
        question: 'SMS campaigns are effective because of:',
        options: ['High open rate', 'Low internet', 'No engagement', 'Delay'],
        correctAnswerIndex: 0,
        explanation: 'SMS messages have a very high open rate as most users read their text messages almost immediately.',
      ),
      McqModel(
        question: 'Voice search optimization helps in:',
        options: ['Printing ads', 'Voice assistant discovery', 'TV promotion', 'Radio ads'],
        correctAnswerIndex: 1,
        explanation: 'Optimizing for voice ensures that users can find your business through voice-activated assistants like Siri or Google Assistant.',
      ),
      McqModel(
        question: 'In-app messaging appears:',
        options: ['Outside the app', 'Inside the app', 'On TV', 'In email'],
        correctAnswerIndex: 1,
        explanation: 'In-app messages are delivered and viewed while the user is actively using that specific mobile application.',
      ),
      McqModel(
        question: 'Personalized campaigns increase:',
        options: ['Irrelevance', 'Sales', 'Spam', 'Errors'],
        correctAnswerIndex: 1,
        explanation: 'By delivering relevant content to the right user, personalized campaigns are more likely to drive conversions and sales.',
      ),
      McqModel(
        question: 'First stage of app marketing is:',
        options: ['Retention', 'Acquisition', 'Loyalty', 'Exit'],
        correctAnswerIndex: 1,
        explanation: 'Acquisition is the critical first stage focused on getting users to discover and download the app.',
      ),
      McqModel(
        question: 'Encouraging first action is called:',
        options: ['Retention', 'Activation', 'Exit', 'Crash'],
        correctAnswerIndex: 1,
        explanation: 'Activation is the process of guiding the user to perform their first meaningful action within the app, like signing up.',
      ),
      McqModel(
        question: 'Long-term satisfaction stage is:',
        options: ['Loyalty', 'Activation', 'Acquisition', 'Bounce'],
        correctAnswerIndex: 0,
        explanation: 'Loyalty is the final stage where users are consistently satisfied and become regular, repeat users of the app.',
      ),
      McqModel(
        question: 'Onboarding flow helps users to:',
        options: ['Uninstall', 'Learn features', 'Delete app', 'Block ads'],
        correctAnswerIndex: 1,
        explanation: 'The onboarding process is designed to educate new users about the app\'s benefits and how to use its key features.',
      ),
      McqModel(
        question: 'Discounts and coupons improve:',
        options: ['Deletion', 'Retention', 'Errors', 'Spam'],
        correctAnswerIndex: 1,
        explanation: 'Offering incentives like discounts encourages users to keep using the app regularly, thereby improving retention.',
      ),
      McqModel(
        question: 'Geo-targeting uses:',
        options: ['IP address', 'Radio', 'TV', 'Newspaper'],
        correctAnswerIndex: 0,
        explanation: 'Geo-targeting often uses IP addresses to determine a user\'s general location and deliver region-specific content.',
      ),
      McqModel(
        question: 'Geo-fencing creates:',
        options: ['Real fence', 'Virtual boundary', 'Print ad', 'Billboard'],
        correctAnswerIndex: 1,
        explanation: 'Geo-fencing uses technology to establish a virtual perimeter around a real-world geographic area.',
      ),
      McqModel(
        question: 'Beaconing uses:',
        options: ['Bluetooth devices', 'TV ads', 'Radio waves only', 'Posters'],
        correctAnswerIndex: 0,
        explanation: 'Beacons utilize Bluetooth Low Energy (BLE) technology to send signals to nearby smartphones to trigger location-based actions.',
      ),
      McqModel(
        question: 'Geo-conquesting targets:',
        options: ['Own customers', 'Competitor’s nearby customers', 'TV viewers', 'Newspaper readers'],
        correctAnswerIndex: 1,
        explanation: 'Geo-conquesting is a strategy to attract customers who are physically near a competitor\'s business location.',
      ),
      McqModel(
        question: 'Hyperlocal marketing focuses on:',
        options: ['Country level', 'Global level', 'Small area like street', 'Continent'],
        correctAnswerIndex: 2,
        explanation: 'Hyperlocal marketing targets a very specific, small geographical area, such as a single neighborhood or street corner.',
      ),
      McqModel(
        question: 'Mobile app analytics tracks:',
        options: ['User interaction', 'TV ads', 'Printing', 'None'],
        correctAnswerIndex: 0,
        explanation: 'App analytics tools monitor how users browse, click, and behave within a mobile application.',
      ),
      McqModel(
        question: 'Bounce rate is part of:',
        options: ['Mobile web analytics', 'Radio', 'TV', 'Posters'],
        correctAnswerIndex: 0,
        explanation: 'Bounce rate is a metric in web analytics representing the percentage of visitors who leave a site after viewing only one page.',
      ),
      McqModel(
        question: 'CPC stands for:',
        options: ['Cost Per Click', 'Click Per Cost', 'Customer Paid Cost', 'None'],
        correctAnswerIndex: 0,
        explanation: 'CPC (Cost Per Click) is a digital advertising model where an advertiser pays for each click their ad receives.',
      ),
      McqModel(
        question: 'CRM analytics focuses on:',
        options: ['Customer engagement', 'Printing', 'TV', 'Radio'],
        correctAnswerIndex: 0,
        explanation: 'CRM analytics evaluates customer data to improve relationships, engagement, and long-term retention.',
      ),
      McqModel(
        question: 'First phase of measurement is:',
        options: ['Analyze', 'Establish objectives', 'Exit', 'Delete'],
        correctAnswerIndex: 1,
        explanation: 'Before tracking anything, you must first establish clear objectives so you know what success looks like.',
      ),
      McqModel(
        question: 'A/B testing compares:',
        options: ['Two versions', 'Three versions', 'TV & Radio', 'None'],
        correctAnswerIndex: 0,
        explanation: 'A/B testing (or split testing) involves comparing two versions (A and B) of a variable to see which performs better.',
      ),
      McqModel(
        question: 'Segmentation divides users by:',
        options: ['Behavior & age', 'TV channel', 'Newspaper', 'Radio'],
        correctAnswerIndex: 0,
        explanation: 'Segmentation is the process of splitting a broad target audience into subsets based on demographics, behavior, or interests.',
      ),
      McqModel(
        question: 'Predictive analytics uses:',
        options: ['Past data', 'Guessing', 'Printing', 'TV'],
        correctAnswerIndex: 0,
        explanation: 'Predictive analytics uses historical data and statistical algorithms to identify likely future outcomes and trends.',
      ),
      McqModel(
        question: 'Personalization increases:',
        options: ['Irrelevance', 'Engagement', 'Spam', 'Errors'],
        correctAnswerIndex: 1,
        explanation: 'Users are more likely to engage with content that is specifically relevant to their needs and preferences.',
      ),
    ],
    'Unit 2': [
      McqModel(
        question: 'What does SMM stand for?',
        options: [
          'Search Media Marketing',
          'Social Media Marketing',
          'Sales Media Management',
          'System Market Model'
        ],
        correctAnswerIndex: 1,
        explanation: 'SMM stands for Social Media Marketing.',
      ),
      McqModel(
        question: 'The main goal of Social Media Marketing is to:',
        options: [
          'Reduce production cost',
          'Increase brand exposure',
          'Replace traditional marketing',
          'Eliminate competitors'
        ],
        correctAnswerIndex: 1,
        explanation:
            'The primary goal of SMM is to increase reach and brand exposure.',
      ),
      McqModel(
        question: 'SMO stands for:',
        options: [
          'Social Media Organization',
          'Social Market Optimization',
          'Social Media Optimization',
          'Search Media Optimization'
        ],
        correctAnswerIndex: 2,
        explanation: 'SMO stands for Social Media Optimization.',
      ),
      McqModel(
        question: 'Which of the following is an example of a social media platform?',
        options: ['MS Word', 'Photoshop', 'Facebook', 'Tally'],
        correctAnswerIndex: 2,
        explanation: 'Facebook is a major social media platform.',
      ),
      McqModel(
        question: 'Which platform is best for B2B marketing?',
        options: ['Instagram', 'LinkedIn', 'Snapchat', 'Pinterest'],
        correctAnswerIndex: 1,
        explanation:
            'LinkedIn is a professional networking site ideal for B2B connections.',
      ),
      McqModel(
        question: 'Hashtags are mainly used for:',
        options: [
          'Decoration',
          'Searching & grouping content',
          'Security',
          'Encryption'
        ],
        correctAnswerIndex: 1,
        explanation: 'Hashtags categorize content and make it searchable.',
      ),
      McqModel(
        question: 'Which platform is mainly visual-based?',
        options: ['LinkedIn', 'Twitter', 'Instagram', 'Reddit'],
        correctAnswerIndex: 2,
        explanation: 'Instagram is a photo and video-sharing platform.',
      ),
      McqModel(
        question: 'Which metric measures unique people who saw content?',
        options: ['Impressions', 'Reach', 'CTR', 'CPC'],
        correctAnswerIndex: 1,
        explanation:
            'Reach is the number of unique individuals who view a post.',
      ),
      McqModel(
        question: 'CPC stands for:',
        options: [
          'Cost Per Campaign',
          'Click Per Content',
          'Cost Per Click',
          'Customer Per Click'
        ],
        correctAnswerIndex: 2,
        explanation: 'CPC stands for Cost Per Click.',
      ),
      McqModel(
        question: 'Engagement rate is calculated based on:',
        options: [
          'Likes only',
          'Shares only',
          'Interaction relative to audience size',
          'Followers only'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Engagement rate measures interactions relative to the total audience.',
      ),
      McqModel(
        question: 'Social CRM refers to:',
        options: [
          'Customer feedback management through social platforms',
          'Traditional customer record keeping',
          'Offline complaint handling',
          'Email marketing'
        ],
        correctAnswerIndex: 0,
        explanation:
            'Social CRM integrates social media data into customer relationship management.',
      ),
      McqModel(
        question:
            'Which of the following is NOT a component of social media advertising?',
        options: [
          'Audience Targeting',
          'Bidding & Budgeting',
          'Packaging Design',
          'Ad Creative'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Packaging design is for physical product containers, not digital ads.',
      ),
      McqModel(
        question: 'Which analytics type predicts future trends?',
        options: ['Descriptive', 'Diagnostic', 'Predictive', 'Prescriptive'],
        correctAnswerIndex: 2,
        explanation:
            'Predictive analytics uses historical data to forecast future outcomes.',
      ),
      McqModel(
        question: 'A content calendar helps in:',
        options: [
          'Deleting posts',
          'Organizing and scheduling content',
          'Increasing server speed',
          'Avoiding ads'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Content calendars are used to plan and schedule posts over time.',
      ),
      McqModel(
        question: 'Which platform is best for video tutorials?',
        options: ['Pinterest', 'YouTube', 'Tumblr', 'Reddit'],
        correctAnswerIndex: 1,
        explanation: "YouTube is the world's largest video-sharing platform.",
      ),
      McqModel(
        question: 'Which metric indicates website traffic from social media?',
        options: [
          'Share of Voice',
          'Referral Traffic',
          'Response Rate',
          'Sentiment Analysis'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Referral traffic identifies visitors who come to your website from other sources like social media.',
      ),
      McqModel(
        question: 'Snapchat content disappears after:',
        options: ['12 hours', '24 hours', '48 hours', '7 days'],
        correctAnswerIndex: 1,
        explanation:
            'Snapchat Stories and Snaps typically disappear after 24 hours.',
      ),
      McqModel(
        question: 'The first step in content strategy is:',
        options: [
          'Promotion',
          'Competitor Analysis',
          'Setting Goals',
          'Measuring Results'
        ],
        correctAnswerIndex: 2,
        explanation: 'Defining goals is the essential first step in any strategy.',
      ),
      McqModel(
        question: 'Which platform is known for subreddits?',
        options: ['Reddit', 'Twitter', 'LinkedIn', 'Tumblr'],
        correctAnswerIndex: 0,
        explanation: 'Subreddits are themed communities within Reddit.',
      ),
      McqModel(
        question: 'Which of the following is a limitation of SMM?',
        options: [
          'High reach',
          'Low engagement',
          'Time-consuming',
          'Fast communication'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Social media management requires constant attention and consistency.',
      ),
      McqModel(
        question: 'Social media advertising differs from SMM because:',
        options: [
          'It relies only on organic growth',
          'It provides immediate paid visibility',
          'It avoids targeting',
          'It does not measure ROI'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Advertising specifically refers to paid placements for immediate reach.',
      ),
      McqModel(
        question: 'Which metric measures how quickly a brand replies to users?',
        options: ['Response Rate', 'Response Time', 'CTR', 'Conversion Rate'],
        correctAnswerIndex: 1,
        explanation:
            "Response time tracks the duration between a user message and the brand's reply.",
      ),
      McqModel(
        question: 'Sentiment Analysis measures:',
        options: [
          'Sales growth',
          'Emotional tone of audience conversations',
          'Website speed',
          'Ad budget'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Sentiment analysis identifies whether conversations are positive, negative, or neutral.',
      ),
      McqModel(
        question:
            'Which of the following helps identify why a post performed poorly?',
        options: [
          'Descriptive Analytics',
          'Diagnostic Analytics',
          'Predictive Analytics',
          'Prescriptive Analytics'
        ],
        correctAnswerIndex: 1,
        explanation: 'Diagnostic analytics digs into the "why" behind performance.',
      ),
      McqModel(
        question: 'Which is NOT a conversion metric?',
        options: ['Conversions', 'Conversion Rate', 'CPC', 'Reach'],
        correctAnswerIndex: 3,
        explanation:
            'Reach is an awareness/exposure metric, not a conversion metric.',
      ),
      McqModel(
        question: 'Share of Voice (SOV) compares:',
        options: [
          'Budget with sales',
          'Brand mentions with competitors',
          'Followers with reach',
          'Clicks with likes'
        ],
        correctAnswerIndex: 1,
        explanation:
            "SOV measures your brand's visibility compared to competitors in the market.",
      ),
      McqModel(
        question: 'The purpose of audience targeting is to:',
        options: [
          'Increase random traffic',
          'Reach specific potential customers',
          'Reduce creativity',
          'Remove competitors'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Targeting ensures ads are shown to people most likely to be interested in the product.',
      ),
      McqModel(
        question: 'A high CTR indicates:',
        options: ['Poor engagement', 'Strong user interest', 'Low reach', 'No conversion'],
        correctAnswerIndex: 1,
        explanation:
            'A high Click-Through Rate means more people are finding the content relevant enough to click.',
      ),
      McqModel(
        question: 'Which step comes after content audit?',
        options: [
          'Set Goals',
          'Choose Content Types',
          'Research Audience',
          'Measure Results'
        ],
        correctAnswerIndex: 1,
        explanation:
            'After auditing what you have, you decide which content types to focus on next.',
      ),
      McqModel(
        question: 'Prescriptive analytics mainly provides:',
        options: [
          'Past performance summary',
          'Problem diagnosis',
          'Future prediction',
          'Actionable recommendations'
        ],
        correctAnswerIndex: 3,
        explanation:
            'Prescriptive analytics suggests specific actions to take for better results.',
      ),
      McqModel(
        question:
            'A company wants to promote a product launch event for 24 hours. Best platform?',
        options: ['LinkedIn', 'Snapchat', 'Pinterest', 'Tumblr'],
        correctAnswerIndex: 1,
        explanation:
            "Snapchat's disappearing nature is great for short-term urgent promotions.",
      ),
      McqModel(
        question:
            'An eCommerce brand wants product image sharing with purchase links. Best platform?',
        options: ['Reddit', 'Pinterest', 'Twitter', 'LinkedIn'],
        correctAnswerIndex: 1,
        explanation:
            'Pinterest is a visual discovery engine highly effective for eCommerce.',
      ),
      McqModel(
        question: 'A B2B software company wants lead generation. Best platform?',
        options: ['Instagram', 'Snapchat', 'LinkedIn', 'Tumblr'],
        correctAnswerIndex: 2,
        explanation:
            'LinkedIn is the premier platform for professional and B2B lead generation.',
      ),
      McqModel(
        question:
            'A company wants to measure ROI from social campaigns. Which tool is required?',
        options: ['Social Media Analytics', 'SEO Tool', 'Graphic Tool', 'Email Tool'],
        correctAnswerIndex: 0,
        explanation:
            'Social media analytics tools provide data on ROI, conversions, and campaign performance.',
      ),
      McqModel(
        question:
            'If engagement is high but conversions are low, company should improve:',
        options: [
          'Audience targeting',
          'Office environment',
          'Employee salary',
          'Logo design'
        ],
        correctAnswerIndex: 0,
        explanation:
            'High engagement with low conversions often means the content is reaching the wrong audience.',
      ),
    ],
    'Unit 3': [
      McqModel(
        question: 'Email marketing is primarily used to:',
        options: [
          'Design websites',
          'Promote products/services via email',
          'Print brochures',
          'Conduct offline surveys'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Email marketing leverages email to connect with prospects and customers to promote brands.',
      ),
      McqModel(
        question: 'An email list consists of:',
        options: [
          'Random internet users',
          'Purchased email databases',
          'People who agreed to receive emails',
          'Competitors'
        ],
        correctAnswerIndex: 2,
        explanation:
            'A healthy email list is permission-based, containing users who opted in to receive communications.',
      ),
      McqModel(
        question: 'The first step in email marketing is:',
        options: [
          'Sending newsletters',
          'Buying email lists',
          'Building an email list',
          'Running ads'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Building a quality, permission-based email list is the foundation of successful email marketing.',
      ),
      McqModel(
        question: 'A drip campaign is:',
        options: [
          'Manual email sending',
          'Automated email series based on actions',
          'SMS campaign',
          'Social media promotion'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Drip campaigns are automated sequences delivered over time, often triggered by user behavior.',
      ),
      McqModel(
        question: 'Email segmentation helps to:',
        options: [
          'Increase spam',
          'Send irrelevant emails',
          'Send personalized emails to specific groups',
          'Delete subscribers'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Segmentation allows marketers to target specific subsets of their audience with more relevant content.',
      ),
      McqModel(
        question: 'Which of the following is NOT a type of email campaign?',
        options: [
          'Welcome email',
          'Abandoned cart email',
          'Billboard email',
          'Reactivation email'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Billboards are traditional outdoor media, not a type of email campaign.',
      ),
      McqModel(
        question: 'The subject line should be:',
        options: [
          'Long and complex',
          'Personal and action-oriented',
          'Empty',
          'Spam-like'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Subject lines should be catchy, personal, and relevant to encourage the recipient to open the email.',
      ),
      McqModel(
        question: 'The unsubscribe link is included in:',
        options: ['Header', 'Body', 'Footer', 'Subject line'],
        correctAnswerIndex: 2,
        explanation:
            'For legal compliance (like CAN-SPAM), an unsubscribe link must be clearly visible, usually in the footer.',
      ),
      McqModel(
        question: 'Bounce rate measures:',
        options: [
          'Email clicks',
          'Emails failed to deliver',
          'Website traffic',
          'Email replies'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Bounce rate tracks the percentage of emails that could not be delivered to the recipient\'s inbox.',
      ),
      McqModel(
        question: 'CTR stands for:',
        options: [
          'Click Through Rate',
          'Customer Total Revenue',
          'Content Tracking Ratio',
          'Campaign Test Report'
        ],
        correctAnswerIndex: 0,
        explanation:
            'CTR (Click Through Rate) measures the percentage of recipients who clicked on one or more links in the email.',
      ),
      McqModel(
        question: 'Formula of Open Rate is:',
        options: [
          '(Clicks / Delivered) ×100',
          '(Opened / Delivered) ×100',
          '(Bounced / Sent) ×100',
          '(Delivered / Sent) ×100'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Open Rate is calculated by dividing the number of unique opens by the number of emails successfully delivered.',
      ),
      McqModel(
        question: 'Email automation helps in:',
        options: [
          'Increasing manual work',
          'Saving time',
          'Reducing personalization',
          'Avoiding segmentation'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Automation allows for timely, relevant messaging without constant manual effort.',
      ),
      McqModel(
        question: 'Geographic segmentation is based on:',
        options: ['Age', 'Location', 'Income', 'Purchase frequency'],
        correctAnswerIndex: 1,
        explanation:
            'Geographic segmentation divides the audience based on their physical location (city, country, etc.).',
      ),
      McqModel(
        question: 'Conversion rate measures:',
        options: [
          'Spam complaints',
          'Desired actions completed',
          'Email opens',
          'Delivery errors'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Conversion rate tracks how many users took the specific action requested in the email (e.g., made a purchase).',
      ),
      McqModel(
        question: 'ROI formula is:',
        options: [
          'Revenue × Cost',
          '(Revenue – Cost) / Cost ×100',
          'Cost / Revenue',
          'Delivered / Sent'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Return on Investment (ROI) measures the profitability of a campaign relative to its cost.',
      ),
      McqModel(
        question: 'Content marketing focuses on:',
        options: [
          'Direct selling only',
          'Creating valuable content to attract audience',
          'Cold calling',
          'Door-to-door marketing'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Content marketing aims to build relationships by providing consistently useful information to a defined audience.',
      ),
      McqModel(
        question: 'Which is a type of content marketing?',
        options: ['Blog posts', 'Videos', 'Podcasts', 'All of the above'],
        correctAnswerIndex: 3,
        explanation:
            'Content marketing encompasses various formats including text, video, and audio.',
      ),
      McqModel(
        question: 'Infographics are used to:',
        options: [
          'Display complex data visually',
          'Replace websites',
          'Send emails',
          'Reduce engagement'
        ],
        correctAnswerIndex: 0,
        explanation:
            'Infographics help users quickly understand complicated information through visual representation.',
      ),
      McqModel(
        question: 'A webinar is:',
        options: [
          'Printed newsletter',
          'Live online presentation',
          'SMS campaign',
          'Radio ad'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Webinars (web-based seminars) are used for education, demonstrations, and lead generation.',
      ),
      McqModel(
        question: 'One major benefit of content marketing is:',
        options: [
          'Immediate results',
          'Builds trust and loyalty',
          'High ad cost',
          'Spam increase'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Consistently valuable content positions a brand as an authority and builds long-term customer relationships.',
      ),
      McqModel(
        question: 'A buyer persona helps in:',
        options: [
          'Random posting',
          'Understanding audience needs',
          'Increasing bounce rate',
          'Reducing traffic'
        ],
        correctAnswerIndex: 1,
        explanation:
            'A buyer persona is a research-based representation of your ideal customer used to tailor content.',
      ),
      McqModel(
        question: 'Owned media includes:',
        options: ['Paid ads', 'Blog and website', 'Influencer mentions', 'News coverage'],
        correctAnswerIndex: 1,
        explanation:
            'Owned media consists of any digital property that the brand controls directly.',
      ),
      McqModel(
        question: 'Earned media refers to:',
        options: [
          'Paid advertisements',
          'Brand-controlled content',
          'Free publicity from others',
          'Email campaigns'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Earned media is "word-of-mouth" publicity gained through editorial influence or customer sharing.',
      ),
      McqModel(
        question: 'Paid media amplification includes:',
        options: ['PPC ads', 'Guest blogs', 'Organic SEO', 'Comments'],
        correctAnswerIndex: 0,
        explanation:
            'Paid media involves paying for placements to reach a broader audience beyond your organic circle.',
      ),
      McqModel(
        question: 'KPI stands for:',
        options: [
          'Key Performance Indicator',
          'Knowledge Performance Index',
          'Key Promotion Idea',
          'Keyword Paid Indicator'
        ],
        correctAnswerIndex: 0,
        explanation:
            'KPIs are measurable values that demonstrate how effectively a company is achieving key business objectives.',
      ),
      McqModel(
        question: 'Bounce rate in content marketing indicates:',
        options: [
          'Page loading speed',
          'Percentage leaving without interaction',
          'Sales increase',
          'Keyword ranking'
        ],
        correctAnswerIndex: 1,
        explanation:
            'A bounce occurs when a visitor leaves a website after viewing only one page.',
      ),
      McqModel(
        question: 'SEO helps in:',
        options: [
          'Improving search visibility',
          'Increasing spam',
          'Reducing content',
          'Avoiding traffic'
        ],
        correctAnswerIndex: 0,
        explanation:
            'SEO (Search Engine Optimization) optimizes content to rank higher in organic search engine results.',
      ),
      McqModel(
        question: 'Content calendar helps in:',
        options: [
          'Deleting posts',
          'Planning and scheduling content',
          'Increasing bounce',
          'Avoiding promotion'
        ],
        correctAnswerIndex: 1,
        explanation:
            'A content calendar ensures consistency and alignment with marketing goals over time.',
      ),
      McqModel(
        question: 'Referral traffic comes from:',
        options: [
          'Search engines',
          'External websites',
          'Paid ads only',
          'Email unsubscribes'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Referral traffic identifies visitors who came to your site via a link on another website.',
      ),
      McqModel(
        question: 'Customer Acquisition Cost (CAC) measures:',
        options: [
          'Profit per email',
          'Cost to acquire a customer',
          'Website traffic',
          'Spam complaints'
        ],
        correctAnswerIndex: 1,
        explanation:
            'CAC is calculated by dividing total marketing/sales costs by the number of new customers acquired.',
      ),
      McqModel(
        question: 'Which metric indicates inbox placement?',
        options: ['Delivery rate', 'Deliverability rate', 'Open rate', 'CTR'],
        correctAnswerIndex: 1,
        explanation:
            'Deliverability rate measures the percentage of emails that reached the recipient\'s inbox (not the spam folder).',
      ),
      McqModel(
        question: 'Click-to-Open Rate (CTOR) measures:',
        options: [
          'Clicks from sent emails',
          'Clicks from opened emails',
          'Opens from delivered emails',
          'Spam rate'
        ],
        correctAnswerIndex: 1,
        explanation:
            'CTOR measures the effectiveness of the content within the email among those who actually opened it.',
      ),
      McqModel(
        question: 'A/B testing is used to:',
        options: [
          'Increase spam',
          'Compare two versions of email',
          'Delete subscribers',
          'Avoid automation'
        ],
        correctAnswerIndex: 1,
        explanation:
            'A/B testing (split testing) compares two versions of an email to see which performs better.',
      ),
      McqModel(
        question: 'Content syndication means:',
        options: [
          'Deleting old posts',
          'Republishing content on other sites',
          'Email automation',
          'Offline promotion'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Syndication pushes your content to third-party platforms to reach a wider, established audience.',
      ),
      McqModel(
        question: 'Organic traffic comes from:',
        options: ['Paid ads', 'Social shares', 'Search engines', 'Email automation'],
        correctAnswerIndex: 2,
        explanation:
            'Organic traffic refers to visitors who find your website via unpaid search engine results.',
      ),
      McqModel(
        question: 'Which tool is used for website analytics?',
        options: ['Google Analytics', 'Mailchimp', 'Canva', 'Photoshop'],
        correctAnswerIndex: 0,
        explanation:
            'Google Analytics provides comprehensive data on website traffic and user behavior.',
      ),
      McqModel(
        question: 'HubSpot is mainly used for:',
        options: [
          'Video editing',
          'Content management & marketing',
          'Graphic designing',
          'Offline surveys'
        ],
        correctAnswerIndex: 1,
        explanation:
            'HubSpot is an inbound marketing and sales platform used for CRM and content hosting.',
      ),
      McqModel(
        question: 'Scroll depth measures:',
        options: ['Sales', 'How far users scroll a page', 'Spam complaints', 'Email replies'],
        correctAnswerIndex: 1,
        explanation:
            'Scroll depth quantifies how much of a page content a user actually consumes.',
      ),
      McqModel(
        question: 'Engagement metrics include:',
        options: ['Time on page', 'Comments', 'Shares', 'All of the above'],
        correctAnswerIndex: 3,
        explanation:
            'Engagement metrics track how actively users interact with your content.',
      ),
      McqModel(
        question: 'Content amplification aims to:',
        options: ['Reduce visibility', 'Expand content reach', 'Stop promotion', 'Increase bounce rate'],
        correctAnswerIndex: 1,
        explanation:
            'Amplification uses various distribution channels to ensure content reaches the maximum possible audience.',
      ),
    ],
    'Unit 4': [
      McqModel(
        question: 'Mobile marketing promotes products through which devices?',
        options: ['Television', 'Newspapers', 'Mobile devices', 'Radio'],
        correctAnswerIndex: 2,
        explanation:
            'Mobile marketing specifically targets users on handheld devices like smartphones and tablets.',
      ),
      McqModel(
        question: 'Which of the following is NOT a mobile marketing channel?',
        options: ['SMS', 'MMS', 'Billboard', 'Mobile apps'],
        correctAnswerIndex: 2,
        explanation:
            'Billboards are a form of traditional outdoor advertising, whereas SMS, MMS, and apps are mobile-specific channels.',
      ),
      McqModel(
        question: 'Push notifications are sent through:',
        options: ['Television', 'Apps', 'Newspapers', 'Magazines'],
        correctAnswerIndex: 1,
        explanation:
            'Push notifications are clickable pop-up messages sent directly to a user\'s device through an installed application.',
      ),
      McqModel(
        question: 'QR code marketing directs users to:',
        options: [
          'TV programs',
          'Websites or offers',
          'Radio stations',
          'Newspapers'
        ],
        correctAnswerIndex: 1,
        explanation:
            'QR codes are scanned by mobile devices to quickly navigate users to specific URLs, landing pages, or promotional offers.',
      ),
      McqModel(
        question: 'Mobile search ads often include:',
        options: [
          'Click-to-call feature',
          'TV integration',
          'Newspaper coupons',
          'None'
        ],
        correctAnswerIndex: 0,
        explanation:
            'Mobile search ads leverage device capabilities by providing buttons that allow users to call the business directly from the search results.',
      ),
      McqModel(
        question: 'Ads displayed inside apps are called:',
        options: [
          'Mobile app marketing',
          'Print marketing',
          'Email marketing',
          'Banner printing'
        ],
        correctAnswerIndex: 0,
        explanation:
            'Mobile app marketing involves delivering advertisements within mobile applications to engage active users.',
      ),
      McqModel(
        question: 'Facebook boosted posts are an example of:',
        options: [
          'Mobile search ads',
          'Social media promotion',
          'SMS marketing',
          'QR marketing'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Boosted posts are a form of paid social media promotion used to reach a wider audience on platforms like Facebook.',
      ),
      McqModel(
        question: 'Location-based marketing uses:',
        options: ['GPS data', 'Television ads', 'Magazines', 'Posters'],
        correctAnswerIndex: 0,
        explanation:
            'Location-based marketing relies on GPS, Wi-Fi, or cellular data to deliver relevant messages to users based on their current physical position.',
      ),
      McqModel(
        question: 'SMS marketing is mainly used for:',
        options: [
          'Sending promotional messages',
          'Television ads',
          'Radio shows',
          'Hoardings'
        ],
        correctAnswerIndex: 0,
        explanation:
            'SMS (Short Message Service) marketing is a direct method of sending promotional or informational messages to customers\' mobile phones.',
      ),
      McqModel(
        question: 'QR codes are scanned using:',
        options: ['Printer', 'Scanner machine', 'Mobile camera', 'Radio'],
        correctAnswerIndex: 2,
        explanation:
            'The camera on a smartphone combined with a scanning app or built-in feature is used to interpret QR code data.',
      ),
      McqModel(
        question: 'Mobile marketing is more cost-effective than:',
        options: ['Email', 'SMS', 'TV advertising', 'Apps'],
        correctAnswerIndex: 2,
        explanation:
            'Mobile marketing generally requires less investment than traditional TV commercials while reaching a more targeted audience.',
      ),
      McqModel(
        question: 'Geo-fencing helps in:',
        options: ['Email filtering', 'Location-based targeting', 'Printing', 'Web hosting'],
        correctAnswerIndex: 1,
        explanation:
            'Geo-fencing creates a virtual boundary around a location, triggering ads when a user enters or exits that area.',
      ),
      McqModel(
        question: 'Push notifications ensure:',
        options: [
          'Delayed delivery',
          'Instant delivery',
          'No delivery',
          'Printed messages'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Push notifications are delivered in real-time to the user\'s screen, ensuring immediate visibility.',
      ),
      McqModel(
        question: 'Mobile personalization improves:',
        options: ['User experience', 'Printing cost', 'Radio ads', 'None'],
        correctAnswerIndex: 0,
        explanation:
            'Tailoring content to individual user preferences and behavior creates a more relevant and satisfying user experience.',
      ),
      McqModel(
        question: 'Multi-channel marketing includes:',
        options: [
          'Only SMS',
          'Only email',
          'SMS, email, apps, social media',
          'Only apps'
        ],
        correctAnswerIndex: 2,
        explanation:
            'Multi-channel marketing integrates various communication streams like SMS, email, and social media to reach the customer.',
      ),
      McqModel(
        question: 'One drawback of mobile marketing is:',
        options: ['Low cost', 'High engagement', 'Lack of attention', 'Easy sharing'],
        correctAnswerIndex: 2,
        explanation:
            'Because mobile users are often on the go, their attention spans can be short, making it harder to capture their focus.',
      ),
      McqModel(
        question: 'Ad blockers prevent:',
        options: ['User login', 'Ad display', 'SMS sending', 'Push notification'],
        correctAnswerIndex: 1,
        explanation:
            'Ad blockers are software designed to hide or prevent digital advertisements from appearing on websites or in apps.',
      ),
      McqModel(
        question: 'Poor mobile optimization causes:',
        options: [
          'Better UX',
          'Landing page issues',
          'Faster loading',
          'Higher retention'
        ],
        correctAnswerIndex: 1,
        explanation:
            'If a site isn\'t optimized for mobile, it may lead to display errors and navigation issues on landing pages.',
      ),
      McqModel(
        question: 'Too many pop-ups can:',
        options: ['Improve trust', 'Increase loyalty', 'Irritate users', 'Reduce cost'],
        correctAnswerIndex: 2,
        explanation:
            'Frequent or intrusive pop-up ads can disrupt the user\'s experience and lead to frustration or app abandonment.',
      ),
      McqModel(
        question: 'Mobile marketing depends heavily on:',
        options: ['Newspaper access', 'Smartphones & Internet', 'TV', 'Radio'],
        correctAnswerIndex: 1,
        explanation:
            'Modern mobile marketing requires both compatible mobile hardware (smartphones) and a data connection (internet).',
      ),
      McqModel(
        question: 'Responsive design improves:',
        options: ['Bounce rate', 'User experience', 'Printing', 'Cost of paper'],
        correctAnswerIndex: 1,
        explanation:
            'Responsive design ensures a website looks and functions well on all screen sizes, significantly improving user experience.',
      ),
      McqModel(
        question: 'SMS campaigns are effective because of:',
        options: ['High open rate', 'Low internet', 'No engagement', 'Delay'],
        correctAnswerIndex: 0,
        explanation:
            'SMS messages have a very high open rate as most users read their text messages almost immediately.',
      ),
      McqModel(
        question: 'Voice search optimization helps in:',
        options: [
          'Printing ads',
          'Voice assistant discovery',
          'TV promotion',
          'Radio ads'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Optimizing for voice ensures that users can find your business through voice-activated assistants like Siri or Google Assistant.',
      ),
      McqModel(
        question: 'In-app messaging appears:',
        options: ['Outside the app', 'Inside the app', 'On TV', 'In email'],
        correctAnswerIndex: 1,
        explanation:
            'In-app messages are delivered and viewed while the user is actively using that specific mobile application.',
      ),
      McqModel(
        question: 'Personalized campaigns increase:',
        options: ['Irrelevance', 'Sales', 'Spam', 'Errors'],
        correctAnswerIndex: 1,
        explanation:
            'By delivering relevant content to the right user, personalized campaigns are more likely to drive conversions and sales.',
      ),
      McqModel(
        question: 'First stage of app marketing is:',
        options: ['Retention', 'Acquisition', 'Loyalty', 'Exit'],
        correctAnswerIndex: 1,
        explanation:
            'Acquisition is the critical first stage focused on getting users to discover and download the app.',
      ),
      McqModel(
        question: 'Encouraging first action is called:',
        options: ['Retention', 'Activation', 'Exit', 'Crash'],
        correctAnswerIndex: 1,
        explanation:
            'Activation is the process of guiding the user to perform their first meaningful action within the app, like signing up.',
      ),
      McqModel(
        question: 'Long-term satisfaction stage is:',
        options: ['Loyalty', 'Activation', 'Acquisition', 'Bounce'],
        correctAnswerIndex: 0,
        explanation:
            'Loyalty is the final stage where users are consistently satisfied and become regular, repeat users of the app.',
      ),
      McqModel(
        question: 'Onboarding flow helps users to:',
        options: ['Uninstall', 'Learn features', 'Delete app', 'Block ads'],
        correctAnswerIndex: 1,
        explanation:
            'The onboarding process is designed to educate new users about the app\'s benefits and how to use its key features.',
      ),
      McqModel(
        question: 'Discounts and coupons improve:',
        options: ['Deletion', 'Retention', 'Errors', 'Spam'],
        correctAnswerIndex: 1,
        explanation:
            'Offering incentives like discounts encourages users to keep using the app regularly, thereby improving retention.',
      ),
      McqModel(
        question: 'Geo-targeting uses:',
        options: ['IP address', 'Radio', 'TV', 'Newspaper'],
        correctAnswerIndex: 0,
        explanation:
            'Geo-targeting often uses IP addresses to determine a user\'s general location and deliver region-specific content.',
      ),
      McqModel(
        question: 'Geo-fencing creates:',
        options: ['Real fence', 'Virtual boundary', 'Print ad', 'Billboard'],
        correctAnswerIndex: 1,
        explanation:
            'Geo-fencing uses technology to establish a virtual perimeter around a real-world geographic area.',
      ),
      McqModel(
        question: 'Beaconing uses:',
        options: ['Bluetooth devices', 'TV ads', 'Radio waves only', 'Posters'],
        correctAnswerIndex: 0,
        explanation:
            'Beacons utilize Bluetooth Low Energy (BLE) technology to send signals to nearby smartphones to trigger location-based actions.',
      ),
      McqModel(
        question: 'Geo-conquesting targets:',
        options: [
          'Own customers',
          'Competitor’s nearby customers',
          'TV viewers',
          'Newspaper readers'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Geo-conquesting is a strategy to attract customers who are physically near a competitor\'s business location.',
      ),
      McqModel(
        question: 'Hyperlocal marketing focuses on:',
        options: ['Country level', 'Global level', 'Small area like street', 'Continent'],
        correctAnswerIndex: 2,
        explanation:
            'Hyperlocal marketing targets a very specific, small geographical area, such as a single neighborhood or street corner.',
      ),
      McqModel(
        question: 'Mobile app analytics tracks:',
        options: ['User interaction', 'TV ads', 'Printing', 'None'],
        correctAnswerIndex: 0,
        explanation:
            'App analytics tools monitor how users browse, click, and behave within a mobile application.',
      ),
      McqModel(
        question: 'Bounce rate is part of:',
        options: ['Mobile web analytics', 'Radio', 'TV', 'Posters'],
        correctAnswerIndex: 0,
        explanation:
            'Bounce rate is a metric in web analytics representing the percentage of visitors who leave a site after viewing only one page.',
      ),
      McqModel(
        question: 'CPC stands for:',
        options: ['Cost Per Click', 'Click Per Cost', 'Customer Paid Cost', 'None'],
        correctAnswerIndex: 0,
        explanation:
            'CPC (Cost Per Click) is a digital advertising model where an advertiser pays for each click their ad receives.',
      ),
      McqModel(
        question: 'CRM analytics focuses on:',
        options: ['Customer engagement', 'Printing', 'TV', 'Radio'],
        correctAnswerIndex: 0,
        explanation:
            'CRM analytics evaluates customer data to improve relationships, engagement, and long-term retention.',
      ),
      McqModel(
        question: 'First phase of measurement is:',
        options: ['Analyze', 'Establish objectives', 'Exit', 'Delete'],
        correctAnswerIndex: 1,
        explanation:
            'Before tracking anything, you must first establish clear objectives so you know what success looks like.',
      ),
      McqModel(
        question: 'A/B testing compares:',
        options: ['Two versions', 'Three versions', 'TV & Radio', 'None'],
        correctAnswerIndex: 0,
        explanation:
            'A/B testing (or split testing) involves comparing two versions (A and B) of a variable to see which performs better.',
      ),
      McqModel(
        question: 'Segmentation divides users by:',
        options: ['Behavior & age', 'TV channel', 'Newspaper', 'Radio'],
        correctAnswerIndex: 0,
        explanation:
            'Segmentation is the process of splitting a broad target audience into subsets based on demographics, behavior, or interests.',
      ),
      McqModel(
        question: 'Predictive analytics uses:',
        options: ['Past data', 'Guessing', 'Printing', 'TV'],
        correctAnswerIndex: 0,
        explanation:
            'Predictive analytics uses historical data and statistical algorithms to identify likely future outcomes and trends.',
      ),
      McqModel(
        question: 'Personalization increases:',
        options: ['Irrelevance', 'Engagement', 'Spam', 'Errors'],
        correctAnswerIndex: 1,
        explanation:
            'Users are more likely to engage with content that is specifically relevant to their needs and preferences.',
      ),
    ],
    'Unit 5': [
      McqModel(
        question: 'Digital marketing analytics is primarily used to:',
        options: [
          'Design websites',
          'Collect and analyze marketing data',
          'Create advertisements',
          'Manage social media pages'
        ],
        correctAnswerIndex: 1,
        explanation:
            'The primary purpose of analytics is to gather and interpret data to inform marketing strategies.',
      ),
      McqModel(
        question: 'One core goal of analytics is to:',
        options: [
          'Increase server speed',
          'Measure campaign effectiveness',
          'Replace SEO',
          'Remove paid ads'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Analytics helps marketers understand if their efforts are meeting business goals.',
      ),
      McqModel(
        question: 'Evidence-based decision making replaces:',
        options: ['Automation', 'Guesswork', 'Branding', 'Reporting'],
        correctAnswerIndex: 1,
        explanation:
            'Using data allows markers to make objective choices rather than relying on intuition or hunches.',
      ),
      McqModel(
        question: 'Attribution in analytics helps to:',
        options: [
          'Reduce website size',
          'Identify valuable channels',
          'Increase bounce rate',
          'Improve loading speed'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Attribution models credit different touchpoints in the customer journey to identify which channels drive results.',
      ),
      McqModel(
        question: 'Cross-channel visibility helps marketers to:',
        options: [
          'Track offline sales only',
          'See the whole customer funnel',
          'Reduce ad budget',
          'Block competitors'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Understanding how different platforms work together provides a complete view of how customers interact with a brand.',
      ),
      McqModel(
        question: 'In GA4, the structure hierarchy is:',
        options: [
          'Property → Account → Stream',
          'Account → Property → Data Stream',
          'Stream → Property → Account',
          'Campaign → Account → Property'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Google Analytics 4 follows an Account > Property > Data Stream structure.',
      ),
      McqModel(
        question: 'The GA4 tracking ID starts with:',
        options: ['UA-', 'G-', 'GA-', 'GTM-'],
        correctAnswerIndex: 1,
        explanation:
            'Unlike Universal Analytics (UA-), GA4 measurement IDs start with "G-".',
      ),
      McqModel(
        question: 'Recommended tool for flexible tag management:',
        options: ['WordPress', 'Google Tag Manager', 'Canva', 'SEMrush'],
        correctAnswerIndex: 1,
        explanation:
            'Google Tag Manager (GTM) allows you to update measurement codes and related scripts without modifying site code directly.',
      ),
      McqModel(
        question: 'Enhanced Measurement in GA4 automatically tracks:',
        options: [
          'Server errors',
          'Scrolls and outbound clicks',
          'Offline sales',
          'CRM leads'
        ],
        correctAnswerIndex: 1,
        explanation:
            'GA4 can automatically capture common interactions like scrolling and clicking external links without additional coding.',
      ),
      McqModel(
        question: 'Events such as form submissions in GA4 are marked as:',
        options: ['Goals', 'Conversions', 'Filters', 'Segments'],
        correctAnswerIndex: 1,
        explanation:
            'In GA4, you designate important events that represent business success as "conversions".',
      ),
      McqModel(
        question: 'DebugView in GA4 is used for:',
        options: ['Designing ads', 'Testing event tracking', 'Email marketing', 'SEO analysis'],
        correctAnswerIndex: 1,
        explanation:
            'DebugView allows you to monitor event data from your device in real-time to ensure tracking is set up correctly.',
      ),
      McqModel(
        question: 'UTM parameters help in tracking:',
        options: ['Website speed', 'Campaign sources', 'Database errors', 'IP addresses'],
        correctAnswerIndex: 1,
        explanation:
            'UTM tags added to URLs help identify exactly where your website traffic is coming from (Source, Medium, Campaign).',
      ),
      McqModel(
        question: 'KPI stands for:',
        options: [
          'Key Performance Indicator',
          'Knowledge Process Index',
          'Key Promotion Idea',
          'Known Performance Issue'
        ],
        correctAnswerIndex: 0,
        explanation:
            'KPIs are essential metrics used to evaluate the success of an organization or specific activity.',
      ),
      McqModel(
        question: 'Conversion Rate formula is:',
        options: [
          'Revenue ÷ Transactions',
          'Conversions ÷ Sessions × 100',
          'Ad Spend ÷ Revenue',
          'Users ÷ Pageviews'
        ],
        correctAnswerIndex: 1,
        explanation:
            'The conversion rate is the percentage of sessions that resulted in a successful conversion.',
      ),
      McqModel(
        question: 'Average Order Value (AOV) =',
        options: [
          'Revenue ÷ Transactions',
          'Sessions ÷ Users',
          'Ad Spend ÷ Clicks',
          'Clicks ÷ Impressions'
        ],
        correctAnswerIndex: 0,
        explanation:
            'AOV tracks the average amount spent each time a customer places an order.',
      ),
      McqModel(
        question: 'ROAS stands for:',
        options: [
          'Return on Ad Spend',
          'Rate of Audience Share',
          'Reach of Ad Service',
          'Revenue on Average Sale'
        ],
        correctAnswerIndex: 0,
        explanation:
            'ROAS measures the amount of revenue a business earns for each dollar it spends on advertising.',
      ),
      McqModel(
        question: 'CAC formula is:',
        options: [
          'Revenue ÷ Spend',
          'Marketing Spend ÷ New Customers',
          'Clicks ÷ Conversions',
          'Sales ÷ Leads'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Customer Acquisition Cost (CAC) is the total cost required to convince a potential customer to buy a product.',
      ),
      McqModel(
        question: 'Bounce Rate indicates:',
        options: ['Multiple page visits', 'Single-page sessions', 'High revenue', 'High CTR'],
        correctAnswerIndex: 1,
        explanation:
            'A "bounce" occurs when a user leaves the site after viewing only one page without any interaction.',
      ),
      McqModel(
        question: 'Churn Rate measures:',
        options: ['Website traffic', 'Lost customers', 'Revenue growth', 'Click rate'],
        correctAnswerIndex: 1,
        explanation:
            'Churn rate is the percentage of customers who stop using a company\'s product or service during a certain timeframe.',
      ),
      McqModel(
        question: 'Leading indicators include:',
        options: ['Revenue', 'Sales', 'Traffic & Signups', 'Profit margin'],
        correctAnswerIndex: 2,
        explanation:
            'Leading indicators (like traffic) are "early warning" signs that predict future success (like revenue).',
      ),
      McqModel(
        question: 'GA4 follows which tracking model?',
        options: ['Page-based', 'Event-based', 'Cookie-only', 'Server-only'],
        correctAnswerIndex: 1,
        explanation:
            'In GA4, every interaction (page view, click, session start) is treated as an "event".',
      ),
      McqModel(
        question: 'A URL-based goal tracks:',
        options: ['Scroll depth', 'Specific page visits', 'Server logs', 'Bounce rate'],
        correctAnswerIndex: 1,
        explanation:
            'URL-based tracking triggers a conversion when a user reaches a specific "Thank You" or confirmation page.',
      ),
      McqModel(
        question: 'A tracking pixel is usually:',
        options: ['5×5 image', '1×1 transparent image', 'Video file', 'PDF document'],
        correctAnswerIndex: 1,
        explanation:
            'Pixels are tiny images that load to notify a tracking server that an action was taken.',
      ),
      McqModel(
        question: 'UTM stands for:',
        options: [
          'Unified Tracking Model',
          'Urchin Tracking Module',
          'User Tracking Method',
          'URL Tracking Mode'
        ],
        correctAnswerIndex: 1,
        explanation:
            'UTM tags names come from Urchin, the predecessor to Google Analytics.',
      ),
      McqModel(
        question: 'Server-side tracking improves:',
        options: ['Website theme', 'Data accuracy & security', 'Bounce rate', 'CPC'],
        correctAnswerIndex: 1,
        explanation:
            'By moving tracking from the browser to the server, data is less affected by ad blockers and browser privacy settings.',
      ),
      McqModel(
        question: 'Offline conversion import connects:',
        options: [
          'Website traffic to hosting',
          'Real-world sales to ad platforms',
          'SEO to PPC',
          'CRM to WordPress'
        ],
        correctAnswerIndex: 1,
        explanation:
            'This allows businesses to attribute physical store sales back to the digital ads that influenced them.',
      ),
      McqModel(
        question: 'CRO aims to:',
        options: [
          'Increase website color schemes',
          'Improve conversion percentage',
          'Reduce impressions',
          'Increase bounce rate'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Conversion Rate Optimization focuses on turning a higher percentage of existing visitors into customers.',
      ),
      McqModel(
        question: 'ICE scoring stands for:',
        options: [
          'Impact, Confidence, Ease',
          'Impression, Click, Engagement',
          'Interaction, Conversion, Execution',
          'Insight, Campaign, Execution'
        ],
        correctAnswerIndex: 0,
        explanation:
            'ICE is a framework used to prioritize marketing experiments based on expected results and effort.',
      ),
      McqModel(
        question: 'A/B testing compares:',
        options: ['Two versions of a page', 'Two servers', 'Two domains', 'Two hosting plans'],
        correctAnswerIndex: 0,
        explanation:
            'Split testing allows you to show two versions of a webpage to different users to see which one performs better.',
      ),
      McqModel(
        question: 'Heatmaps are used to:',
        options: [
          'Measure server load',
          'Analyze user behavior visually',
          'Track email opens',
          'Improve hosting speed'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Heatmaps show where people click, move, and scroll, using color to represent density of activity.',
      ),
      McqModel(
        question: 'Executive reports focus on:',
        options: ['Code errors', 'High-level KPIs', 'Tracking codes', 'Server logs'],
        correctAnswerIndex: 1,
        explanation:
            'Executives need a summary of performance against business goals, not every granular detail.',
      ),
      McqModel(
        question: 'Best chart for time-series data:',
        options: ['Pie chart', 'Line chart', 'Histogram', 'Funnel'],
        correctAnswerIndex: 1,
        explanation:
            'Line charts are ideal for visualizing how metrics change and trend over a period of time.',
      ),
      McqModel(
        question: 'Funnel charts show:',
        options: ['Traffic sources', 'Conversion stages', 'Bounce rate', 'Revenue'],
        correctAnswerIndex: 1,
        explanation:
            'Funnel charts help identify where users drop out during a multi-step conversion process.',
      ),
      McqModel(
        question: 'Scatter plots are used to show:',
        options: [
          'Relationship between variables',
          'Funnel stages',
          'Single metric',
          'Revenue trend'
        ],
        correctAnswerIndex: 0,
        explanation:
            'Scatter plots help identify if there is a correlation between two different metrics.',
      ),
      McqModel(
        question: 'Looker Studio is mainly used for:',
        options: ['SEO ranking', 'Data visualization', 'Email marketing', 'CRM'],
        correctAnswerIndex: 1,
        explanation:
            'Looker Studio (Google) allows you to create interactive dashboards and beautiful reports from various data sources.',
      ),
      McqModel(
        question: 'Tableau is known for:',
        options: ['Basic analytics only', 'Advanced visualization', 'Hosting', 'Ad creation'],
        correctAnswerIndex: 1,
        explanation:
            'Tableau is a powerful business intelligence tool capable of complex data analysis and visualization.',
      ),
      McqModel(
        question: 'Power BI integrates deeply with:',
        options: ['WordPress', 'Excel', 'Canva', 'Shopify'],
        correctAnswerIndex: 1,
        explanation:
            'As a Microsoft product, Power BI works seamlessly with other Microsoft 365 services like Excel.',
      ),
      McqModel(
        question: 'A good report must include:',
        options: ['Only charts', 'Only numbers', 'Insights & recommendations', 'Only raw data'],
        correctAnswerIndex: 2,
        explanation:
            'Data without meaning is useless; reports should explain what the numbers mean and what to do next.',
      ),
      McqModel(
        question: 'Segmentation helps to:',
        options: ['Increase load speed', 'Analyze deeper insights', 'Remove ads', 'Reduce impressions'],
        correctAnswerIndex: 1,
        explanation:
            'Viewing data by segments (like "Mobile Users" or "New Customers") reveals patterns that overall averages hide.',
      ),
      McqModel(
        question: 'A mobile-friendly dashboard is important because:',
        options: [
          'It reduces revenue',
          'Stakeholders access reports on the go',
          'It increases bounce rate',
          'It reduces CTR'
        ],
        correctAnswerIndex: 1,
        explanation:
            'Decision-makers often need to check performance while away from their desks.',
      ),
    ],
  };
}
