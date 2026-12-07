import 'package:flutter/material.dart';
/// Калькулятор стоимости заказа.
class PriceCalculator {
/// Создаёт калькулятор со ставкой налога [taxRate] от 0 до 1.
const PriceCalculator({required this.taxRate});
/// Ставка налога в долях единицы.
final double taxRate;
/// Возвращает сумму [net] вместе с налогом.
double withTax(double net) => net * (1 + taxRate);
}
/// Точка входа приложения.
void main() {
const calculator = PriceCalculator(taxRate: 0.2);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('Итого: ${calculator.withTax(1000)}')))));
}
