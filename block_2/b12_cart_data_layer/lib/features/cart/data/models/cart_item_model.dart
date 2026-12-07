import '../../domain/entities/cart_item.dart';
class CartItemModel extends CartItem {
const CartItemModel({required super.id, required super.title, required super.price, super.quantity});
factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(id: json['id'] as int, title: json['title'] as String, price: (json['price'] as num).toDouble(), quantity: (json['quantity'] as int?) ?? 1);
factory CartItemModel.fromEntity(CartItem item) => CartItemModel(id: item.id, title: item.title, price: item.price, quantity: item.quantity);
Map<String, dynamic> toJson() => {'id': id, 'title': title, 'price': price, 'quantity': quantity};
}
