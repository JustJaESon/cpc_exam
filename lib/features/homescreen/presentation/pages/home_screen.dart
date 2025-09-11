import 'package:cpc_exam/features/homescreen/presentation/widgets/bottom_navigation_widget.dart';
import 'package:cpc_exam/features/homescreen/presentation/widgets/home_feed_widget.dart';
import 'package:flutter/material.dart';

import '../widgets/tab_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Theme.of(context).colorScheme.onSecondary,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Theme.of(context).colorScheme.surface,
              elevation: 0,
              title: TextField(
                style: Theme.of(context).textTheme.titleSmall,
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: .5)),
                  prefixIcon: Image.asset(
                    'assets/images/search_logo.png',
                  ),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.shadow,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () {},
                    child: Image.asset(
                      "assets/images/notification_logo.png",
                      width: 20,
                      height: 20,
                    )),
              ],
              bottom: TabBarWidget(),
            ),
            body: TabBarView(
              children: [
                HomeFeedWidget(),
                Center(
                  child: Text("News"),
                ),
                Center(
                  child: Text("Public Service"),
                ),
                Center(
                  child: Text("Community"),
                )
              ],
            ),
            bottomNavigationBar: BottomNavigationWidget(),
          ),
        ));
  }
}
