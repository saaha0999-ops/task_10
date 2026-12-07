import 'package:flutter/foundation.dart';
import 'log_level.dart';
class AppLogger {
AppLogger({this.minLevel = LogLevel.debug});
final LogLevel minLevel;
final List<String> history = <String>[];
void log(LogLevel level, String message, {Object? error}) {
if (level.index < minLevel.index) return;
final line = '[${level.name.toUpperCase()}] $message${error == null ? '' : ' | $error'}';
history.add(line);
debugPrint(line);
}
void debug(String message) => log(LogLevel.debug, message);
void info(String message) => log(LogLevel.info, message);
void warning(String message) => log(LogLevel.warning, message);
void error(String message, {Object? error}) => log(LogLevel.error, message, error: error);
}
