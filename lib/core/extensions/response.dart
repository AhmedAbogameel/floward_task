import 'dart:convert';

import 'package:dio/dio.dart';

extension ResponseExtension on Response {
  String? get getMessage {
    if (data.runtimeType == String) {
      data = jsonDecode(data);
    }
    if (data.containsKey('errors') && data['errors'].isNotEmpty) {
      var firstErrorField = data['errors'].keys.first;
      var firstErrorMessage = data['errors'][firstErrorField][0];
      return firstErrorMessage;
    }
    return data['message'] ??
        data['msg'] ??
        data['data']?['message'] ??
        data['data']['error'];
  }
}
