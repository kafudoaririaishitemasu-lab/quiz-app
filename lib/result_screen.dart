import 'package:flutter/material.dart';
import 'package:quiz_app/topic_screen.dart';

class ResultScreen extends StatelessWidget {
  final List<bool> userAnswers;
  final int totalQuestions;

  ResultScreen({required this.userAnswers, required this.totalQuestions});

  @override
  Widget build(BuildContext context) {
    final correctAnswers = userAnswers.where((answer) => answer).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz Result',
          style: TextStyle(color: Colors.white),),
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.white,)),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'You answered $correctAnswers out of $totalQuestions correctly!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.teal
                ),
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TopicScreen()));
                },
                child: Text('Go Back',style: TextStyle(color: Colors.white),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}