import 'package:flutter_test/flutter_test.dart';
double cartTotal(List<double> prices) => prices.fold<double>(0, (sum, price) => sum + price);
void main() {
test('cartTotal складывает цены', () {
expect(cartTotal([100, 50.5, 49.5]), 200);
});
test('пустая корзина даёт ноль', () {
expect(cartTotal([]), 0);
});
}
