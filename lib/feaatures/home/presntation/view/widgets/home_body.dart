import 'package:bookly_app/core/utilze/styles.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/custom_app_bar.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/feature_list_view_item.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomAppBar(),
        FeaturedListViewItem(),
        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text(
            "Best Sellers",
            style: Styles.textStyle18,
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }
}
