import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../models/video_model.dart';
import 'reel_action.dart';
import 'reel_info.dart';

class ReelPlayer extends StatefulWidget {
  final VideoModel video;
  final bool isActive;

  const ReelPlayer({super.key, required this.video, required this.isActive});

  @override
  State<ReelPlayer> createState() => _ReelPlayerState();
}

class _ReelPlayerState extends State<ReelPlayer>
    with AutomaticKeepAliveClientMixin {
  late VideoPlayerController _controller;

  bool _initialized = false;

  bool _hasError = false;

  bool _showPlayIcon = false;

  bool _showHeart = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      debugPrint("Loading Reel : ${widget.video.videoUrl}");

      _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.video.videoUrl),
      );

      await _controller.initialize();

      await _controller.setLooping(true);

      await _controller.play();

      if (!widget.isActive) {
        await _controller.pause();
      }

      

      if (!mounted) return;

      setState(() {
        _initialized = true;
      });
    } catch (e) {
      debugPrint(e.toString());

      if (!mounted) return;

      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  void didUpdateWidget(covariant ReelPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_initialized) return;

    if (widget.isActive) {
      if (!_controller.value.isPlaying) {
        _controller.play();
      }
    } else {
      if (_controller.value.isPlaying) {
        _controller.pause();
      }
    }
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();

      _showPlayIcon = true;
    } else {
      _controller.play();

      _showPlayIcon = false;
    }

    setState(() {});
  }

  void _doubleTapLike() {
    setState(() {
      _showHeart = true;
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;

      setState(() {
        _showHeart = false;
      });
    });
  }

  Widget _buildVideo() {
    final Size size = _controller.value.size;

    final bool portrait = size.height > size.width;

    return SizedBox.expand(
      child: FittedBox(
        fit: portrait ? BoxFit.contain : BoxFit.cover,

        child: SizedBox(
          width: size.width,

          height: size.height,

          child: VideoPlayer(_controller),
        ),
      ),
    );
  }

  @override
void didChangeDependencies() {
  super.didChangeDependencies();

  if (!_initialized) return;

  WidgetsBinding.instance.addPostFrameCallback((_) {

    if (!mounted) return;

    if (widget.isActive) {
      _controller.play();
    } else {
      _controller.pause();
    }

  });
}

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (_hasError) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(
          child: Text(
            "Unable to play reel",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    if (!_initialized) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return GestureDetector(
      onTap: _togglePlayPause,

      onDoubleTap: _doubleTapLike,

      child: Stack(
        fit: StackFit.expand,

        children: [
          _buildVideo(),

          //------------------------------------------------
          // Bottom Gradient
          //------------------------------------------------
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withOpacity(.20),
                      Colors.black.withOpacity(.60),
                      Colors.black.withOpacity(.95),
                    ],
                  ),
                ),
              ),
            ),
          ),

          //------------------------------------------------
          // Buffering Loader
          //------------------------------------------------
          if (_controller.value.isBuffering)
            const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),

          //------------------------------------------------
          // Animated Play Icon
          //------------------------------------------------
          IgnorePointer(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 220),
              opacity: _showPlayIcon ? 1 : 0,
              child: const Center(
                child: Icon(
                  Icons.play_circle_fill_rounded,
                  color: Colors.white,
                  size: 95,
                ),
              ),
            ),
          ),

          //------------------------------------------------
          // Double Tap Heart
          //------------------------------------------------
          IgnorePointer(
            child: Center(
              child: AnimatedScale(
                scale: _showHeart ? 1 : 0,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutBack,
                child: const Icon(Icons.favorite, color: Colors.red, size: 120),
              ),
            ),
          ),

          //------------------------------------------------
          // Reel Information
          //------------------------------------------------
          Positioned(
            left: 18,
            right: 105,
            bottom: 32,
            child: ReelInfo(video: widget.video),
          ),

          //------------------------------------------------
          // Right Side Actions
          //------------------------------------------------
          Positioned(
            right: 15,
            bottom: 30,
            child: ReelActions(
              likes: widget.video.likes,
              comments: widget.video.comments,
            ),
          ),

          //------------------------------------------------
          // Progress Bar
          //------------------------------------------------
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: VideoProgressIndicator(
              _controller,
              allowScrubbing: true,
              padding: EdgeInsets.zero,
              colors: const VideoProgressColors(
                playedColor: Colors.white,
                bufferedColor: Colors.white38,
                backgroundColor: Colors.white12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
