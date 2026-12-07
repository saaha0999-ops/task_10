import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';
import '../datasources/cart_remote_datasource.dart';
import '../models/cart_item_model.dart';
class CartRepositoryImpl implements CartRepository {
CartRepositoryImpl({required this.remote, required this.local});
final CartRemoteDataSource remote;
final CartLocalDataSource local;
@override
Future<List<CartItem>> getItems() async {
try {
final items = await remote.fetchCart();
await local.save(items);
return items;
} catch (_) {
return local.read();
}
}
@override
Future<void> addItem(CartItem item) async {
final current = await local.read();
await local.save([...current, CartItemModel.fromEntity(item)]);
}
}
