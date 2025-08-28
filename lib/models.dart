class Option {
  String title;
  bool isRight;

  Option({required this.title, required this.isRight});
}

class Question {
  String title;
  List<Option> options;

  Question({required this.title, required this.options});
}

class Quiz {
  String title;
  String topic;
  List<Question> questions;

  Quiz({required this.title, required this.topic, required this.questions});
}

class Topic {
  String title;
  String description;
  List<Quiz> quizzes;

  Topic({required this.title, required this.description, required this.quizzes});
}
