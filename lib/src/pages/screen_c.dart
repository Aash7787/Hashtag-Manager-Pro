import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/models/phrase_hashtag_manager.dart';
import 'package:flutter_demo_hashtags/src/widgets/hashtags_input_card.dart';
import 'package:flutter_demo_hashtags/src/widgets/phrase_input_card.dart';
import 'package:flutter_demo_hashtags/src/widgets/preview_card.dart';
import 'package:flutter_demo_hashtags/src/widgets/stats_section.dart';
import 'package:go_router/go_router.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key, this.phrase = ''});

  static const name = 'Screen C';

  final String? phrase;

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  late TextEditingController phraseEditingController;
  late TextEditingController hashtagsEditingController;
  late PhraseHashtagManager manager;

  bool _isUpdatingInternally = false;
  final FocusNode _phraseFocusNode = FocusNode();
  final FocusNode _hashtagsFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    manager = PhraseHashtagManager();
    phraseEditingController = TextEditingController(text: widget.phrase);
    hashtagsEditingController = TextEditingController();

    phraseEditingController.addListener(_onPhraseControllerChange);
    hashtagsEditingController.addListener(_onHashtagsControllerChange);
  }

  @override
  void dispose() {
    phraseEditingController.removeListener(_onPhraseControllerChange);
    hashtagsEditingController.removeListener(_onHashtagsControllerChange);
    phraseEditingController.dispose();
    hashtagsEditingController.dispose();
    _phraseFocusNode.dispose();
    _hashtagsFocusNode.dispose();
    super.dispose();
  }

  void _onPhraseControllerChange() {
    if (_isUpdatingInternally) return;

    final value = phraseEditingController.text;

    // Update the manager with new phrase
    manager.updatePhrase(value);

    // Update hashtags field if needed
    if (hashtagsEditingController.text != manager.hashtags) {
      _isUpdatingInternally = true;
      hashtagsEditingController.text = manager.hashtags;
      _isUpdatingInternally = false;
    }

    setState(() {});
  }

  void _onHashtagsControllerChange() {
    if (_isUpdatingInternally) return;

    final value = hashtagsEditingController.text;

    // Get current cursor position before update
    final originalSelection = phraseEditingController.selection;

    // Update the manager with new hashtags
    manager.updateHashtags(value);

    // Update phrase field if needed
    if (phraseEditingController.text != manager.phrase) {
      _isUpdatingInternally = true;

      // Calculate cursor adjustment
      final oldPhrase = phraseEditingController.text;
      final newPhrase = manager.phrase;

      // Try to maintain cursor position
      int newCursorPosition = originalSelection.baseOffset;

      // If the phrase changed significantly, try to keep cursor near the end if it was near the end
      if (oldPhrase.length != newPhrase.length &&
          originalSelection.baseOffset >= oldPhrase.length - 1) {
        newCursorPosition = newPhrase.length;
      }

      // Update phrase controller
      phraseEditingController.value = TextEditingValue(
        text: newPhrase,
        selection: TextSelection.collapsed(offset: newCursorPosition),
      );

      _isUpdatingInternally = false;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create Content',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: FloatingActionButton.extended(
          onPressed: _submit,
          icon: const Icon(Icons.check_circle_outline),
          label: const Text(
            'Submit Content',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          backgroundColor: theme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: CustomScrollView(
          slivers: [
            // Header Section
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'Create Your Content',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Write your phrase and hashtags will be automatically extracted and synced',
                    style: TextStyle(fontSize: 14, color: theme.hintColor),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),

            // Phrase Input Section
            SliverToBoxAdapter(
              child: PhraseInputCard(
                theme: theme,
                isDarkMode: isDarkMode,
                manager: manager,
                phraseEditingController: phraseEditingController,
                phraseFocusNode: _phraseFocusNode,
              ),
            ),

            // Hashtags Input Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: HashtagsInputCard(
                  theme: theme,
                  isDarkMode: isDarkMode,
                  hashtagsEditingController: hashtagsEditingController,
                  hashtagsFocusNode: _hashtagsFocusNode,
                  manager: manager,
                ),
              ),
            ),

            // Preview Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 32),
                child: Text(
                  'Live Preview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ),

            // Preview Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 24),
                child: PreviewCard(
                  theme: theme,
                  isDarkMode: isDarkMode,
                  text: phraseEditingController.text,
                ),
              ),
            ),

            // Stats Section
            if (manager.extractedHashtags.isNotEmpty)
              SliverToBoxAdapter(
                child: StatsSection(
                  theme: theme,
                  manager: manager,
                  phraseEditingController: phraseEditingController,
                ),
              ),

            // Bottom Spacing
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  void _submit() async {
    final phrase = phraseEditingController.text;
    final hashtags = manager.extractedHashtags;

    if (phrase.isNotEmpty || hashtags.isNotEmpty) {
      log('Phrase: $phrase');
      log('Hashtags: $hashtags');

      // Delay slightly for the animation
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      context.pop((hashtags: hashtags, phrase: phrase));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in at least one field'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}
