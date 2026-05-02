import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

@immutable
class Logger {
  const Logger._();

  static log(String? message, {Object? error, StackTrace? stackTrace}) {
    developer.log(message ?? "", error: error, stackTrace: stackTrace);
  }

  static logException(Exception exception) {
    if (kDebugMode) {
      print(exception);
    }
  }

  static logParsingException(String method, e, StackTrace stacktrace) async {
    Logger.log("$method Parsing exception ====== $e");
    Logger.log("$method Parsing exception stacktrace ======$stacktrace");
    /*await FirebaseCrashlytics.instance
        .recordError(e, stacktrace, reason: method);*/
  }

  static logAPIParsingException(String method, e, StackTrace stacktrace) async {
    Logger.log("$method API Parsing exception ====== $e");
    Logger.log("$method API Parsing exception stacktrace ======$stacktrace");
    /*await FirebaseCrashlytics.instance
        .recordError(e, stacktrace, reason: method);*/
  }

  static logExceptionOnError(String method, e, [StackTrace? stacktrace]) async {
    Logger.log("$method exception ====== $e");
    Logger.log("$method exception stacktrace ======$stacktrace");
    /*await FirebaseCrashlytics.instance
        .recordError(e, stacktrace, reason: method);*/
  }
}
