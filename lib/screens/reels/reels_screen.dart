import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/home_provider.dart';
import '../../widgets/video/reel_player.dart';

class ReelsScreen extends StatefulWidget {
  final int initialIndex;

  const ReelsScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<ReelsScreen> createState() =>
      _ReelsScreenState();
}

class _ReelsScreenState
    extends State<ReelsScreen> {

  late PageController _pageController;

  int _currentPage = 0;

  @override
  void initState() {

    super.initState();

    _currentPage = widget.initialIndex;

    _pageController = PageController(
      initialPage: widget.initialIndex,
    );

    Future.microtask(() async {

      final provider =
          context.read<HomeProvider>();

      if (provider.homeFeed.isEmpty) {
        await provider.refresh();
      }

    });
  }

  @override
  void dispose() {

    _pageController.dispose();

    super.dispose();

  }

  Future<void> _refresh() async {

    await context
        .read<HomeProvider>()
        .refresh();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: SafeArea(

        child: Consumer<HomeProvider>(

          builder: (

            context,

            provider,

            child,

          ) {

            if (provider.isLoading &&
                provider.homeFeed.isEmpty) {

              return const Center(

                child:
                    CircularProgressIndicator(),

              );

            }

            if (provider.error != null &&
                provider.homeFeed.isEmpty) {

              return Center(

                child: Text(

                  provider.error!,

                  style: const TextStyle(

                    color: Colors.white,

                  ),

                ),

              );

            }

            if (provider.homeFeed.isEmpty) {

              return const Center(

                child: Text(

                  "No Reels Available",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 18,

                  ),

                ),

              );

            }

            return RefreshIndicator(

              onRefresh: _refresh,

              child: Stack(

                children: [

                  PageView.builder(

                    controller: _pageController,

                    scrollDirection:
                        Axis.vertical,

                    physics:
                        const BouncingScrollPhysics(),

                    itemCount:
                        provider.homeFeed.length,

                    onPageChanged:
                        (index) async {

                      setState(() {

                        _currentPage = index;

                      });

                      if (index >=
                          provider.homeFeed.length -
                              2) {

                        await provider
                            .loadHomeFeed();

                      }

                    },

                    itemBuilder:
                        (
                      context,
                      index,
                    ) {

                      final video =
                          provider.homeFeed[index];

                      return ReelPlayer(

                        video: video,

                        isActive:
                            index ==
                                _currentPage,

                      );
                                          },
                  ),

                  //----------------------------------
                  // TOP HEADER
                  //----------------------------------

                  Positioned(
                    top: 15,
                    left: 18,
                    right: 18,
                    child: SafeArea(
                      child: Row(
                        children: [

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius:
                                  BorderRadius.circular(30),
                            ),
                            child: const Row(
                              children: [

                                Icon(
                                  Icons.slow_motion_video_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),

                                SizedBox(width: 10),

                                Text(
                                  "Reels",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Spacer(),

                          CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.black45,
                            child: IconButton(
                              icon: const Icon(
                                Icons.search,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                          ),

                          const SizedBox(width: 10),

                          CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.black45,
                            child: IconButton(
                              icon: const Icon(
                                Icons.camera_alt_outlined,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                          ),

                          const SizedBox(width: 10),

                          CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.black45,
                            child: IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  //----------------------------------
                  // LOADING MORE
                  //----------------------------------

                  if (provider.isLoadingMore)
                    const Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
                  