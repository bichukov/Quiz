import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fp_1/app/navigation/routes/categories_route.dart';
import 'package:fp_1/generated/l10n.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';
import 'package:go_router/go_router.dart';


class CategoriesPage extends StatefulWidget {
  final CategoriesRoute route;
  const CategoriesPage({required this.route, super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  CategoriesRoute get route => widget.route;


  @override
  Widget build(BuildContext context) {
    final appProvider = AppProvider.of(context);
    final quizService = appProvider.quizService;

    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).categories), centerTitle: true),
      body: SafeArea(
        child: FutureBuilder(
          future: quizService.fetchCategories(),
          builder: (context, snapshot) {
            final error = snapshot.error;
            final items = snapshot.data ?? List.empty();
            final status = snapshot.connectionState == ConnectionState.waiting;

            if (status) {
              return const Center(child: CircularProgressIndicator());
            } else if (error != null) {
              return Center(child: Text(error.toString()));
            }

            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(item.id.toString()),
                  subtitle: Text(item.name),
                  onTap: () {
                    final category = item.name ;
                    route.questions.push(GoRouter.of(context), category: category);
                  },

                );
              },
            );
          },
        ),
      ),
    );
  }
}
