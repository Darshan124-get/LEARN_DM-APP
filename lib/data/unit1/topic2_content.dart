import '../../models/content_model.dart';

final Map<String, TopicContent> topic2Content = {
  'Evolution & Timeline': TopicContent(
    topicId: 'u1_t2',
    topicTitle: 'Evolution & Timeline',
    pages: [
      ContentPage(
        subTopicTitle: 'History of Digital Marketing',
        blocks: [
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'The Dawn of Digital Age',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* The digital age dawned with the advent of the internet and the Web 1.0 platform, which enabled users to find information; however, there was no option to share this information. At this stage, marketers were wary of using the digital platform for marketing, as the internet itself was not deployed widely.\n* Digital Marketing as a term was coined in the \'90s, with the advent of server-client architecture, and the rising prevalence of personal computers.\n* It was at this age that the Archie search engine was developed, to index FTP sites.\n* Storage capacity of computers in the 1980s had already been increased to store voluminous data, and companies started switching to database marketing and other online techniques.\n* As to who is the father of digital marketing, it\'s a pen for debate; some argue that it should be Marconi, as he sent the first radio signal; some opine that as Ray Tomlinson sent the first email in 1971, it should be attributed to him. Others feel that nobody has the knowledge on this subject like Philip Kotler, and he is the actual founder.\n* Nowadays, Digital Marketing is getting more and more common. But Marconi\'s development of radio marked the beginning of evolution.\n* Some claim that the introduction of email marked the beginning of it. Because the first search engine Archie was created in 1990, the phrase "Digital Marketing" was also developed at that time.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Timeline of Digital Marketing (Year-wise Evolution)',
        blocks: [
          ContentBlock(
            type: ContentBlockType.image,
            content: 'lib/data/unit1/timeline.png',
            title: 'Digital Marketing Evolution Timeline',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '* 1990: The term " Digital Marketing" was first used. In that particular year, \'Archie" first search engine was launched.\n* 1993: In this year first clickable web-ad banner was introduced.\n* 1994: There was the launch of Yahoo and the first e-commerce transaction, over Net Market.\n* 1998: This year was the changing year where there was the birth of Google, Microsoft launched MSN, and Yahoo! Introduced Yahoo! Web search.\n* 2000: The birth of the first ever self-serve online advertising platform - Google AdWords.\n* 2001: This year\'s first mobile marketing campaign was introduced i.e. Universal Music.\n* 2003: This year is the birth year of LinkedIn.\n* 2003: In this year WordPress was introduced and launched myspace\n* 2004: This year was changing year when Gmail was launched, Google goes public and Facebook goes live.\n* 2005: Youtube was introduced in this particular year.\n* 2006: Microsft launches MS Live Search, In this year Twitter was launched, moreover Amazon\'s e-commerce sales crossed \$10 billion.\n* 2007: Tumblr, Web streaming service: Hulu, and iPhone were launched.\n* 2008: This year First Android Phone was introduced. This year China take over America in terms of the number of users and even Spotify was introduced to listen to online songs.\n* 2009: Google launches Instant for real-time search engine results.\n* 2010: In this year Whatsapp was introduced to make communication easier, also Instagram Pinterest & iPad were introduced.\n* 2020: In this year Programatic advertising, In-app advertising, GeoFencing and Remarketing were introduced.',
          ),
        ],
      ),
    ],
  ),
};
