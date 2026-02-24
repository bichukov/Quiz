import 'package:flutter/material.dart';
import 'package:fp_1/domain/models/models.dart';
import 'package:fp_1/generated/l10n.dart';

import 'answer_button.dart';

class QuestionItem extends StatefulWidget {
  final int questionCount;
  final int index;
  final Question question;
  final void Function(bool) onAnswerQuestion;

  const QuestionItem({
    required this.questionCount,
    required this.index,
    required this.question,
    required this.onAnswerQuestion,
    super.key,
  });

  @override
  State<QuestionItem> createState() => _QuestionItemState();
}

class _QuestionItemState extends State<QuestionItem> {
Question get question => widget.question;

  bool _isSelected = false;

  void _onHandleAnswer(String answer, int indexAnswer) {
    if (_isSelected) return;

    final isCorrect = question.isCorrectAnswer(indexAnswer);
    setState(() {
      _isSelected = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      widget.onAnswerQuestion(isCorrect);
    });
  }
  @override
  Widget build(BuildContext context) {
    final questionText = question.questions ?? '';
    final filteredAnswers = question.filteredAnswers;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: Text(
            S.of(context).questins_number(widget.index, widget.questionCount),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: Text(questionText),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: ListView.separated(
            shrinkWrap: true,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredAnswers.length,
            itemBuilder: (context, index) {
              final answer = filteredAnswers[index];
              return AnswerButton(
                text: answer,
                isSelected: _isSelected,
                isCorrect: widget.question.isCorrectAnswer(index),
                onTap: () => _onHandleAnswer(answer, index),
              );
            },
          ),
        ),
      ],
    );
  }
}
