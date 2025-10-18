import 'package:flutter/material.dart';

class Flashcard extends StatefulWidget {
  final String word;
  final String meaning;
  final String? example;
  final String? imageUrl;
  final String? partOfSpeech;
  final String? phonetic;

  const Flashcard({
    super.key,
    required this.word,
    required this.meaning,
    this.example,
    this.imageUrl,
    this.partOfSpeech,
    this.phonetic,
  });

  @override
  State<Flashcard> createState() => _FlashcardState();
}

class _FlashcardState extends State<Flashcard> {
  bool showBack = false;

  void flip() => setState(() => showBack = !showBack);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: flip,
      child: Card(
        margin: const EdgeInsets.all(24),
        elevation: 8,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: showBack
                  ? Column(
                      key: const ValueKey('back'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.meaning,
                          style: const TextStyle(fontSize: 24),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        if ((widget.example ?? '').isNotEmpty)
                          Text(
                            widget.example!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        if ((widget.imageUrl ?? '').isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Image.network(
                              "http://192.168.1.185:8080${widget.imageUrl}",
                              height: 120,
                              errorBuilder: (c, e, s) =>
                                  const Text("Image not found"),
                            ),
                          ),
                      ],
                    )
                  : Column(
                      key: const ValueKey('front'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.word,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if ((widget.partOfSpeech ?? '').isNotEmpty)
                          Text("(${widget.partOfSpeech})"),
                        if ((widget.phonetic ?? '').isNotEmpty)
                          Text(
                            "[${widget.phonetic}]",
                            style: const TextStyle(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
