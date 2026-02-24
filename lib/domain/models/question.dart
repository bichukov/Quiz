part of 'models.dart';

@freezed
abstract class Question with _$Question {

  List<String?> get answerList => [
    answer?.answerA,
    answer?.answerB,
    answer?.answerC,
    answer?.answerD,
    answer?.answerE,
    answer?.answerF,
  ];

  List<String?> get correctAnswersList => [
    correctAnswer?.answerACorrect,
    correctAnswer?.answerBCorrect,
    correctAnswer?.answerCCorrect,
    correctAnswer?.answerDCorrect,
    correctAnswer?.answerECorrect,
    correctAnswer?.answerFCorrect,
  ];

  List<String> get filteredAnswers => answerList.nonNulls.toList() ;

  List<String> get filteredCorrectAnswers =>
      correctAnswersList.nonNulls.toList() ;

  bool isCorrectAnswer(int answerIndex) {
    final result =
        filteredCorrectAnswers.elementAtOrNull(answerIndex) == "true";
    return result;
  }
  const Question._();

  const factory Question({
    required int? id,
    required String? questions,
    required String? descriptions,
    required Answer? answer,
    @JsonKey(name: 'multiple_correct_answer')
    required String? multipleCorrectAnswer,
    @JsonKey(name: 'correct_answer') required CorrectAnswer? correctAnswer,
    required String? explanation,
    required String? category,
    required String? difficulty,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}
