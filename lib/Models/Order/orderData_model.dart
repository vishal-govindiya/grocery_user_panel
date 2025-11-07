


import '../Adress/adress_model.dart';
import '../Cart/cart_model.dart';

class OrderData {
  List<Cart>? cartItems;
  double? totalAmount;
  Address? address;

  OrderData({this.cartItems, this.totalAmount, this.address});
}
