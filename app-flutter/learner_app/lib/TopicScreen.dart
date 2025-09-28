import 'package:flutter/material.dart';
import 'package:learner_app/screens/flashcard_screen.dart';
import 'package:learner_app/services/api_service.dart';

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Topics")),
      body: FutureBuilder(
        future: ApiService.fetchTopics(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final topics = snapshot.data ?? [];
          return ListView.builder(
            itemCount: topics.length,
            itemBuilder: (context, index) {
              final t = topics[index];
              return ListTile(
                title: Text(t['name']),
                subtitle: Text("Level: ${t['level']}"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FlashcardScreen(
                        topicId: t['id'],
                        topicName: t['name'],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
