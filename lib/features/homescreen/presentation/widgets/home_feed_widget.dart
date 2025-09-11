import 'package:cpc_exam/features/homescreen/presentation/widgets/carousel_widget.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/feed_entities.dart';
import 'community_card_widget.dart';
import 'news_card_widget.dart';

class HomeFeedWidget extends StatelessWidget {
  const HomeFeedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        CarouselWidget(),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: mockFeed.length,
          itemBuilder: (context, index) {
            final item = mockFeed[index];
            switch (item.type) {
              case FeedType.news:
              case FeedType.publicService:
                return NewsCardWidget(isInitial: index == 0, item: item);
              case FeedType.community:
                return CommunityCardWidget(item: item);
            }
          },
        ),
      ],
    );
  }
}
