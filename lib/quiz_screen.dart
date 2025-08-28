import 'dart:async';

import 'package:flutter/material.dart';
import 'package:quiz_app/result_screen.dart';
import 'models.dart';

class QuizScreen extends StatefulWidget {
  final Quiz quiz;

  QuizScreen({required this.quiz});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  List<bool> userAnswers = []; // Stores whether the user selected the correct answer
  Timer? _timer;
  int remainingTime = 15; // Time limit for each question in seconds

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingTime > 0) {
          remainingTime--;
        } else {
          _timer?.cancel();
          handleTimeUp();
        }
      });
    });
  }

  void handleTimeUp() {
    // Mark current question as incorrect and move to the next
    if (userAnswers.length <= currentQuestionIndex) {
      userAnswers.add(false);
    }

    if (currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        startTimer();
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            userAnswers: userAnswers,
            totalQuestions: widget.quiz.questions.length,
          ),
        ),
      );
    }
  }

  void skipQuestion() {
    if (userAnswers.length <= currentQuestionIndex) {
      userAnswers.add(false); // Mark skipped question as incorrect
    }

    if (currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        startTimer();
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            userAnswers: userAnswers,
            totalQuestions: widget.quiz.questions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.quiz.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.quiz.title,
          style: const TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Timer Display
              Text(
                'Time Remaining: $remainingTime seconds',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: remainingTime < 10
                    ? Colors.red
                        :Colors.green
                ),
              ),
              SizedBox(height: 20),
              // Question Number
              Text(
                'Question ${currentQuestionIndex + 1}/${widget.quiz.questions.length}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Card(
                elevation: 1,
                margin: EdgeInsets.all(8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    question.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 30),
              ...question.options.map((option) {
                final isSelected = userAnswers.length > currentQuestionIndex &&
                    userAnswers[currentQuestionIndex] == option.isRight;
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(16),
                      backgroundColor: isSelected
                          ? (option.isRight ? Colors.green : Colors.red)
                          : Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (userAnswers.length <= currentQuestionIndex) {
                        setState(() {
                          userAnswers.add(option.isRight);
                          _timer?.cancel();
                        });
                      }

                      Future.delayed(Duration(milliseconds: 500), () {
                        if (currentQuestionIndex < widget.quiz.questions.length - 1) {
                          setState(() {
                            currentQuestionIndex++;
                            startTimer();
                          });
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ResultScreen(
                                userAnswers: userAnswers,
                                totalQuestions: widget.quiz.questions.length,
                              ),
                            ),
                          );
                        }
                      });
                    },
                    child: Text(option.title, style: TextStyle(fontSize: 16)),
                  ),
                );
              }).toList(),

              SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(16),
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: skipQuestion,
                  child: Text('Skip', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


