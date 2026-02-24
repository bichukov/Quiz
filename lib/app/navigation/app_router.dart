import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fp_1/app/navigation/routes/app_routes.dart';
import 'package:fp_1/domain/auth_service.dart';
import 'package:fp_1/presentation/home_page.dart';
import 'package:fp_1/presentation/login_page.dart';
import 'package:fp_1/presentation/profile_page.dart';
import 'package:fp_1/presentation/questions_page.dart';
import 'package:fp_1/presentation/register_page.dart';
import 'package:fp_1/presentation/result_page.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/categories_page.dart';

GoRouter createRouter({required AuthService authServices}) {
  final appRoutes = AppRoutes();
  return GoRouter(
    initialLocation: appRoutes.login.routePath,
    refreshListenable: GoRouterRefreshStream(authServices.authStatusChanged),
    redirect: (context, state) {
      final isAuthenticated = authServices.isAuthenticated;
      final fullPath = state.uri.path;
      final isAuthPath = fullPath.startsWith(appRoutes.login.routePath);

      if (!isAuthPath && !isAuthenticated) {
        return appRoutes.login.routePath;
      } else if (isAuthPath && isAuthenticated) {
        return appRoutes.home.routePath;
      }

      return null;
    },
    routes: [
      GoRoute(
        name: appRoutes.login.routeName,
        path: appRoutes.login.routePath,
        builder: (context, state) {
          return LoginPage(route: appRoutes.login);
        },
        routes: [
          GoRoute(
            name: appRoutes.login.registerRoute.routeName,
            path: appRoutes.login.registerRoute.routePath,
            builder: (context, state) {
              return const RegisterPage();
            },
          ),
        ],
      ),
      GoRoute(
        name: appRoutes.home.routeName,
        path: appRoutes.home.routePath,
        builder: (context, state) {
          return HomePage(route: appRoutes.home);
        },
        routes: [
          GoRoute(
            name: appRoutes.home.profile.routeName,
            path: appRoutes.home.profile.routePath,
            builder: (context, state) {
              return const ProfilePage();
            },
          ),
          GoRoute(
            name: appRoutes.home.categories.routeName,
            path: appRoutes.home.categories.relativePath,
            builder: (context, state) {
              return CategoriesPage(route: appRoutes.home.categories);
            },
            routes: [
              GoRoute(
                name: appRoutes.home.categories.questions.routeName,
                path: appRoutes.home.categories.questions.relativePath,
                builder: (context, state) {
                  final arguments = appRoutes.home.categories.questions
                      .widthQuestionsArguments(state.uri.queryParameters);
                  return QuestionsPage(category: arguments.category);
                },
                routes: [
                  GoRoute(
                    name: appRoutes.home.categories.questions.result.routeName,
                    path: appRoutes.home.categories.questions.result.relativePath,
                    builder: (context, state) {
                      final arguments = appRoutes.home.categories.questions
                          .result.widthResultArguments(state.uri.queryParameters);
                        return  ResultPage(
                          category: arguments.category,
                          countCorrectAnswers: arguments.countCorrectAnswers,
                            homeRoute:appRoutes.home,

                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
