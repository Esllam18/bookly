import 'package:bookly_app/core/utilze/styles.dart';
import 'package:bookly_app/feaatures/search/presnttation/manger/search_cubit/search_cubit.dart';
import 'package:bookly_app/feaatures/search/presnttation/view/widgets/custom_search_text_field.dart';
import 'package:bookly_app/feaatures/search/presnttation/view/widgets/search_result_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSearchTextField(
          onSubmitted: (query) {
            BlocProvider.of<SearchCubit>(context).fetchSearchedBooks(query);
          },
        ),
        const Padding(
          padding: EdgeInsets.only(left: 30, top: 20),
          child: Text("Search Results", style: Styles.textStyle18),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              if (state is SearchLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is SearchLoaded) {
                return SearchResultListView(books: state.books);
              } else if (state is SearchError) {
                return Center(child: Text(state.errormassage));
              } else {
                return const SizedBox();
              }
            },
          ),
        ),
      ],
    );
  }
}
