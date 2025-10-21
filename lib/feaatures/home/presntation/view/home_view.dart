import 'package:bookly_app/feaatures/home/presntation/view/widgets/best_seller_list_view.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/home_body.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: HomeBody()),
          SliverFillRemaining(
            child: BestSellerListView(),
          )
        ],
      ),
    );
  }
}
