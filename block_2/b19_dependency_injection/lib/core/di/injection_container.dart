import 'package:get_it/get_it.dart';
import '../../services/product_service.dart';
import '../logging/app_logger.dart';
final GetIt sl = GetIt.instance;
Future<void> initDependencies() async {
sl.registerLazySingleton<AppLogger>(AppLogger.new);
sl.registerLazySingleton<ProductService>(() => ProductService(sl<AppLogger>()));
}
