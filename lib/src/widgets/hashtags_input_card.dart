import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/models/phrase_hashtag_manager.dart';

class HashtagsInputCard extends StatelessWidget {
  const HashtagsInputCard({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.hashtagsFocusNode,
    required this.hashtagsEditingController,
    required this.manager,
  });

  final ThemeData theme;
  final bool isDarkMode;
  final FocusNode hashtagsFocusNode;
  final TextEditingController hashtagsEditingController;
  final PhraseHashtagManager manager;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;
    final fontSize = isSmallScreen ? 14.0 : 16.0;
    final lineHeight = fontSize * 1.5;

    return GestureDetector(
      onTap: () {
        hashtagsFocusNode.requestFocus();
        if (hashtagsEditingController.text.isNotEmpty) {
          hashtagsEditingController.selection = TextSelection.fromPosition(
            TextPosition(offset: hashtagsEditingController.text.length),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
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
          border: Border.all(
            color: hashtagsFocusNode.hasFocus
                ? Colors.blueAccent
                : Colors.grey.withOpacity(0.2),
            width: hashtagsFocusNode.hasFocus ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.tag,
                    size: isSmallScreen ? 18.0 : 20.0,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(width: isSmallScreen ? 8.0 : 12.0),
                Flexible(
                  child: Text(
                    'Hashtags',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 14.0 : 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: isSmallScreen ? 4.0 : 8.0),
                Flexible(
                  child: Text(
                    '(Auto-synced)',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 10.0 : 12.0,
                      color: theme.hintColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: isSmallScreen ? 12.0 : 16.0),

            // FIXED: Properly aligned container
            Container(
              constraints: BoxConstraints(minHeight: lineHeight * 3),
              child: Stack(
                children: [
                  // TextField with exact alignment
                  _buildTextField(fontSize, lineHeight),

                  // RichText overlay with exact same positioning
                  _buildGradientHashtagsOverlay(fontSize, lineHeight),
                ],
              ),
            ),

            SizedBox(height: isSmallScreen ? 12.0 : 16.0),
            Divider(color: Colors.grey.withOpacity(0.3), height: 1),
            SizedBox(height: isSmallScreen ? 8.0 : 12.0),
            Row(
              children: [
                Icon(
                  Icons.sync,
                  size: isSmallScreen ? 14.0 : 16.0,
                  color: theme.hintColor,
                ),
                SizedBox(width: isSmallScreen ? 2.0 : 4.0),
                Flexible(
                  child: Text(
                    'Changes sync automatically with phrase',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 10.0 : 12.0,
                      color: theme.hintColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(double fontSize, double lineHeight) {
    return TextField(
      controller: hashtagsEditingController,
      focusNode: hashtagsFocusNode,
      maxLines: 3,
      minLines: 1,
      style: TextStyle(
        fontSize: fontSize,
        color: Colors.transparent,
        height: 1.5,
        letterSpacing: 0,
      ),
      cursorColor: Colors.blueAccent,
      cursorWidth: 2,
      cursorHeight: lineHeight,
      cursorRadius: const Radius.circular(1),
      decoration: InputDecoration(
        isCollapsed: true, // Critical for alignment
        hintText: 'Edit hashtags here (space separated)...',
        hintStyle: TextStyle(
          color: theme.hintColor,
          height: 1.5,
          fontSize: fontSize,
          letterSpacing: 0,
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.only(bottom: 1), // Small adjustment
      ),
      strutStyle: StrutStyle(
        fontSize: fontSize,
        height: 1.5,
        leading: 0,
        forceStrutHeight: true,
      ),
    );
  }

  Widget _buildGradientHashtagsOverlay(double fontSize, double lineHeight) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: hashtagsEditingController,
      builder: (context, value, child) {
        final text = value.text;

        if (text.isEmpty) {
          return const SizedBox.shrink();
        }

        return RichText(
          text: _buildGradientHashtagsSpan(text, fontSize),
          textAlign: TextAlign.start,
          overflow: TextOverflow.clip,
          maxLines: 3,
          textHeightBehavior: const TextHeightBehavior(
            applyHeightToFirstAscent: true,
            applyHeightToLastDescent: true,
          ),
          strutStyle: StrutStyle(
            fontSize: fontSize,
            height: 1.5,
            leading: 0,
            forceStrutHeight: true,
          ),
        );
      },
    );
  }

  TextSpan _buildGradientHashtagsSpan(String text, double fontSize) {
    if (text.isEmpty) {
      return TextSpan(
        text: text,
        style: TextStyle(
          fontSize: fontSize,
          height: 1.5,
          color: isDarkMode ? Colors.white : Colors.black87,
          letterSpacing: 0,
        ),
      );
    }

    final words = text.split(' ');
    final spans = <TextSpan>[];

    // Define a color palette for hashtags
    final hashtagColors = [
      Colors.blueAccent,
      Colors.greenAccent[700]!,
      Colors.orangeAccent[700]!,
      Colors.purpleAccent[700]!,
      Colors.tealAccent[700]!,
      Colors.pinkAccent[700]!,
      Colors.deepOrangeAccent,
      Colors.indigoAccent,
    ];

    int hashtagCount = 0;

    for (int i = 0; i < words.length; i++) {
      final word = words[i];

      if (word.isEmpty) continue;

      final isHashtag = word.startsWith('#') && word.length > 1;

      if (isHashtag) {
        // Cycle through colors for each hashtag
        final colorIndex = hashtagCount % hashtagColors.length;
        final hashtagColor = hashtagColors[colorIndex];

        spans.add(
          TextSpan(
            text: word,
            style: TextStyle(
              color: hashtagColor,
              fontWeight: FontWeight.w600,
              fontSize: fontSize,
              height: 1.5,
              backgroundColor: hashtagColor.withOpacity(0.1),
              letterSpacing: 0,
            ),
          ),
        );

        hashtagCount++;
      } else {
        // Regular word (not a hashtag)
        spans.add(
          TextSpan(
            text: word,
            style: TextStyle(
              color: Colors.red,
              fontSize: fontSize,
              height: 1.5,
              backgroundColor: Colors.red.withOpacity(0.1),
              letterSpacing: 0,
            ),
          ),
        );
      }

      // Add a space after the word (except for the last word)
      if (i < words.length - 1) {
        spans.add(
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: fontSize,
              height: 1.5,
              letterSpacing: 0,
            ),
          ),
        );
      }
    }

    return TextSpan(
      children: spans,
      style: TextStyle(fontSize: fontSize, height: 1.5, letterSpacing: 0),
    );
  }
}
