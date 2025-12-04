import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/models/phrase_hashtag_manager.dart';
import 'package:flutter_demo_hashtags/src/widgets/stat_item.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({
    super.key,
    required this.theme,
    required this.phraseEditingController,
    required this.manager,
  });

  final ThemeData theme;
  final TextEditingController phraseEditingController;
  final PhraseHashtagManager manager;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Content Statistics',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatItem(
                icon: Icons.text_fields,
                label: 'Characters',
                value: phraseEditingController.text.length.toString(),
                color: Colors.blueAccent,
              ),
              StatItem(
                icon: Icons.tag,
                label: 'Hashtags',
                value: manager.extractedHashtags.length.toString(),
                color: Colors.greenAccent,
              ),
              StatItem(
                icon: Icons.auto_awesome,
                label: 'Words',
                value: phraseEditingController.text
                    .split(' ')
                    .where((word) => word.isNotEmpty)
                    .length
                    .toString(),
                color: Colors.orangeAccent,
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (manager.extractedHashtags.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Extracted Hashtags:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.hintColor,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: manager.extractedHashtags.map((tag) {
                    return Chip(
                      label: Text(tag, style: const TextStyle(fontSize: 12)),
                      backgroundColor: theme.primaryColor.withOpacity(0.1),
                      labelStyle: TextStyle(color: theme.primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
