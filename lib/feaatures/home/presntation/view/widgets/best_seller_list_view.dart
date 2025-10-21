import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loader.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/newset_books_cubit/newset_books_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/best_seller_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsetBooksCubit, NewsetBooksState>(
      builder: (context, state) {
        if (state is NewsetBooksLoaded) {
          return ListView.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: BestSellerListViewItem(
                bookModel: state.books[index],
              ),
            ),
          );
        } else if (state is NewsetBooksFailure) {
          return CustomErrorWidget(
            errorMessage: state.errorMessage,
            onRetry: () => _retryFetchingData(context),
          );
        } else {
          return const ShimmerBestSellerItem();
        }
      },
    );
  }

  void _retryFetchingData(BuildContext context) {
    context.read<NewsetBooksCubit>().getNewsetBooks();
  }
}
