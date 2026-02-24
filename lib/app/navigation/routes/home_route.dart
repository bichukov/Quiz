import 'package:fp_1/app/navigation/routes/app_route.dart';
import 'package:fp_1/app/navigation/routes/categories_route.dart';
import 'package:fp_1/app/navigation/routes/profile_route.dart';

class HomeRoute extends AppRoute {
  static const _routeName = 'home';
  static const _routePath = '/home';

  late final profile = ProfileRoute.child(
    rootRouteName: routeName,
    rootRoutePath: routePath,
  );
  late final categories = CategoriesRoute.child(
      rootRouteName: routeName,
      rootRoutePath: routePath);

  // const HomeRoute._() : super(routeName: _routeName, routePath: _routePath);

  HomeRoute() : super(routeName: _routeName, routePath: _routePath);
}
