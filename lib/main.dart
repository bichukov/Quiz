import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fp_1/app/navigation/app_router.dart';
import 'package:fp_1/domain/auth_service.dart';
import 'package:fp_1/domain/quiz_service.dart';
import 'package:fp_1/firebase_options.dart';
import 'app/quiz_app.dart';

Dio _createDio() {
  final options = BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    baseUrl: 'https://quizapi.io/api',
    queryParameters: {'apiKey': "eZpNVqRmubkTJfYLXG48PBFiByfElce2IYwGQtdr"},
  );

  return Dio(options);
}

final _dio = _createDio();
final _quizService = QuizServiceImpl(dio: _dio);
final _authService = AuthServiceImpl(firebaseAuth: FirebaseAuth.instance);
final _router = createRouter(authServices: _authService);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(QuizApp(router: _router, authService: _authService, quizService: _quizService,));
}
