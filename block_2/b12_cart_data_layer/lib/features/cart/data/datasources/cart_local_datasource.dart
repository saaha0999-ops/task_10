import '../models/cart_item_model.dart';
class CartLocalDataSource {
final List<CartItemModel> _cache = <CartItemModel>[];
Future<List<CartItemModel>> read() async => List<CartItemModel>.unmodifiable(_cache);
Future<void> save(List<CartItemModel> items) async {
_cache
..clear()
..addAll(items);
}
}
