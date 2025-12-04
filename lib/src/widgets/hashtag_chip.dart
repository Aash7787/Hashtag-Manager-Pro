import 'package:flutter/material.dart';

class HashtagChip extends StatelessWidget {
  const HashtagChip({super.key, required this.hashtag, required this.theme, required this.index});

  final String hashtag;
  final ThemeData theme;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = [
      theme.primaryColor,
      Colors.blueAccent,
      Colors.greenAccent[700]!,
      Colors.orangeAccent[700]!,
      Colors.purpleAccent[700]!,
      Colors.tealAccent[700]!,
    ];
    final color = colors[index % colors.length];

    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              hashtag,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
