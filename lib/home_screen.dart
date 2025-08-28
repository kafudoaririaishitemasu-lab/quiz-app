// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
//
// void main() {
//   runApp(AdvancedQuizApp());
// }
//
// class AdvancedQuizApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: QuizHomePage(),
//     );
//   }
// }
//
// class QuizHomePage extends StatefulWidget {
//   @override
//   _QuizHomePageState createState() => _QuizHomePageState();
// }
//
// class _QuizHomePageState extends State<QuizHomePage> {
//   final List<Map<String, Object>> _questions = [
//     {
//       'question': 'What is the capital of France?',
//       'answers': ['Berlin', 'Madrid', 'Paris', 'Rome'],
//       'correctAnswer': 'Paris',
//     },
//     {
//       'question': 'Which programming language is used for Flutter?',
//       'answers': ['Python', 'Dart', 'JavaScript', 'C++'],
//       'correctAnswer': 'Dart',
//     },
//     {
//       'question': 'What is the largest planet in our Solar System?',
//       'answers': ['Earth', 'Mars', 'Jupiter', 'Venus'],
//       'correctAnswer': 'Jupiter',
//     },
//   ];
//
//   int _currentQuestionIndex = 0;
//   int _score = 0;
//   bool _isAnswerSelected = false;
//   bool _showCorrectAnswer = false;
//
//   void _selectAnswer(String answer) {
//     if (!_isAnswerSelected) {
//       setState(() {
//         _isAnswerSelected = true;
//         _showCorrectAnswer = true;
//
//         if (answer == _questions[_currentQuestionIndex]['correctAnswer']) {
//           _score++;
//         }
//
//         // Delay before moving to the next question
//         Future.delayed(Duration(seconds: 2), () {
//           setState(() {
//             _currentQuestionIndex++;
//             _isAnswerSelected = false;
//             _showCorrectAnswer = false;
//           });
//         });
//       });
//     }
//   }
//
//   void _restartQuiz() {
//     setState(() {
//       _currentQuestionIndex = 0;
//       _score = 0;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Lottie Animation Header
//             if (_currentQuestionIndex < _questions.length)
//               Lottie.asset(
//                 'assets/lottie/Animation - 1734003041776.json',
//                 width: 200,
//                 height: 200,
//               ),
//             if (_currentQuestionIndex >= _questions.length)
//               Lottie.asset(
//                 'assets/lottie/Animation - 1734003041776.json',
//                 width: 200,
//                 height: 200,
//               ),
//
//             // Progress Bar
//             LinearProgressIndicator(
//               value: _currentQuestionIndex / _questions.length,
//               backgroundColor: Colors.grey[300],
//               color: Colors.blue,
//             ),
//             const SizedBox(height: 20),
//
//             // Main Quiz Area
//             Expanded(
//               child: _currentQuestionIndex < _questions.length
//                   ? QuizCard(
//                 question: _questions[_currentQuestionIndex]['question']
//                 as String,
//                 answers: _questions[_currentQuestionIndex]['answers']
//                 as List<String>,
//                 correctAnswer: _questions[_currentQuestionIndex]
//                 ['correctAnswer'] as String,
//                 selectAnswer: _selectAnswer,
//                 showCorrectAnswer: _showCorrectAnswer,
//                 isAnswerSelected: _isAnswerSelected,
//               )
//                   : ResultScreen(score: _score, totalQuestions: _questions.length, restartQuiz: _restartQuiz),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class QuizCard extends StatelessWidget {
//   final String question;
//   final List<String> answers;
//   final String correctAnswer;
//   final Function(String) selectAnswer;
//   final bool showCorrectAnswer;
//   final bool isAnswerSelected;
//
//   const QuizCard({
//     required this.question,
//     required this.answers,
//     required this.correctAnswer,
//     required this.selectAnswer,
//     required this.showCorrectAnswer,
//     required this.isAnswerSelected,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         children: [
//           Text(
//             question,
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),
//           ...answers.map((answer) {
//             return GestureDetector(
//               onTap: () => selectAnswer(answer),
//               child: Card(
//                 color: isAnswerSelected
//                     ? (answer == correctAnswer
//                     ? Colors.green
//                     : Colors.red)
//                     : Colors.white,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Text(
//                     answer,
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
// }
//
// class ResultScreen extends StatelessWidget {
//   final int score;
//   final int totalQuestions;
//   final Function restartQuiz;
//
//   const ResultScreen({
//     required this.score,
//     required this.totalQuestions,
//     required this.restartQuiz,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             "Your Score: $score / $totalQuestions",
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () => restartQuiz(),
//             style: ElevatedButton.styleFrom(
//             ),
//             child: Text("Restart Quiz"),
//           ),
//         ],
//       ),
//     );
//   }
// }
