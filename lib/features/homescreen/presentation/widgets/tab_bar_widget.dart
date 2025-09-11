import 'package:flutter/material.dart';

class TabBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      splashFactory: NoSplash.splashFactory,
      padding: EdgeInsets.zero,
      tabAlignment: TabAlignment.start,
      isScrollable: true,
      dividerColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: UnderlineTabIndicator(
        insets: EdgeInsets.zero,
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary,
          width: 2,
        ),
      ),
      labelStyle: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(fontWeight: FontWeight.bold),
      labelColor: Theme.of(context).colorScheme.primary,
      unselectedLabelColor: Theme.of(context).colorScheme.onSurface,
      tabs: [
        customTabWidget("For You", "assets/images/trend_logo.png", context),
        customTabWidget("News", "assets/images/news_logo.png", context),
        customTabWidget(
            "Public Service", "assets/images/public_service_logo.png", context),
        customTabWidget(
            "Community", "assets/images/community_logo.png", context),
      ],
    );
  }

  // ⚡ Implement PreferredSizeWidget
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

Tab customTabWidget(String label, String assetName, BuildContext context) {
  return Tab(
    child: Row(
      spacing: 4,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          assetName,
          width: 20,
          height: 20,
        ),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(fontWeight: FontWeight.w600),
        )
      ],
    ),
  );
}
