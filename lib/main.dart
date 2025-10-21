import 'package:bookly_app/consts.dart';
import 'package:bookly_app/core/utilze/app_router.dart';
import 'package:bookly_app/core/utilze/service_locator.dart';
import 'package:bookly_app/feaatures/home/data/repo/home_repo_implement.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/SimilarBooks/similarbooks_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/newset_books_cubit/newset_books_cubit.dart';
import 'package:bookly_app/feaatures/search/data/repo/search_repo_impl.dart';
import 'package:bookly_app/feaatures/search/presnttation/manger/search_cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setupServiceLocator();

  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FeaturedBooksCubit(
            getIt.get<HomeRepoImplement>(),
          )..getFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) => NewsetBooksCubit(
            getIt.get<HomeRepoImplement>(),
          )..getNewsetBooks(),
        ),
        BlocProvider(
            create: (context) => SimilarbooksCubit(
                  getIt.get<HomeRepoImplement>(),
                )),
        BlocProvider(
            create: (context) => SearchCubit(
                  getIt.get<SearchRepoImpl>(),
                )),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
          textTheme:
              GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
