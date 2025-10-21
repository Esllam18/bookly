import 'package:bloc/bloc.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/data/repo/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'similarbooks_state.dart';

class SimilarbooksCubit extends Cubit<SimilarbooksState> {
  SimilarbooksCubit(this.homeRepo) : super(SimilarbooksInitial());

  final HomeRepo homeRepo;
  void getSimilarBooks({required String category}) async {
    emit(SimilarbooksLoading());
    var reslt = await homeRepo.fetchSimilarBooks(category: category);
    reslt.fold((failure) {
      emit(SimilarbooksFailure(failure.errMessage));
    }, (books) {
      emit(
        SimilarbooksSuccess(books),
      );
    });
  }
}
