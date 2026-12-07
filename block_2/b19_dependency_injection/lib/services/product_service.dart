import '../core/logging/app_logger.dart';
class ProductService {
ProductService(this.logger);
final AppLogger logger;
List<String> products() {
logger.info('Запрошен список товаров');
return const ['Наушники', 'Клавиатура', 'Мышь'];
}
}
