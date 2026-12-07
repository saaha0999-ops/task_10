String greet(String name) => 'Привет, $name!';
class PriceFormatter {
const PriceFormatter._();
static String rub(double value) => '${value.toStringAsFixed(2)} ₽';
}
