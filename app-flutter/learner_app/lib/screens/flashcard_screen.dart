import 'package:flutter/material.dart';
import 'package:learner_app/services/api_service.dart';

class FlashcardScreen extends StatefulWidget {
  final int topicId;
  final String topicName;

  const FlashcardScreen({
    super.key,
    required this.topicId,
    required this.topicName,
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  bool showBack = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flashcards - ${widget.topicName}")),
      body: FutureBuilder(
        future: ApiService.fetchVocabByTopic(widget.topicId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final vocabList = snapshot.data ?? [];

          if (vocabList.isEmpty) {
            return const Center(child: Text("No words found"));
          }

          return PageView.builder(
            itemCount: vocabList.length,
            itemBuilder: (context, index) {
              final v = vocabList[index];
              return GestureDetector(
                onTap: () {
                  setState(() => showBack = !showBack);
                },
                child: Card(
                  margin: const EdgeInsets.all(24),
                  elevation: 8,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: showBack
                          // 🔹 Mặt sau
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  v['meaning'],
                                  style: const TextStyle(fontSize: 24),
                                ),
                                const SizedBox(height: 12),
                                if ((v['example'] ?? '').isNotEmpty)
                                  Text(v['example']),
                                const SizedBox(height: 12),
                                if ((v['image_url'] ?? '').isNotEmpty)
                                  Image.network(
                                    "http://192.168.1.185:8080${v['image_url']}",
                                    height: 120,
                                    errorBuilder: (c, e, s) =>
                                        const Text("Image not found"),
                                  ),
                              ],
                            )
                          // 🔹 Mặt trước
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  v['word'],
                                  style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                if ((v['part_of_speech'] ?? '').isNotEmpty)
                                  Text("(${v['part_of_speech']})"),
                                if ((v['phonetic'] ?? '').isNotEmpty)
                                  Text(
                                    "[${v['phonetic']}]",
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
              );
            },
          );
        },
      ),
    );
  }
}
