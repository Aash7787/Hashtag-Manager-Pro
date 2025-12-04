class PhraseHashtagManager {
  String _phrase = '';
  String _hashtags = '';

  // Track the original state to avoid circular updates
  bool _updatingFromPhrase = false;
  bool _updatingFromHashtags = false;

  // Store the last processed state for comparison
  String _lastPhrase = '';
  String _lastHashtags = '';

  void updatePhrase(String newPhrase) {
    if (_updatingFromHashtags || newPhrase == _lastPhrase) {
      _lastPhrase = newPhrase;
      return;
    }

    _updatingFromPhrase = true;
    _phrase = newPhrase;
    _lastPhrase = newPhrase;

    // Extract hashtags from phrase
    final extractedHashtags = _extractHashtagsFromPhrase(newPhrase);

    // Update hashtags field
    _hashtags = extractedHashtags.join(' ');
    _lastHashtags = _hashtags;

    _updatingFromPhrase = false;
  }

  void updateHashtags(String newHashtags) {
    if (_updatingFromPhrase || newHashtags == _lastHashtags) {
      _lastHashtags = newHashtags;
      return;
    }

    _updatingFromHashtags = true;
    _hashtags = newHashtags;
    _lastHashtags = newHashtags;

    // Parse new hashtags
    final newHashtagList = _parseHashtagsFromString(newHashtags);

    // Update phrase with new hashtags
    _phrase = _replaceHashtagsInPhrase(_phrase, newHashtagList);
    _lastPhrase = _phrase;

    _updatingFromHashtags = false;
  }

  List<String> _extractHashtagsFromPhrase(String phrase) {
    // Regular expression to find hashtags (matches # followed by word characters)
    final regex = RegExp(r'#\w+');
    final matches = regex.allMatches(phrase);

    // Extract unique hashtags in order of appearance
    final hashtags = <String>[];
    for (final match in matches) {
      final hashtag = match.group(0)!;
      if (!hashtags.contains(hashtag)) {
        hashtags.add(hashtag);
      }
    }

    return hashtags;
  }

  List<String> _parseHashtagsFromString(String hashtagsString) {
    // Split by spaces and filter out empty strings
    return hashtagsString
        .split(' ')
        .where((tag) => tag.isNotEmpty && tag.startsWith('#'))
        .toList();
  }

  String _replaceHashtagsInPhrase(String phrase, List<String> newHashtags) {
    // Extract current hashtags and their positions
    final regex = RegExp(r'#\w+');
    final matches = regex.allMatches(phrase).toList();

    // If no hashtags in phrase, just return original
    if (matches.isEmpty) return phrase;

    // Build the new phrase
    String result = '';
    int lastEnd = 0;
    int hashtagIndex = 0;

    for (final match in matches) {
      // Add text before the hashtag
      result += phrase.substring(lastEnd, match.start);

      // Add the new hashtag or keep original if we run out of new ones
      if (hashtagIndex < newHashtags.length) {
        result += newHashtags[hashtagIndex];
        hashtagIndex++;
      } else {
        result += match.group(0)!;
      }

      lastEnd = match.end;
    }

    // Add remaining text after last hashtag
    result += phrase.substring(lastEnd);

    return result;
  }

  // Getters for current state
  String get phrase => _phrase;
  String get hashtags => _hashtags;

  // Get extracted hashtags from current phrase
  List<String> get extractedHashtags => _extractHashtagsFromPhrase(_phrase);
}