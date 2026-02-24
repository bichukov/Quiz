import 'package:flutter/material.dart';
import 'package:fp_1/domain/models/models.dart';
import 'package:collection/collection.dart';
import 'package:fp_1/presentation/widgets/question_item.dart';

class QuestionsWidget extends StatefulWidget {
  final List<Question> questions;
  final void Function(int) onQuizFinishedHandler;

  const QuestionsWidget({
    required this.onQuizFinishedHandler,
    required this.questions,
    super.key,
  });

  @override
  State<QuestionsWidget> createState() => _QuestionsWidgetState();
}

class _QuestionsWidgetState extends State<QuestionsWidget>
    with SingleTickerProviderStateMixin {
  late final  _tabController = TabController(
    length: widget.questions.length,
    vsync: this,
  );

  int _countCorrectAnswers = 0;
  int _countIncorrectAnswers = 0;

  void _onAnswerQuestion(bool value) {
    final countAnswers = widget.questions.length;
    final index = _tabController.index;
    final newIndex = index + 1;

    if (value) {
      _countCorrectAnswers++;
    } else {
      _countIncorrectAnswers++;
    }

    if (newIndex < countAnswers) {
      _tabController.animateTo(newIndex);
    } else {
      widget.onQuizFinishedHandler(_countCorrectAnswers);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      physics: const NeverScrollableScrollPhysics(),
      controller: _tabController,
      children: widget.questions.mapIndexed((index, e) {
        return QuestionItem(
          question: e,
          questionCount: widget.questions.length,
          onAnswerQuestion: _onAnswerQuestion,
          index: index,
        );
      }).toList(),
    );
  }
}
