import 'package:brainworld/components/my_cachednetwork_image.dart';
import 'package:brainworld/components/utilities_widgets/mybottommodals.dart';
import 'package:brainworld/components/utilities_widgets/url_to_readable.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/books_model.dart';
import 'package:brainworld/models/cart_model.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:brainworld/services/order_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

class BookItem extends StatelessWidget {
  BookItem({super.key, required this.book, this.refreshBooks});
  final BookModel book;
  Function()? refreshBooks;
  CartService cartController = Get.put(CartService());

  @override
  Widget build(BuildContext context) {
    CartModel cartModel = CartModel(
        item_user_id: book.user_id!,
        item_id: book.id,
        title: book.title,
        price: book.price,
        imageUrl: book.bookCoverImageURL,
        itemType: 'book');
    return GestureDetector(
      onTap: () {
        bookDetailsBottomSheet(
                context: context,
                book: book,
                cartController: cartController,
                cartItem: cartModel)
            .then((value) => refreshBooks!());
      },
      onDoubleTap: () {},
      child: Container(
        // constraints: BoxConstraints(maxHeight: 120),
        height: 100,
        margin: EdgeInsets.all(5).copyWith(top: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: Colors.white,
            boxShadow: Constants.myBoxShadow),
        width: size(context).width * 0.34,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          MyCachedNetworkImage(
            imgUrl: book.bookCoverImageURL ??
                UrlToReadable.urlToReadableURL(book.bookURL!, '.png'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Constants.myText(book.title,
                    color: Colors.blue[900], type: 'Medium'),
                Constants.myText(
                  'By ' + book.author!,
                  color: textGreyColor,
                ),
                Constants.topMargin(5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₦${book.price}',
                      style: TextStyle(
                          color: Colors.blueGrey, fontWeight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () {
                        book.price == '0'
                            ? saveItem(book)
                            : cartController.addCourse(cartModel);
                      },
                      child: Icon(
                        book.price == '0'
                            ? IconlyBold.arrow_down
                            : Icons.add_shopping_cart,
                        color: myhomepageBlue,
                        size: 18,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ]),
      ),
    );
  }

  saveItem(BookModel bookModel) async {
    var res = await OrderService.saveItem(book.toJson(), 'book');
  }
}
