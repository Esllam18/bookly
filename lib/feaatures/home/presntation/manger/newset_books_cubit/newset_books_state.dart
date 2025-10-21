part of 'newset_books_cubit.dart';

@immutable
sealed class NewsetBooksState {}

final class NewsetBooksInitial extends NewsetBooksState {}

final class NewsetBooksLoaded extends NewsetBooksState {
  final List<BookModel> books;

  NewsetBooksLoaded({required this.books});
}

final class NewsetBooksLoading extends NewsetBooksState {}

final class NewsetBooksFailure extends NewsetBooksState {
  final String errorMessage;

  NewsetBooksFailure({required this.errorMessage});
}
