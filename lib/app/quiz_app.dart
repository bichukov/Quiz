import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fp_1/domain/auth_service.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';
import 'package:go_router/go_router.dart';
import '../domain/quiz_service.dart';
import '../generated/l10n.dart';

class QuizApp extends StatefulWidget {
  final GoRouter router;
  final AuthService authService;

  final QuizService quizService;

  const QuizApp({required this.router, required this.quizService, required this.authService, super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  final _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  void _showSnackBarMessage(String message) {
    final currentState = _scaffoldMessengerKey.currentState;
    if (currentState == null) return;
    final snackBar = SnackBar(content: Text(message));
    currentState.showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return AppProvider(
      quizService: widget.quizService,
      authService: widget.authService,
      snackBarDispatcher: _showSnackBarMessage,
      child: MaterialApp.router(
        scaffoldMessengerKey: _scaffoldMessengerKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
          useMaterial3: true,
          textTheme: const TextTheme(
            titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
        title: 'Flutter Demo',
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        routerConfig: widget.router,
      ),
    );
  }
}
