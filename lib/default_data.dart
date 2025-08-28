import 'models.dart';

class DefaultData{
  static List<Topic> generateSampleData() {
    return [
      Topic(
        title: 'Fronted Development',
        description: 'Frontend Development flutter Framework',
        quizzes: [
          Quiz(
            title: 'Mobile Development',
            topic: 'Dart',
            questions: [
              Question(
                  title: 'What is dart',
                  options: [
                    Option(title: 'Programming Language', isRight: true),
                    Option(title: 'Framework', isRight: false),
                    Option(title: 'Hyper Language', isRight: false),
                    Option(title: 'ALl of these', isRight: false),
                  ]
              ),
              Question(
                  title: 'What is Flutter',
                  options: [
                    Option(title: 'Programming Language', isRight: true),
                    Option(title: 'Framework', isRight: false),
                    Option(title: 'Hyper Language', isRight: false),
                    Option(title: 'ALl of these', isRight: false),
                  ]
              ),
              Question(
                  title: 'What is Widget',
                  options: [
                    Option(title: 'Keyword', isRight: true),
                    Option(title: 'class', isRight: false),
                    Option(title: 'Nothing', isRight: false),
                    Option(title: 'both a and b', isRight: false),
                  ]
              ),
              Question(
                  title: 'What is use of Center Widget',
                  options: [
                    Option(title: 'For Text center', isRight: true),
                    Option(title: 'For Container center', isRight: false),
                    Option(title: 'For align', isRight: false),
                    Option(title: 'ALl of these', isRight: false),
                  ]
              ),
              Question(
                  title: 'Which Widget use for Align Object',
                  options: [
                    Option(title: 'Center', isRight: true),
                    Option(title: 'Expanded', isRight: false),
                    Option(title: 'Align', isRight: false),
                    Option(title: 'Spacer', isRight: false),
                  ]
              ),
            ]
          ),
          Quiz(
            title: 'Website Development',
            topic: 'Html, CSS, JS',
              questions: [
                Question(
                    title: 'What is vh vw',
                    options: [
                      Option(title: 'unit ', isRight: true),
                      Option(title: 'Framework', isRight: false),
                      Option(title: 'Hyper Language', isRight: false),
                      Option(title: 'ALl of these', isRight: false),
                    ]
                ),
                Question(
                    title: 'What is HTML',
                    options: [
                      Option(title: 'Programming Language', isRight: true),
                      Option(title: 'Framework', isRight: false),
                      Option(title: 'Hyper Language', isRight: false),
                      Option(title: 'ALl of these', isRight: false),
                    ]
                ),
                Question(
                    title: 'What is CSS',
                    options: [
                      Option(title: 'Keyword', isRight: true),
                      Option(title: 'class', isRight: false),
                      Option(title: 'Nothing', isRight: false),
                      Option(title: 'both a and b', isRight: false),
                    ]
                ),
                Question(
                    title: 'What is JS',
                    options: [
                      Option(title: 'Programming language', isRight: true),
                      Option(title: 'Framework', isRight: false),
                      Option(title: 'Style Sheet', isRight: false),
                      Option(title: 'ALl of these', isRight: false),
                    ]
                ),
                Question(
                    title: 'Which Widget use for Align Object',
                    options: [
                      Option(title: 'Center', isRight: true),
                      Option(title: 'Expanded', isRight: false),
                      Option(title: 'Align', isRight: false),
                      Option(title: 'Spacer', isRight: false),
                    ]
                ),
              ]
          ),
        ],
      ),
      Topic(
        title: 'Backend Development',
        description: 'Backend Development SpringBoot Framework MongoDB',
        quizzes: [
          Quiz(
            title: 'Spring boot',
            topic: 'History',
            questions: List.generate(5, (index) {
              return Question(
                title: 'What is Question $index in Ancient History?',
                options: [
                  Option(title: 'Option 1', isRight: index == 0),
                  Option(title: 'Option 2', isRight: index == 1),
                  Option(title: 'Option 3', isRight: index == 2),
                  Option(title: 'Option 4', isRight: index == 3),
                ],
              );
            }),
          ),
          Quiz(
            title: 'Mongo DB',
            topic: 'History',
            questions: List.generate(5, (index) {
              return Question(
                title: 'What is Question $index in Modern History?',
                options: [
                  Option(title: 'Option 1', isRight: index == 0),
                  Option(title: 'Option 2', isRight: index == 1),
                  Option(title: 'Option 3', isRight: index == 2),
                  Option(title: 'Option 4', isRight: index == 3),
                ],
              );
            }),
          ),
        ],
      ),
    ];
  }
}
