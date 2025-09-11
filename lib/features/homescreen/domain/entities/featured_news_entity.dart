class FeaturedNewsEntity {
  final String image;
  final String title;
  final String channel;
  final String time;

  FeaturedNewsEntity(
      {required this.image,
      required this.title,
      required this.channel,
      required this.time});
}

final List<FeaturedNewsEntity> mockFeaturedNews = [
  FeaturedNewsEntity(
    image: "assets/images/news1_image.jpg",
    title: "BREAKING NEWS: Massive Fire",
    channel: "Acme News",
    time: "30m ago",
  ),
  FeaturedNewsEntity(
    image: "assets/images/news2_image.jpg",
    title: "Kindness Projects sparks global ",
    channel: "Acme News",
    time: "1h ago",
  ),
  FeaturedNewsEntity(
    image: "assets/images/news3_image.jpg",
    title: "Relief Efforts Stall as community",
    channel: "GMA",
    time: "4h ago",
  ),
  FeaturedNewsEntity(
    image: "assets/images/news4_image.jpg",
    title: "Voter Turnout Stagnate Despicable",
    channel: "Manila Standard",
    time: "6h ago",
  ),
];
