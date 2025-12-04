import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/models/phrase_hashtag_manager.dart';

class PhraseInputCard extends StatelessWidget {
  const PhraseInputCard({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.phraseFocusNode,
    required this.phraseEditingController,
    required this.manager, // This is passed from parent
  });

  final ThemeData theme;
  final bool isDarkMode;
  final FocusNode phraseFocusNode;
  final TextEditingController phraseEditingController;
  final PhraseHashtagManager manager; // Use this manager

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;
    final fontSize = isSmallScreen ? 14.0 : 16.0;
    final lineHeight = fontSize * 1.5;

    // Use the manager passed as parameter, don't create a new one!
    final extractedHashtags = manager.extractedHashtags;

    return GestureDetector(
      onTap: () {
        phraseFocusNode.requestFocus();
        if (phraseEditingController.text.isNotEmpty) {
          phraseEditingController.selection = TextSelection.fromPosition(
            TextPosition(offset: phraseEditingController.text.length),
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
            color: phraseFocusNode.hasFocus
                ? theme.primaryColor
                : Colors.grey.withOpacity(0.2),
            width: phraseFocusNode.hasFocus ? 2 : 1,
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
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.text_fields,
                    size: isSmallScreen ? 18.0 : 20.0,
                    color: theme.primaryColor,
                  ),
                ),
                SizedBox(width: isSmallScreen ? 8.0 : 12.0),
                Text(
                  'Main Phrase',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14.0 : 16.0,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: isSmallScreen ? 12.0 : 16.0),

            Container(
              constraints: BoxConstraints(minHeight: lineHeight * 3),
              child: Stack(
                children: [
                  _buildTextField(fontSize, lineHeight),
                  _buildTextOverlay(fontSize, lineHeight),
                ],
              ),
            ),

            SizedBox(height: isSmallScreen ? 12.0 : 16.0),
            Divider(color: Colors.grey.withOpacity(0.3), height: 1),
            SizedBox(height: isSmallScreen ? 8.0 : 12.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: isSmallScreen ? 14.0 : 16.0,
                      color: theme.hintColor,
                    ),
                    SizedBox(width: isSmallScreen ? 2.0 : 4.0),
                    Text(
                      '${phraseEditingController.text.length} characters',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 10.0 : 12.0,
                        color: theme.hintColor,
                      ),
                    ),
                  ],
                ),
                if (extractedHashtags
                    .isNotEmpty) // Use the same extractedHashtags
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 6.0 : 8.0,
                      vertical: isSmallScreen ? 2.0 : 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${extractedHashtags.length} hashtag${extractedHashtags.length > 1 ? 's' : ''} found',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 10.0 : 12.0,
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.w600,
                      ),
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
      autofocus: true,
      controller: phraseEditingController,
      focusNode: phraseFocusNode,
      maxLines: 5,
      minLines: 3,
      style: TextStyle(
        fontSize: fontSize,
        color: Colors.transparent,
        height: 1.5,
        letterSpacing: 0,
      ),
      cursorColor: theme.primaryColor,
      cursorWidth: 2,
      cursorHeight: lineHeight,
      cursorRadius: const Radius.circular(1),
      decoration: InputDecoration(
        isCollapsed: true,
        hintText:
            'Type your phrase here...\nExample: "This is #awesome #flutter app"',
        hintStyle: TextStyle(
          color: theme.hintColor.withOpacity(0.7),
          height: 1.5,
          fontSize: fontSize,
          letterSpacing: 0,
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.only(bottom: 1),
      ),
      textCapitalization: TextCapitalization.sentences,
      enableInteractiveSelection: true,
      scrollPhysics: const ClampingScrollPhysics(),
      strutStyle: StrutStyle(
        fontSize: fontSize,
        height: 1.5,
        leading: 0,
        forceStrutHeight: true,
      ),
    );
  }

  Widget _buildTextOverlay(double fontSize, double lineHeight) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: phraseEditingController,
      builder: (context, value, child) {
        final text = value.text;
        final extractedHashtags = manager.extractedHashtags;

        if (text.isEmpty) {
          return const SizedBox.shrink();
        }

        return RichText(
          text: _buildHighlightedTextSpan(text, extractedHashtags, fontSize),
          textAlign: TextAlign.start,
          overflow: TextOverflow.clip,
          maxLines: 5,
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

  TextSpan _buildHighlightedTextSpan(
    String text,
    List<String> extractedHashtags,
    double fontSize,
  ) {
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

    if (extractedHashtags.isEmpty) {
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

    final List<TextSpan> spans = [];
    final List<Map<String, dynamic>> occurrences = [];

    // Improved logic: Only match EXACT hashtag occurrences
    for (final hashtag in extractedHashtags) {
      int startIndex = 0;
      while (true) {
        final index = text.indexOf(hashtag, startIndex);
        if (index == -1) break;

        // Check if it's a valid hashtag match (not part of a longer word)
        final isExactMatch = _isExactHashtagMatch(text, hashtag, index);
        if (isExactMatch) {
          occurrences.add({
            'hashtag': hashtag,
            'index': index,
            'length': hashtag.length,
          });
        }

        startIndex = index + 1;
      }
    }

    occurrences.sort(
      (a, b) => (a['index'] as int).compareTo(b['index'] as int),
    );

    int lastIndex = 0;
    for (final occurrence in occurrences) {
      final hashtag = occurrence['hashtag'] as String;
      final index = occurrence['index'] as int;

      if (index > lastIndex) {
        spans.add(
          TextSpan(
            text: text.substring(lastIndex, index),
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: fontSize,
              height: 1.5,
              letterSpacing: 0,
            ),
          ),
        );
      }

      spans.add(
        TextSpan(
          text: hashtag,
          style: TextStyle(
            color: Colors.blueAccent,
            fontWeight: FontWeight.w600,
            fontSize: fontSize,
            height: 1.5,
            backgroundColor: Colors.blueAccent.withOpacity(0.1),
            letterSpacing: 0,
          ),
        ),
      );

      lastIndex = index + hashtag.length;
    }

    if (lastIndex < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(lastIndex),
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black87,
            fontSize: fontSize,
            height: 1.5,
            letterSpacing: 0,
          ),
        ),
      );
    }

    return TextSpan(
      children: spans,
      style: TextStyle(fontSize: fontSize, height: 1.5, letterSpacing: 0),
    );
  }

  // Helper method to check if it's an exact hashtag match
  bool _isExactHashtagMatch(String text, String hashtag, int index) {
    // Check if the character before is not part of a word
    if (index > 0) {
      final charBefore = text[index - 1];
      if (charBefore.isNotEmpty && _isWordCharacter(charBefore)) {
        return false;
      }
    }

    // Check if the character after is not part of a word
    if (index + hashtag.length < text.length) {
      final charAfter = text[index + hashtag.length];
      if (charAfter.isNotEmpty && _isWordCharacter(charAfter)) {
        return false;
      }
    }

    return true;
  }

  bool _isWordCharacter(String char) {
    return RegExp(r'[\w]').hasMatch(char);
  }
}
