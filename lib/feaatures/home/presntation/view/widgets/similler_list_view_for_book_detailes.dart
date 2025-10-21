import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/SimilarBooks/similarbooks_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimillerListViewForBookDetailes extends StatelessWidget {
  const SimillerListViewForBookDetailes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarbooksCubit, SimilarbooksState>(
      builder: (context, state) {
        if (state is SimilarbooksSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.2,
            child: ListView.builder(
                itemCount: state.books.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: CustomBookItem(
                      imageUrl:
                          state.books[index].volumeInfo.imageLinks?.thumbnail ??
                              "",
                    ),
                  );
                }),
          );
        } else if (state is SimilarbooksFailure) {
          return Center(
            child: CustomErrorWidget(
              errorMessage: state.errormessage,
              onRetry: () {},
            ),
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
