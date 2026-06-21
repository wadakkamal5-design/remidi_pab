import 'package:flutter/material.dart';

import '../models/article_model.dart';

import '../services/api_service.dart';

import '../widgets/article_card.dart';
import '../widgets/headline_banner.dart';

import 'favorite_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  final ApiService apiService =
      ApiService();

  Widget homeContent() {

    return FutureBuilder<List<Article>>(
      future:
          apiService.getArticles(),
      builder:
          (context, snapshot) {

        if (snapshot.connectionState ==
            ConnectionState.waiting) {

          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {

          return Center(
            child: Text(
              snapshot.error.toString(),
            ),
          );
        }

        final articles =
            snapshot.data ?? [];

        return Column(
          children: [

            const HeadlineBanner(),

            Expanded(
              child: ListView.builder(
                itemCount:
                    articles.length,
                itemBuilder:
                    (context, index) {

                  return ArticleCard(
                    article:
                        articles[index],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final pages = [

      homeContent(),

      const FavoriteScreen(),

      const NotificationScreen(),

      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "SpaceNews Core",
        ),
        centerTitle: true,
      ),

      body: pages[currentIndex],

      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex:
            currentIndex,

        onTap: (index) {

          setState(() {

            currentIndex =
                index;
          });
        },

        selectedItemColor:
            Colors.indigo,

        unselectedItemColor:
            Colors.grey,

        type:
            BottomNavigationBarType.fixed,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.favorite),
            label: "Favorite",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.notifications),
            label: "Notification",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}