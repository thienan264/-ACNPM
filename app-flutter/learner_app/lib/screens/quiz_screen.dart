import 'package:flutter/material.dart';
import 'package:learner_app/services/api_service.dart';

class QuizScreen extends StatefulWidget {
  final int topicId;
  final String topicName;
  const QuizScreen({super.key, required this.topicId, required this.topicName});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Map<String, dynamic>> questions = [];
  int current = 0;
  int score = 0;
  bool answered = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    final data = await ApiService.fetchQuiz(widget.topicId);
    setState(() => questions = data);
  }

  void _answer(String choice) {
    if (answered) return;
    setState(() {
      answered = true;
      if (choice == questions[current]['meaning']) score++;
    });
  }

  void _next() {
    if (current < questions.length - 1) {
      setState(() {
        current++;
        answered = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() async {
    await ApiService.submitQuiz(widget.topicId, score, questions);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Kết quả"),
        content: Text("Bạn đúng $score/${questions.length}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final q = questions[current];
    return Scaffold(
      appBar: AppBar(title: Text("Quiz - ${widget.topicName}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Câu ${current + 1}/${questions.length}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Text(
              q['word'],
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ...q['options'].map<Widget>(
              (opt) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (opt == q['meaning']
                              ? Colors.green
                              : Colors.redAccent)
                        : null,
                  ),
                  onPressed: () => _answer(opt),
                  child: Text(opt),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _next,
              child: Text(current < questions.length - 1 ? "Next" : "Finish"),
            ),
          ],
        ),
      ),
    );
  }
}
