import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../models/video_model.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

import 'glass_card.dart';

class VideoCard extends StatefulWidget {
  final VideoModel video;

  final VoidCallback? onTap;
  final bool isVisible;

  const VideoCard({
    super.key,
    required this.video,
    required this.isVisible,
    this.onTap,
  });

  @override
  State<VideoCard> createState() =>
      _VideoCardState();
}

class _VideoCardState
    extends State<VideoCard>
    with AutomaticKeepAliveClientMixin {

  late VideoPlayerController _controller;

  bool _initialized = false;

  bool _showPlay = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _initializeVideo();
  }
  @override
void didUpdateWidget(
    covariant VideoCard oldWidget) {

  super.didUpdateWidget(oldWidget);

  if (!_initialized) return;

  if (widget.isVisible) {

    if (!_controller.value.isPlaying) {
      _controller.play();
    }

  } else {

    if (_controller.value.isPlaying) {
      _controller.pause();
    }

  }

}

  Future<void> _initializeVideo() async {

    try {

      _controller =
          VideoPlayerController.networkUrl(
        Uri.parse(widget.video.videoUrl),
      );

      await _controller.initialize();

      _controller
        ..setVolume(0)
        ..setLooping(true);
        
        if (widget.isVisible) {
        await _controller.play();
}
      if (!mounted) return;

      setState(() {

        _initialized = true;

        _showPlay = false;

      });

    } catch (e) {

      debugPrint(e.toString());

    }

  }

  @override
  void dispose() {

    _controller.dispose();

    super.dispose();

  }

  void _toggleVideo() {

    if (_controller.value.isPlaying) {

      _controller.pause();

      _showPlay = true;

    } else {

      _controller.play();

      _showPlay = false;

    }

    setState(() {});

  }

  String _formatNumber(int value) {

    if (value >= 1000000) {

      return "${(value / 1000000).toStringAsFixed(1)}M";

    }

    if (value >= 1000) {

      return "${(value / 1000).toStringAsFixed(1)}K";

    }

    return value.toString();

  }

  Widget _buildVideo() {

    final size = _controller.value.size;

    final portrait =
        size.height > size.width;

    return SizedBox.expand(

      child: FittedBox(

        fit: portrait
            ? BoxFit.cover
            : BoxFit.cover,

        child: SizedBox(

          width: size.width,

          height: size.height,

          child: VideoPlayer(
            _controller,
          ),

        ),

      ),

    );

  }
    @override
  Widget build(BuildContext context) {

    super.build(context);

    return GlassCard(

      padding: EdgeInsets.zero,

      onTap: widget.onTap,

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          ClipRRect(

            borderRadius:
                const BorderRadius.vertical(
              top: Radius.circular(
                AppRadius.xl,
              ),
            ),

            child: SizedBox(

              height: 300,

              width: double.infinity,

              child: !_initialized

                  ? Container(

                      color: AppColors.inputFill,

                      child: const Center(

                        child:
                            CircularProgressIndicator(),

                      ),

                    )

                  : GestureDetector(

                      onTap: _toggleVideo,

                      child: Stack(

                        fit: StackFit.expand,

                        children: [

                          Hero(

                            tag:
                                "video_${widget.video.id}",

                            child: _buildVideo(),

                          ),

                          //--------------------------------
                          // Gradient
                          //--------------------------------

                          Positioned.fill(

                            child: IgnorePointer(

                              child: Container(

                                decoration: BoxDecoration(

                                  gradient:
                                      LinearGradient(

                                    begin:
                                        Alignment
                                            .topCenter,

                                    end: Alignment
                                        .bottomCenter,

                                    colors: [

                                      Colors
                                          .transparent,

                                      Colors
                                          .transparent,

                                      Colors.black
                                          .withOpacity(
                                              .20),

                                      Colors.black
                                          .withOpacity(
                                              .60),

                                      Colors.black
                                          .withOpacity(
                                              .90),

                                    ],

                                  ),

                                ),

                              ),

                            ),

                          ),

                          //--------------------------------
                          // Play Icon
                          //--------------------------------

                          AnimatedOpacity(

                            opacity:
                                _showPlay ? 1 : 0,

                            duration:
                                const Duration(
                              milliseconds: 250,
                            ),

                            child: const Center(

                              child: Icon(

                                Icons
                                    .play_circle_fill_rounded,

                                color:
                                    Colors.white,

                                size: 90,

                              ),

                            ),

                          ),

                          //--------------------------------
                          // Reel Badge
                          //--------------------------------

                          Positioned(

                            top: 16,

                            left: 16,

                            child: Container(

                              padding:
                                  const EdgeInsets.symmetric(

                                horizontal: 14,

                                vertical: 8,

                              ),

                              decoration:
                                  BoxDecoration(

                                color: Colors.black54,

                                borderRadius:
                                    BorderRadius.circular(
                                        25),

                              ),

                              child: const Row(

                                children: [

                                  Icon(

                                    Icons.movie,

                                    size: 16,

                                    color: Colors.white,

                                  ),

                                  SizedBox(width: 6),

                                  Text(

                                    "REEL",

                                    style: TextStyle(

                                      color:
                                          Colors.white,

                                      fontWeight:
                                          FontWeight.bold,

                                    ),

                                  ),

                                ],

                              ),

                            ),

                          ),

                          //--------------------------------
                          // Bottom Info
                          //--------------------------------

                          Positioned(

                            left: 16,

                            right: 16,

                            bottom: 18,

                            child: Row(

                              crossAxisAlignment:
                                  CrossAxisAlignment.end,

                              children: [

                                CircleAvatar(

                                  radius: 22,

                                  backgroundColor:
                                      AppColors.primary,

                                  backgroundImage:
                                      widget.video
                                              .creatorAvatar
                                              .isNotEmpty

                                          ? NetworkImage(
                                              widget.video
                                                  .creatorAvatar)

                                          : null,

                                  child: widget.video
                                          .creatorAvatar
                                          .isEmpty

                                      ? Text(

                                          widget.video
                                              .creatorName[0]
                                              .toUpperCase(),

                                          style:
                                              const TextStyle(

                                            color:
                                                Colors.white,

                                            fontWeight:
                                                FontWeight.bold,

                                          ),

                                        )

                                      : null,

                                ),

                                const SizedBox(
                                  width: 12,
                                ),

                                Expanded(

                                  child: Column(

                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(

                                        widget.video
                                            .creatorName,

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors.white,

                                          fontWeight:
                                              FontWeight.bold,

                                          fontSize: 16,

                                        ),

                                      ),

                                      const SizedBox(
                                        height: 4,
                                      ),

                                      Text(

                                        widget.video.title,

                                        maxLines: 2,

                                        overflow:
                                            TextOverflow
                                                .ellipsis,

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors.white,

                                          fontSize: 14,

                                        ),

                                      ),

                                    ],

                                  ),

                                ),

                                Column(

                                  children: [

                                    const Icon(

                                      Icons.favorite,

                                      color: Colors.red,

                                    ),

                                    Text(

                                      _formatNumber(
                                        widget.video.likes,
                                      ),

                                      style:
                                          const TextStyle(

                                        color:
                                            Colors.white,

                                      ),

                                    ),

                                    const SizedBox(
                                      height: 12,
                                    ),

                                    const Icon(

                                      Icons.remove_red_eye,

                                      color:
                                          Colors.white,

                                    ),

                                    Text(

                                      _formatNumber(
                                        widget.video.views,
                                      ),

                                      style:
                                          const TextStyle(

                                        color:
                                            Colors.white,

                                      ),

                                    ),

                                  ],

                                ),

                              ],

                            ),

                          ),

                        ],

                      ),

                    ),

            ),

          ),
                    //----------------------------------------
          // Description Section
          //----------------------------------------

          Padding(
            padding: const EdgeInsets.all(
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                if (widget.video.description
                    .isNotEmpty) ...[

                  Text(
                    widget.video.description,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style:
                        AppTextStyles.bodyMedium,
                  ),

                  AppSpacing.h16,
                ],

                Row(
                  children: [

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary
                            .withOpacity(.12),
                        borderRadius:
                            BorderRadius.circular(
                          30,
                        ),
                      ),
                      child: Row(
                        children: [

                          const Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 16,
                          ),

                          const SizedBox(
                            width: 6,
                          ),

                          Text(
                            _formatNumber(
                              widget.video.likes,
                            ),
                            style: AppTextStyles
                                .caption,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      width: 12,
                    ),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.inputFill,
                        borderRadius:
                            BorderRadius.circular(
                          30,
                        ),
                      ),
                      child: Row(
                        children: [

                          const Icon(
                            Icons.visibility,
                            size: 16,
                            color: AppColors
                                .textSecondary,
                          ),

                          const SizedBox(
                            width: 6,
                          ),

                          Text(
                            _formatNumber(
                              widget.video.views,
                            ),
                            style: AppTextStyles
                                .caption,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    FilledButton.icon(

                      onPressed:
                          widget.onTap,

                      icon: const Icon(
                        Icons.play_arrow_rounded,
                      ),

                      label: const Text(
                        "Watch Reel",
                      ),

                      style:
                          FilledButton.styleFrom(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            30,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}