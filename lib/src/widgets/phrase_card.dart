import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/models/phrase_hashtag_manager.dart';

class PhraseCard extends StatelessWidget {
  const PhraseCard({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.phrase,
  });

  final ThemeData theme;
  final bool isDarkMode;
  final String phrase;

  @override
  Widget build(BuildContext context) {
    final PhraseHashtagManager manager = PhraseHashtagManager();
    manager.updatePhrase(phrase);
    final extractedHashtags = manager.extractedHashtags;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.text_fields, color: theme.primaryColor, size: 20),
              const SizedBox(width: 8),
              Text(
                'Phrase',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryColor,
                ),
              ),
              if (extractedHashtags.isNotEmpty) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(
                      0.1,
                    ), // Changed from 0.9 to 0.1
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${extractedHashtags.length} hashtag${extractedHashtags.length > 1 ? 's' : ''}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          phrase.isEmpty
              ? Text(
                  'No phrase added yet. Tap "Edit" to create one.',
                  style: TextStyle(
                    color: theme.hintColor,
                    fontStyle: FontStyle.italic,
                  ),
                )
              : _buildRichTextWithHashtags(phrase, extractedHashtags),
          if (phrase.isNotEmpty) ...[
            const SizedBox(height: 16),
            Divider(color: Colors.grey.withOpacity(0.3), height: 1),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: theme.hintColor),
                    const SizedBox(width: 4),
                    Text(
                      '${phrase.length} characters',
                      style: TextStyle(fontSize: 12, color: theme.hintColor),
                    ),
                  ],
                ),
                if (extractedHashtags.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${extractedHashtags.length} tag${extractedHashtags.length > 1 ? 's' : ''}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRichTextWithHashtags(
    String text,
    List<String> extractedHashtags,
  ) {
    if (text.isEmpty) {
      return Text(text, style: const TextStyle(fontSize: 16, height: 1.5));
    }

    // If there are no hashtags, return plain text
    if (extractedHashtags.isEmpty) {
      return Text(
        text,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
      );
    }

    // Use a simple approach: split the text by hashtags and build TextSpans
    final List<InlineSpan> spans = [];

    // Find all occurrences of each hashtag
    final List<Map<String, dynamic>> occurrences = [];

    for (final hashtag in extractedHashtags) {
      int startIndex = 0;
      while (true) {
        final index = text.indexOf(hashtag, startIndex);
        if (index == -1) break;

        occurrences.add({
          'hashtag': hashtag,
          'index': index,
          'length': hashtag.length,
        });

        startIndex = index + 1;
      }
    }

    // Sort by index
    occurrences.sort(
      (a, b) => (a['index'] as int).compareTo(b['index'] as int),
    );

    // Build the text spans
    int lastIndex = 0;
    for (final occurrence in occurrences) {
      final hashtag = occurrence['hashtag'] as String;
      final index = occurrence['index'] as int;

      // Add text before the hashtag
      if (index > lastIndex) {
        spans.add(
          TextSpan(
            text: text.substring(lastIndex, index),
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: 16,
            ),
          ),
        );
      }

      // Add the highlighted hashtag
      spans.add(
        TextSpan(
          text: hashtag,
          style: TextStyle(
            color: Colors.blueAccent, // Hashtag color
            fontWeight: FontWeight.w600,
            fontSize: 16,
            backgroundColor: Colors.blueAccent.withOpacity(0.1),
          ),
        ),
      );

      lastIndex = index + hashtag.length;
    }

    // Add remaining text
    if (lastIndex < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(lastIndex),
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black87,
            fontSize: 16,
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(
        children: spans,
        style: const TextStyle(height: 1.5), // Changed from 2.5 to 1.5
      ),
    );
  }
}
