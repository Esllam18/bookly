import 'package:bookly_app/feaatures/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feaatures/home/presntation/view/widgets/best_seller_list_view_item.dart';
import 'package:flutter/material.dart';

class SearchResultListView extends StatelessWidget {
  final List<BookModel> books;
  const SearchResultListView({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: books.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: BestSellerListViewItem(bookModel: books[index]),
        );
      },
    );
  }
}









// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   List<ProductModel> allProducts = [];
//   List<ProductModel> filteredProducts = [];

//   @override
//   void initState() {
//     super.initState();
//     fetchProducts(); // تحميل المنتجات من API
//   }

//   void fetchProducts() async {
//     allProducts = await AllProductsServiceFromBreakfast().getAllProductsFromBreakfast();
//     setState(() {
//       filteredProducts = allProducts; // في البداية نعرض الكل
//     });
//   }

//   void search(String query) {
//     final results = allProducts.where((product) =>
//         product.name.toLowerCase().contains(query.toLowerCase())).toList();
//     setState(() {
//       filteredProducts = results;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: TextField(
//             onChanged: search,
//             decoration: InputDecoration(
//               hintText: "ابحث عن منتج...",
//               prefixIcon: Icon(Icons.search),
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             ),
//           ),
//         ),
//         Expanded(
//           child: filteredProducts.isEmpty
//               ? Center(child: Text("لا توجد نتائج"))
//               : GridView.builder(
//                   itemCount: filteredProducts.length,
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                   ),
//                   itemBuilder: (context, index) {
//                     return CardWidget(product: filteredProducts[index]);
//                   },
//                 ),
//         ),
//       ],
//     );
//   }
// }

