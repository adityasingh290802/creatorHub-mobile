import 'package:flutter/material.dart';

import '../../models/video_model.dart';

class ReelInfo extends StatelessWidget {
  final VideoModel video;

  const ReelInfo({
    super.key,
    required this.video,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      mainAxisAlignment:
          MainAxisAlignment.end,
      children: [

        Row(
          children: [

            const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white24,
              child: Icon(
                Icons.person,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                "@${video.creatorName}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(
                  30,
                ),
                border: Border.all(
                  color: Colors.white,
                ),
              ),
              child: const Text(
                "Follow",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        Text(
          video.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight:
                FontWeight.w700,
            fontSize: 18,
          ),
        ),

        if (video.description
            .isNotEmpty) ...[

          const SizedBox(height: 8),

          Text(
            video.description,
            maxLines: 3,
            overflow:
                TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
        ],

        const SizedBox(height: 16),

        const Row(
          children: [

            Icon(
              Icons.music_note,
              color: Colors.white,
              size: 18,
            ),

            SizedBox(width: 8),

            Expanded(
              child: Text(
                "Original Audio • ROVO",
                overflow:
                    TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}