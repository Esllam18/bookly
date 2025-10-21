import 'package:bloc/bloc.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit(this.homeRepo) : super(FeaturedBooksInitial());
  final HomeRepo homeRepo;

  Future<void> getFeaturedBooks() async {
    emit(FeaturedBooksLoading());
    var reslt = await homeRepo.fetchFeaturedBooks();

    reslt.fold(
      (filure) {
        emit(FeaturedBooksFailure(filure.errMessage));
      },
      (books) {
        emit(FeaturedBooksLoaded(books));
      },
    );
  }
}
