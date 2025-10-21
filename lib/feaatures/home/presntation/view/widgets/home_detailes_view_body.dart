import 'package:bookly_app/core/utilze/styles.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/books_action.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_book_detailes_app_bar.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_book_item.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_book_reting.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/similler_list_view_for_book_detailes.dart';
import 'package:flutter/material.dart';

class HomeDetailesBody extends StatelessWidget {
  const HomeDetailesBody({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CustomHomeDetailesAppBar(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.17),
                  child: CustomBookItem(
                    imageUrl: bookModel.volumeInfo.imageLinks?.thumbnail ?? "",
                  ),
                ),
                const SizedBox(
                  height: 43,
                ),
                Text(
                  textAlign: TextAlign.center,
                  bookModel.volumeInfo.title!,
                  style: Styles.textStyle30.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 6),
                Opacity(
                  opacity: 0.7,
                  child: Text(
                    bookModel.volumeInfo.authors![0],
                    style: Styles.textStyle18.copyWith(
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: BookReting(
                        rating: bookModel.volumeInfo.averageRating ?? 0,
                        count: bookModel.volumeInfo.ratingsCount ?? 0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 37,
                ),
                BooksAction(
                  bookModel: bookModel,
                ),
                const Expanded(
                  child: SizedBox(
                    height: 50,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "You Can also like ",
                    style: Styles.textStyle18.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                const SimillerListViewForBookDetailes(),
                const SizedBox(
                  height: 40,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
