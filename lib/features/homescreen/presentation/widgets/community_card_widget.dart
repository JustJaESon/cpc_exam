import 'package:cpc_exam/features/homescreen/domain/entities/feed_entities.dart';
import 'package:flutter/material.dart';

import 'expandable_text_widget.dart';

class CommunityCardWidget extends StatelessWidget {
  final FeedEntities item;
  const CommunityCardWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: EdgeInsets.all(16),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 4,
            children: [
              Image.asset(item.iconType),
              Text(
                item.cardType,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Row(
            spacing: 12,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(item.authorAvatar!),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.author!,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    item.time,
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: .6)),
                  ),
                ],
              )
            ],
          ),
          ExpandableText(
            text: item.title,
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: .6)),
            maxLines: 2,
          ),
          if (item.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(item.imageUrl!),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CommunityInteractWidget(
                  logo: "assets/images/like_logo.png",
                  count: item.likes.toString(),
                  color: Theme.of(context).colorScheme.error,
                ),
                CommunityInteractWidget(
                  logo: "assets/images/comment_logo.png",
                  count: item.likes.toString(),
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: .4),
                ),
                CommunityInteractWidget(
                  logo: "assets/images/bookmark_logo.png",
                  count: item.likes.toString(),
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: .4),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class CommunityInteractWidget extends StatelessWidget {
  final String logo;
  final String count;
  final Color color;
  const CommunityInteractWidget({
    super.key,
    required this.logo,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          logo,
          height: 20,
          width: 20,
        ),
        Text(
          " $count",
          style: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(fontWeight: FontWeight.w400, color: color),
        ),
      ],
    );
  }
}
