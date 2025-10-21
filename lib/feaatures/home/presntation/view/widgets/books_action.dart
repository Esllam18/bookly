import 'package:bookly_app/core/widgets/custom_botton.dart';
import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksAction extends StatelessWidget {
  const BooksAction({
    super.key,
    required this.bookModel,
  });
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    final Uri _url = Uri.parse(bookModel.volumeInfo.previewLink!);
    void _launchUrl() async {
      if (await canLaunchUrl(_url)) {
        await launchUrl(_url);
      } else {
        throw 'Could not launch $_url';
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      child: Row(
        children: [
          const Expanded(
            child: CustomButton(
              backgroundColor: Colors.white,
              textColor: Colors.black,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.0),
                topLeft: Radius.circular(16.0),
              ),
              text: "Free	",
            ),
          ),
          Expanded(
            child: CustomButton(
              onPressed: () {
                _launchUrl();
              },
              backgroundColor: Color(0xffEF8262),
              textColor: Colors.black,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16.0),
                bottomRight: Radius.circular(16.0),
              ),
              text: "Preview",
            ),
          ),
        ],
      ),
    );
  }
}
