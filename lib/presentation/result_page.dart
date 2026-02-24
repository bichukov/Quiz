import 'package:flutter/material.dart';
import 'package:fp_1/app/navigation/routes/home_route.dart';
import 'package:go_router/go_router.dart';

class ResultPage extends StatelessWidget {
  final HomeRoute homeRoute;
  final String category;
  final int countCorrectAnswers;

  const ResultPage({
    required this.category,
    required this.homeRoute,
    required this.countCorrectAnswers,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Результат'), centerTitle: true),
      body: SafeArea(child: Center(child: Column(
children: [
  Text('Категория' ,style: const TextStyle(fontSize: 20, fontWeight:FontWeight.w500)),
  const SizedBox(height: 8),
  Text('Количество верных ответов' ),
  Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: ElevatedButton(
      onPressed:(){
        context.go(homeRoute.routePath);

      },
      child: Text('Вернуться назад'),
    ),
  ),
  // Padding(
  //   padding: const EdgeInsets.symmetric(vertical: 8.0),
  //   child: ElevatedButton(
  //     onPressed: _saveResult,
  //     child: Text(S.of(context).save),
  //   ),
  // ),
],
      ),)),
    );
  }
}
