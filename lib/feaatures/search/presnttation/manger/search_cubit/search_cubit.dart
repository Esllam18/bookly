import 'package:bloc/bloc.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/search/data/repo/search_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.searchRepo) : super(SearchInitial());

  final SearchRepo searchRepo;

  fetchSearchedBooks(String query) async {
    emit(SearchLoading());
    final response = await searchRepo.fetchSearchedBooks(query);
    response.fold((failure) {
      emit(SearchError(errormassage: failure.errMessage));
    }, (books) {
      emit(SearchLoaded(books: books));
    });
  }
}
