import '../models/cart_item_model.dart';
abstract class CartRemoteDataSource {
Future<List<CartItemModel>> fetchCart();
}
class FakeCartRemoteDataSource implements CartRemoteDataSource {
@override
Future<List<CartItemModel>> fetchCart() async {
await Future<void>.delayed(const Duration(milliseconds: 200));
return const [CartItemModel(id: 1, title: 'Наушники', price: 4990), CartItemModel(id: 2, title: 'Мышь', price: 1290, quantity: 2)];
}
}
