// ✅ search_state.dart
part of 'search_cubit.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<BookModel> books;
  const SearchLoaded({required this.books});

  @override
  List<Object> get props => [books];
}

class SearchError extends SearchState {
  final String errormassage;
  const SearchError({required this.errormassage});

  @override
  List<Object> get props => [errormassage];
}
