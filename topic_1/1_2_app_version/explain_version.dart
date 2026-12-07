void main() {
const pubspecLine = 'version: 2.4.1+35';
final full = pubspecLine.split(':')[1].trim();
final parts = full.split('+');
print('Полная версия: $full');
print('Version Name (видит пользователь): ${parts[0]}');
print('Build Number / Version Code (для магазина): ${parts[1]}');
print('Version Name описывает релиз для людей, Build Number обязан расти с каждой загрузкой в магазин');
}
