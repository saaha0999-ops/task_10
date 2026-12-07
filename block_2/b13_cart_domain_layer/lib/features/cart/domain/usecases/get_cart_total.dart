import '../repositories/cart_repository.dart';
class GetCartTotal {
const GetCartTotal(this.repository);
final CartRepository repository;
Future<double> call() async {
final items = await repository.getItems();
return items.fold<double>(0, (sum, item) => sum + item.total);
}
}
