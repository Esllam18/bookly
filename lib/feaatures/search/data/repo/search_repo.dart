import 'package:bookly_app/core/error/failure.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepo {
  Future<Either<Failure, List<BookModel>>> fetchSearchedBooks(String query);
}
