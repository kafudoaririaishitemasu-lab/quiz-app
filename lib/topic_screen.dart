import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_screen.dart';
import 'default_data.dart';
import 'models.dart';

class TopicScreen extends StatelessWidget {
  final List<Topic> topics = DefaultData.generateSampleData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text(
              'Daily Quizzes',
            style: TextStyle(
              color: Colors.white
            ),
          ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: topics.length,
        itemBuilder: (context, topicIndex) {
          final topic = topics[topicIndex];
          return QuizCard(
            title: topic.title,
            description: topic.description,
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => ListView(
                  children: topic.quizzes.map((quiz) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Card(
                        elevation: 4, // Adds a shadow to the card for visual effect
                        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16), // Adds spacing around the card
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QuizScreen(quiz: quiz),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16), // Adds padding inside the card
                            child: Text(
                              quiz.title,
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                color: Colors.teal
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class QuizCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const QuizCard({
    Key? key,
    required this.title,
    required this.description,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        elevation: 4,
        margin: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}