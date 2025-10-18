import 'package:flutter/material.dart';
import 'package:learner_app/screens/quiz_screen.dart';
import 'package:learner_app/services/api_service.dart';
import 'package:learner_app/widgets/flashcard.dart';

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
  int currentIndex = 0;

  void nextCard(int total) {
    setState(() {
      if (currentIndex < total - 1) {
        currentIndex++;
      } else {
        currentIndex = 0; // quay lại đầu nếu hết
      }
    });
  }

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

          final current = vocabList[currentIndex];

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Flashcard(
                  key: ValueKey(current['id']), // giúp mỗi thẻ nhớ state riêng
                  word: current['word'],
                  meaning: current['meaning'],
                  example: current['example'],
                  imageUrl: current['image_url'],
                  partOfSpeech: current['part_of_speech'],
                  phonetic: current['phonetic'],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "${currentIndex + 1} / ${vocabList.length}",
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => nextCard(vocabList.length),
                icon: const Icon(Icons.arrow_forward),
                label: const Text("Next"),
              ),
              const SizedBox(height: 24),

              // 🔹 Nút Start Quiz (chuyển qua màn QuizScreen)
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(
                      topicId: widget.topicId,
                      topicName: widget.topicName,
                    ),
                  ),
                ),
                child: const Text("Start Quiz"),
              ),

              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}
