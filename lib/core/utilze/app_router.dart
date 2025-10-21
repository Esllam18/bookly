import 'package:bookly_app/consts.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/presntation/view/home_detailes.dart';
import 'package:bookly_app/feaatures/home/presntation/view/home_view.dart';
import 'package:bookly_app/feaatures/search/presnttation/view/search_view.dart';
import 'package:bookly_app/feaatures/splash/presntation/view/splash_viwe.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashViwe(),
      ),
      GoRoute(
        path: kHomeScreenRouteName,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: kHomeDetailScreenRouteName,
        builder: (context, state) => BookDetailsView(
          bookModel: state.extra as BookModel,
        ),
      ),
      GoRoute(
        path: kSearchScreenRouteName,
        builder: (context, state) => const SearchView(),
      ),
    ],
  );
}
