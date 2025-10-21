import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/presntation/manger/SimilarBooks/similarbooks_cubit.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/home_detailes_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsView extends StatefulWidget {
  const BookDetailsView({super.key, required this.bookModel});

  final BookModel bookModel;
  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView> {
  @override
  void initState() {
    BlocProvider.of<SimilarbooksCubit>(context).getSimilarBooks(
      category: widget.bookModel.volumeInfo.categories![0],
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: HomeDetailesBody(
          bookModel: widget.bookModel,
        ),
      ),
    );
  }
}
