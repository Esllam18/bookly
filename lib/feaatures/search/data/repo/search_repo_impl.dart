import 'package:bookly_app/core/error/failure.dart';
import 'package:bookly_app/core/utilze/api_service.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/search/data/repo/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImpl implements SearchRepo {
  final ApiService apiService;
  SearchRepoImpl(this.apiService);

  @override
  Future<Either<Failure, List<BookModel>>> fetchSearchedBooks(
      String query) async {
    try {
      final data = await apiService.get(
        endPoint: 'volumes?q=$query&maxResults=10',
      );
      List<BookModel> books = [];
      for (var item in data['items']) {
        books.add(BookModel.fromJson(item));
      }
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
