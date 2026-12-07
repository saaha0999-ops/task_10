import 'dart:io';
import 'package:image/image.dart' as img;
void main(List<String> args) {
final source = args.isNotEmpty ? args[0] : 'assets/icons/app_icon.png';
final target = args.length > 1 ? args[1] : 'assets/icons/app_icon_dev.png';
final decoded = img.decodePng(File(source).readAsBytesSync());
if (decoded == null) {
stderr.writeln('Не удалось прочитать $source');
exit(1);
}
final height = decoded.height ~/ 5;
final top = decoded.height - height;
img.fillRect(decoded, x1: 0, y1: top, x2: decoded.width, y2: decoded.height, color: img.ColorRgb8(220, 20, 60));
img.drawString(decoded, 'DEV', font: img.arial48, x: decoded.width ~/ 2 - 60, y: top + (height - 48) ~/ 2, color: img.ColorRgb8(255, 255, 255));
File(target).writeAsBytesSync(img.encodePng(decoded));
print('Создано: $target');
}
