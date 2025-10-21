import 'package:bookly_app/consts.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loader.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FeaturedListViewItem extends StatelessWidget {
  const FeaturedListViewItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksLoaded) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * .3,
            child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: state.books.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GestureDetector(
                      onTap: () {
                        GoRouter.of(context).push(kHomeDetailScreenRouteName);
                      },
                      child: GestureDetector(
                        onTap: () => GoRouter.of(context).push(
                          kHomeDetailScreenRouteName,
                          extra: state.books[index],
                        ),
                        child: CustomBookItem(
                          imageUrl: state.books[index].volumeInfo.imageLinks
                                  ?.thumbnail ??
                              '',
                        ),
                      ),
                    ),
                  );
                }),
          );
        } else if (state is FeaturedBooksFailure) {
          return CustomErrorWidget(
            errorMessage: state.errormessage,
            onRetry: () => _retryFetchingData(context),
          );
        } else {
          return const Center(
            child: ShimmerBestSellerItem(),
          );
        }
      },
    );
  }

  void _retryFetchingData(BuildContext context) {
    context.read<FeaturedBooksCubit>().getFeaturedBooks();
  }
}
