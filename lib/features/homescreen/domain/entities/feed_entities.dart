enum FeedType { news, community, publicService }

class FeedEntities {
  final String cardType;
  final String id;
  final String iconType;
  final String? authorFrom;
  final FeedType type;
  final String title;
  final String? imageUrl;
  final String? author;
  final String? authorAvatar;
  final int? likes;
  final int? comments;
  final int? shares;
  final String time;

  const FeedEntities({
    required this.cardType,
    required this.time,
    required this.iconType,
    required this.id,
    required this.type,
    required this.title,
    this.authorFrom,
    this.imageUrl,
    this.author,
    this.authorAvatar,
    this.likes,
    this.comments,
    this.shares,
  });
}

final List<FeedEntities> mockFeed = [
  FeedEntities(
    cardType: "News",
    iconType: "assets/images/news_logo.png",
    time: "Just now",
    id: "1",
    type: FeedType.news,
    title:
        "News Celebrating Prosperity: Chinese New Year 2025 Kicks Off with Joy and Tradition",
    imageUrl: "assets/images/chinese_new_year_image.png",
    authorFrom: "newspost",
  ),
  FeedEntities(
    cardType: "Community",
    time: "4h ago",
    iconType: "assets/images/community_logo.png",
    id: "2",
    type: FeedType.community,
    title:
        "“Our small business just reached a huge milestone: 5,000 happy customers! 🎉 We couldn't have done it without your support—here's to growing together and serving you even better.”Do you want me to make it sound more casual/social media style (short & engaging) or more formal/announcement style?",
    author: "Alfonso George",
    authorAvatar: "assets/images/profile_image.png",
    imageUrl: "assets/images/community_image.png",
    likes: 9341,
    comments: 124,
    shares: 7634,
  ),
  FeedEntities(
      cardType: "News",
      time: "Just now",
      iconType: "assets/images/news_logo.png",
      id: "3",
      type: FeedType.news,
      title: "2025 Industry Outlook: Key Trends",
      imageUrl: "assets/images/business_image.png",
      authorFrom: "newspost"),
  FeedEntities(
    cardType: "Public Service",
    iconType: "assets/images/public_service_logo.png",
    time: "Just now",
    id: "4",
    type: FeedType.publicService,
    title: "Stay Safe: Classes Cancelled in Cavite Due to Heavy Rainfall",
    imageUrl: "assets/images/cavite_class_image.png",
    authorFrom: "Bacoor, Cavite",
  ),
];
