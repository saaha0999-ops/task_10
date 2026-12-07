class CartItem {
const CartItem({required this.id, required this.title, required this.price, this.quantity = 1});
final int id;
final String title;
final double price;
final int quantity;
double get total => price * quantity;
}
