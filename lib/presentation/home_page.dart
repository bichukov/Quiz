import 'package:flutter/material.dart';
import 'package:fp_1/app/navigation/routes/app_route.dart';
import 'package:fp_1/app/navigation/routes/app_routes.dart';
import 'package:fp_1/app/navigation/routes/home_route.dart';
import 'package:fp_1/generated/l10n.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  final HomeRoute route;
  const HomePage({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).main_screen), centerTitle: true),
      body: SafeArea(
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final widh = constraints.maxWidth;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    SizedBox(
                      width: widh,
                      child: ElevatedButton(
                        onPressed: () {
                        context.push(route.categories.routePath);
                        },
                        child: Text(S.of(context).start),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: widh,
                      child: ElevatedButton(
                        onPressed: () {
                         context.pushNamed(route.profile.routeName);
                        },
                        child: Text(S.of(context).profile),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: widh,
                      child: ElevatedButton(
                        onPressed: () {
                          AppProvider.of(context).authService.signOut();
                        },
                        child: Text(S.of(context).sign_out),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
