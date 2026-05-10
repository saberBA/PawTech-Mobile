import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import 'package:project/';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class SmsCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'sms',
      apiUrl:
          'https://api.twilio.com/2010-04-01/Accounts/VOTRE_TWILIO_ACCOUNT_SID/Messages.json',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Basic VOTRE_TOKEN_BASIC_AUTH_ICI',
      },
      params: {
        'To': "+21692776631",
        'From': "+14056486192",
        'Body': "Rappel ! Une consultation à effectuer dans 2 jours",
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PredictKNNCall {
  static Future<ApiCallResponse> call() async {
    final ffApiRequestBody = '''
{
  "diagnostic": "{{widget.diagnostic}}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'predictKNN',
      apiUrl:
          'https://script.google.com/macros/s/AKfycbxxbPs_YlgkoQGHXRaz_-Uadyh3w1-l_XN7nqpNaYq19n5iQfIjrrYASfFPwcc-a1ot/exec',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': '\tapplication/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AnalyzeDiagnosticCall {
  static Future<ApiCallResponse> call({
    String? diagnostic = 'otite',
  }) async {
    final ffApiRequestBody = '''
{
  "model": "llama-3.3-70b-versatile",
  "messages": [
    {
      "role": "system",
      "content": "Tu es un vétérinaire. Analyse le diagnostic et retourne UNIQUEMENT du JSON: {\\"organe\\": \\"...\\", \\"signes\\": \\"...\\"}"
    },
    {
      "role": "user",
      "content": "{{Consultation.Diagnostic}}"
    }
  ],
  "temperature": 0.3,
  "max_tokens": 150
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'analyzeDiagnostic',
      apiUrl: 'https://api.groq.com/openai/v1/chat/completions',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Bearer VOTRE_CLE_API_GROQ_ICI',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}

