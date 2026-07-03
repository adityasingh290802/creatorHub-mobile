import 'package:flutter/material.dart';

class ReelActions extends StatelessWidget {
  final int likes;
  final int comments;

  const ReelActions({
    super.key,
    required this.likes,
    required this.comments,
  });

  String _format(int number) {
    if (number >= 1000000) {
      return "${(number / 1000000).toStringAsFixed(1)}M";
    }

    if (number >= 1000) {
      return "${(number / 1000).toStringAsFixed(1)}K";
    }

    return number.toString();
  }

  Widget _action({
    required IconData icon,
    required String text,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [

        InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: onTap,
          child: Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius:
                  BorderRadius.circular(50),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),

        const SizedBox(height: 22),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.end,
      children: [

        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(26),
            border: Border.all(
              color: Colors.white,
              width: 2,
            ),
            image: const DecorationImage(
              image: AssetImage(
                "assets/images/avatar.png",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 25),

        _action(
          icon: Icons.favorite,
          text: _format(likes),
        ),

        _action(
          icon: Icons.mode_comment,
          text: _format(comments),
        ),

        _action(
          icon: Icons.send,
          text: "Share",
        ),

        _action(
          icon: Icons.bookmark,
          text: "Save",
        ),

        const SizedBox(height: 8),
      ],
    );
  }
}