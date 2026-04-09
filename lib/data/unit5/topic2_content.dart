import '../../models/content_model.dart';

final Map<String, TopicContent> u5Topic2Content = {
  'Setting Up Web Analytics Tools (Example: GA4)': TopicContent(
    topicId: 'u5_t2',
    topicTitle: 'Setting Up Web Analytics Tools (Example: GA4)',
    pages: [
      ContentPage(
        subTopicTitle: 'Setting Up Web Analytics Tools (Example: GA4) ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.paragraph,
            content: 'Setting up analytics correctly is critical: bad implementation = misleading data.',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Main components to set up (high level)',
          ),
          ContentBlock(
            type: ContentBlockType.bulletPoints,
            content: '1. Account → Property → Data stream (GA4 concept)\n2. Tracking code or tag manager implementation\n3. Events and conversion definitions\n4. Data filters and retention policies\n5. Integrations: Google Ads, Search Console, CRM, Tag Manager, server-side tracking',
          ),
          ContentBlock(
            type: ContentBlockType.sectionHeading,
            content: 'Installation of Google Analytics4 (Setup):',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '1. Create account & property',
            content: 'Sign into Google Analytics, create an account, then create a GA4 property for the website/app.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '2. Create a data stream (Web)',
            content: 'Add site URL; GA4 produces a Measurement ID (G-XXXXXXXX).',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '3. Install tracking',
            content: '• Option A: Insert the GA4 gtag.js snippet in the <head> of every page.\n• Option B (recommended for flexibility): Use Google Tag Manager (GTM) — add GTM container once, then manage all tags (GA4, conversion pixels, remarketing) via GTM UI.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '4. Enable enhanced measurement',
            content: 'GA4 can auto-capture page views, scrolls, outbound clicks, site search, video engagement, and file downloads.',
          ),
        ],
      ),
      ContentPage(
        subTopicTitle: 'Setting Up Web Analytics Tools (Example: GA4) ',
        blocks: [
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '5. Define events',
            content: 'Configure custom events (e.g., form_submit, cta_click, download_pdf) either via GTM or GA4 event builder. Use clear naming conventions.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '6. Mark conversions',
            content: 'In GA4, mark important events as conversions (e.g., purchase, lead_submitted).',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '7. Link accounts',
            content: 'Link Google Ads, Search Console, BigQuery (if needed), and Firebase for mobile apps.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '8. Test & validate',
            content: 'Use Realtime and DebugView (with GTM preview or GA debug mode) to confirm events fire correctly. Check UTM tags on test campaign links.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '9. Set data retention & filters',
            content: 'Configure retention, exclude internal traffic (by IP or cookie), and create lowercase filters for consistent UTM/campaign naming.',
          ),
          ContentBlock(
            type: ContentBlockType.keyPoints,
            title: '10. Document the implementation',
            content: 'Maintain an analytics tracking plan: list of pages, events, parameters, conversion definitions, and owners.',
          ),
        ],
      ),
    ],
  ),
};
