import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_spacing.dart';

import '../../providers/home_provider.dart';

import '../reels/reels_screen.dart';
import '../upload/upload_screen.dart';

import '../../widgets/cards/creator_card.dart';
import '../../widgets/cards/video_card.dart';

import '../../widgets/fields/search_field.dart';

import '../../widgets/layout/gradient_background.dart';
import '../../widgets/layout/section_title.dart';

import 'widgets/bottom_nav_bar.dart';
import 'widgets/category_chip.dart';
import 'widgets/featured_banner.dart';
import 'widgets/home_app_bar.dart';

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

  int _currentIndex = 0;

  int _selectedCategory = 0;

  final TextEditingController
      _searchController =
      TextEditingController();

  final ScrollController
      _scrollController =
      ScrollController();

  final List<Map<String, dynamic>>
      categories = [

    {
      "title": "Gaming",
      "icon": Icons.sports_esports,
    },

    {
      "title": "Music",
      "icon": Icons.music_note,
    },

    {
      "title": "Tech",
      "icon": Icons.computer,
    },

    {
      "title": "Education",
      "icon": Icons.school,
    },

    {
      "title": "Fitness",
      "icon": Icons.fitness_center,
    },

  ];

  @override
  void initState() {

    super.initState();

    Future.microtask(() {

      context
          .read<HomeProvider>()
          .loadHomeFeed(
            refresh: true,
          );

    });

    _scrollController.addListener(
      _loadMore,
    );

  }

  void _loadMore() {

    if (!_scrollController.hasClients) {
      return;
    }

    final provider =
        context.read<HomeProvider>();

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent -
            300) {

      provider.loadHomeFeed();

    }

  }

  @override
  void dispose() {

    _searchController.dispose();

    _scrollController.dispose();

    super.dispose();

  }

  void _onBottomTap(
    int index,
  ) {

    if (index == 1) {

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) =>
              const ReelsScreen(),

        ),

      );

      return;

    }

    if (index == 2) {

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) =>
              const UploadScreen(),

        ),

      );

      return;

    }

    setState(() {

      _currentIndex = index;

    });

  }
    @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTap: _onBottomTap,
        ),

        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              await context
                  .read<HomeProvider>()
                  .refresh();
            },

            child: Consumer<HomeProvider>(
              builder: (
                context,
                provider,
                child,
              ) {

                return ListView(

                  controller:
                      _scrollController,

                  physics:
                      const BouncingScrollPhysics(),

                  children: [

                    const HomeAppBar(),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            AppSpacing.xl,
                      ),
                      child: SearchField(
                        controller:
                            _searchController,
                      ),
                    ),

                    AppSpacing.h24,

                    FeaturedBanner(
                      onPressed: () {},
                    ),

                    AppSpacing.h28,

                    //--------------------------------
                    // Categories
                    //--------------------------------

                    const SectionTitle(
                      title: "Categories",
                    ),

                    AppSpacing.h16,

                    SizedBox(

                      height: 48,

                      child: ListView.builder(

                        scrollDirection:
                            Axis.horizontal,

                        padding:
                            const EdgeInsets.symmetric(
                          horizontal:
                              AppSpacing.xl,
                        ),

                        itemCount:
                            categories.length,

                        itemBuilder:
                            (_, index) {

                          final category =
                              categories[index];

                          return CategoryChip(

                            title:
                                category["title"],

                            icon:
                                category["icon"],

                            isSelected:
                                _selectedCategory ==
                                    index,

                            onTap: () {

                              setState(() {

                                _selectedCategory =
                                    index;

                              });

                            },

                          );

                        },

                      ),

                    ),

                    AppSpacing.h32,

                    //--------------------------------
                    // Creators
                    //--------------------------------

                    const SectionTitle(
                      title:
                          "Trending Creators",
                      actionText:
                          "View All",
                    ),

                    AppSpacing.h20,

                    SizedBox(

                      height: 118,

                      child: ListView(

                        scrollDirection:
                            Axis.horizontal,

                        padding:
                            const EdgeInsets.symmetric(
                          horizontal:
                              AppSpacing.xl,
                        ),

                        children: [

                          SizedBox(

                            width: 320,

                            child: CreatorCard(

                              name: "Aditya",

                              username:
                                  "@aditya",

                              imageUrl: "",

                              followers:
                                  12450,

                              onFollow:
                                  () {},

                            ),

                          ),

                          const SizedBox(
                            width: 16,
                          ),

                          SizedBox(

                            width: 320,

                            child: CreatorCard(

                              name:
                                  "Rahul",

                              username:
                                  "@rahul",

                              imageUrl: "",

                              followers:
                                  8200,

                              onFollow:
                                  () {},

                            ),

                          ),

                        ],

                      ),

                    ),

                    AppSpacing.h32,

                    //--------------------------------
                    // Feed
                    //--------------------------------

                    const SectionTitle(
                      title: "Feed",
                    ),

                    AppSpacing.h20,
                                        if (provider.isLoading &&
                        provider.homeFeed.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(
                          top: 120,
                        ),
                        child: Center(
                          child:
                              CircularProgressIndicator(),
                        ),
                      )

                    else if (provider.error != null &&
                        provider.homeFeed.isEmpty)

                      Padding(
                        padding:
                            const EdgeInsets.all(
                          40,
                        ),
                        child: Center(
                          child: Text(
                            provider.error!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      )

                    else if (provider.homeFeed.isEmpty)

                      const Padding(
                        padding:
                            EdgeInsets.all(60),
                        child: Center(
                          child: Text(
                            "No Videos Uploaded Yet",
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      )

                    else

                      ListView.separated(

                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        itemCount:
                            provider.homeFeed.length +
                                (provider
                                        .isLoadingMore
                                    ? 1
                                    : 0),

                        separatorBuilder:
                            (_, __) =>
                                const SizedBox(
                          height: 20,
                        ),

                        itemBuilder:
                            (context, index) {

                          if (index >=
                              provider.homeFeed
                                  .length) {

                            return const Padding(
                              padding:
                                  EdgeInsets.all(
                                25,
                              ),
                              child: Center(
                                child:
                                    CircularProgressIndicator(),
                              ),
                            );

                          }

                          final video =
                              provider.homeFeed[
                                  index];

                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  AppSpacing.xl,
                            ),

                            child: VideoCard(

                              video: video,

                              isVisible: true,

                              onTap: () {

                                Navigator.push(

                                  context,

                                  MaterialPageRoute(

                                    builder: (_) =>
                                        ReelsScreen(
                                      initialIndex:
                                          index,
                                    ),

                                  ),

                                );

                              },

                            ),

                          );

                        },

                      ),

                    const SizedBox(
                      height: 120,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
