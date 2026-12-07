import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';
class AddToCart {
const AddToCart(this.repository);
final CartRepository repository;
Future<void> call(CartItem item) {
if (item.quantity <= 0) throw ArgumentError('Количество должно быть положительным');
return repository.addItem(item);
}
}
