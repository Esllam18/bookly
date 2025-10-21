import 'package:bloc/bloc.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'newset_books_state.dart';

class NewsetBooksCubit extends Cubit<NewsetBooksState> {
  NewsetBooksCubit(this.homeRepo) : super(NewsetBooksInitial());
  final HomeRepo homeRepo;
  void getNewsetBooks() async {
    emit(NewsetBooksLoading());
    var reslt = await homeRepo.fetchNewsetBooks();
    reslt.fold(
      (failure) {
        emit(NewsetBooksFailure(errorMessage: failure.errMessage));
      },
      (books) {
        emit(
          NewsetBooksLoaded(books: books),
        );
      },
    );
  }
}
