import 'package:cpc_exam/features/homescreen/domain/entities/feed_entities.dart';
import 'package:flutter/material.dart';

class NewsCardWidget extends StatelessWidget {
  final bool isInitial;
  final FeedEntities item;
  const NewsCardWidget(
      {super.key, required this.item, required this.isInitial});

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
          SizedBox(
            height: 8,
          ),
          isInitial ? _rowContent(item: item) : _columnContent(item: item),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 3,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.authorFrom!,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(color: Theme.of(context).colorScheme.primary),
                  ),
                  Text(
                    "· ${item.time}",
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: .4)),
                  ),
                ],
              ),
              Image.asset("assets/images/horizontal_circle_icon.png")
            ],
          )
        ],
      ),
    );
  }
}

class _columnContent extends StatelessWidget {
  const _columnContent({
    required this.item,
  });

  final FeedEntities item;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(
          height: 12,
        ),
        if (item.imageUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.imageUrl!,
              fit: BoxFit.cover,
            ),
          ),
        SizedBox(height: 8),
      ],
    );
  }
}

class _rowContent extends StatelessWidget {
  const _rowContent({
    required this.item,
  });

  final FeedEntities item;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            item.title,
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          height: 12,
        ),
        if (item.imageUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.imageUrl!,
              fit: BoxFit.cover,
            ),
          ),
        SizedBox(height: 8),
      ],
    );
  }
}
