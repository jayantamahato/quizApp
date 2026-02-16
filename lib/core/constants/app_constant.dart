import 'dart:developer';

import 'app_const.dev.dart';
import 'app_const.prod.dart';
import 'app_const.staging.dart';

class AppConstant {
  static const String _appEnvironment = 'development';

  static String _apiKey = '';
  static String _apiBaseURL = '';
  static String _apiVersion = '';

  static bool init() {
    if (_appEnvironment.isEmpty) {
      log("APP ENVIRONMENT IS NOT SET YET");
      return false;
    }

    log(":::: INITIALIZING APP CREDENTIALS ::::");
    log(":::: $_appEnvironment ::::");
    switch (_appEnvironment) {
      case 'development':
        {
          _apiBaseURL = Development.apiBaseURL;
          _apiKey = Development.apiKey;
          _apiVersion = Development.apiVersion;
        }

        break;
      case 'staging':
        {
          _apiBaseURL = Staging.apiBaseURL;
          _apiKey = Staging.apiKey;
          _apiVersion = Staging.apiVersion;
        }
        break;
      case 'production':
        {
          _apiBaseURL = Production.apiBaseURL;
          _apiKey = Production.apiKey;
          _apiVersion = Production.apiVersion;
        }

      default:
    }

    return true;
  }

  static String get apiKey => _apiKey;
  static String get apiBaseURL => _apiBaseURL;
  static String get apiVersion => _apiVersion;
  static String get apiEnvironment => _appEnvironment;
}
