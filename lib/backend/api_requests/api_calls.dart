import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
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
        'Authorization': 'Basic VOTRE_TOKEN_BASIC_AUTH_ICI',
      },
      params: {
        'To': "+21692776631",
        'From': "+14056486192",
        'Body': "Rappel ! Une consultation a effectuer dans 2 jours",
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
      "content": "Tu es un veterinaire. Analyse le diagnostic et retourne UNIQUEMENT du JSON: {\\"organe\\": \\"...\\", \\"signes\\": \\"...\\"}"
    },
    {
      "role": "user",
      "content": "$diagnostic"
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
        'Authorization': 'Bearer <YOUR_GROQ_API_KEY>',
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

class EventWeatherCall {
  static Future<ApiCallResponse> call({
    String? eventCity = '',
    int? units,
    int? date,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'EventWeather',
      apiUrl: 'https://api.openweathermap.org/data/2.5/weather',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'q': eventCity,
        'units': "metric",
        'appid': "59a9a42fc71d6f36326236f127353860",
        'date': date,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic body(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
  static double? temp(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.main.temp''',
      ));
  static String? desc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.weather[:].description''',
      ));
  static int? hum(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.main.humidity''',
      ));
  static double? spd(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.wind.speed''',
      ));
  static String? icon(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.weather[:].icon''',
      ));
}

class RecommendEventCall {
  static Future<ApiCallResponse> call({
    String? preferredType = '',
    String? preferredCity = '',
    String? preferredTimeframe = '',
    String? groupSize = 'medium',
    dynamic eventsJson,
    int? topN = 2,
  }) async {
    final events = _serializeJson(eventsJson, true);
    final ffApiRequestBody = '''
{
  "user_preferences": {
    "preferred_type": "${escapeStringForJson(preferredType)}",
    "preferred_city": "${escapeStringForJson(preferredCity)}",
    "preferred_timeframe": "${escapeStringForJson(preferredTimeframe)}",
    "group_size": "${escapeStringForJson(groupSize)}"
  },
  "events": ${events},
  "top_n": ${topN}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'recommendEvent',
      apiUrl:
          'https://executed-feed-copy-experiments.trycloudflare.com/recommend',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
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


class CheckBadWordsCall {
  static Future<ApiCallResponse> call({
    String? description = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'CheckBadWords',
      apiUrl: 'https://www.purgomalum.com/service/plain',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'fill_char': "*",
        'text': description,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GenerateDescriptionCall {
  static Future<ApiCallResponse> call({
    String? title = 'i have problem with the dogs template not functional',
  }) async {
    final ffApiRequestBody = '''
{
  "inputs": "Write a professional 2-sentence description for a product titled: [title]",
  "parameters": {
    "max_new_tokens": 100,
    "temperature": 0.7
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GenerateDescription',
      apiUrl:
          'https://api-inference.huggingface.co/models/meta-llama/Llama-3.2-3B-Instruct',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer <YOUR_HUGGINGFACE_TOKEN>',
        'Content-Type': 'application/json',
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
