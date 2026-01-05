import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GetUserIPCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get User IP',
      apiUrl: 'https://api.ipify.org?format=json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? userIP(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ip''',
      ));
}

class TokenizeCardCall {
  static Future<ApiCallResponse> call({
    String? cardNumber = '',
    String? holder = '',
    String? expMonth = '',
    String? expYear = '',
    String? cvv = '',
    String? customerIp = '',
    String? customerEmail = '',
  }) async {
    final ffApiRequestBody = '''
{
  "data": {
    "credit_card": {
      "number": "${escapeStringForJson(cardNumber)}",
      "holder": "${escapeStringForJson(holder)}",
      "exp_month": "${escapeStringForJson(expMonth)}",
      "exp_year": "${escapeStringForJson(expYear)}",
      "cvv": "${escapeStringForJson(cvv)}"
    },
    "currency": "BYN",
    "customer_ip": "${escapeStringForJson(customerIp)}",
    "customer_email": "${escapeStringForJson(customerEmail)}"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Tokenize Card',
      apiUrl:
          'https://us-central1-r-bgrushapro-xqprbj.cloudfunctions.net/tokenizeCardPublic',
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

  static bool? cardTokenStatus(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? cardToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.token''',
      ));
  static String? cardTokenCreated(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.timestamp''',
      ));
  static String? cardBrand(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cardInfo.brand''',
      ));
}

class ChargePaymentCall {
  static Future<ApiCallResponse> call({
    String? creditCardToken = '',
    String? amount = '',
    String? description = '',
    String? customerEmail = '',
  }) async {
    final ffApiRequestBody = '''
{
  "data": {
    "credit_card_token": "${escapeStringForJson(creditCardToken)}",
    "amount": "${escapeStringForJson(amount)}",
    "currency": "BYN",
    "description": "${escapeStringForJson(description)}",
    "customer_email": "${escapeStringForJson(customerEmail)}",
    "test": true
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Charge Payment',
      apiUrl:
          'https://us-central1-r-bgrushapro-xqprbj.cloudfunctions.net/chargeByTokenPublic',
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

  static bool? isSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? paymentStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static String? transactionID(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.transactionUid''',
      ));
  static int? paymentAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.amount''',
      ));
  static String? paymentCurrency(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.currency''',
      ));
  static String? paymentCreatedAt(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.timestamp''',
      ));
  static String? paymentReceipt(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.receipt_url''',
      ));
}

class RefundCall {
  static Future<ApiCallResponse> call({
    String? uid = '',
    int? amount,
  }) async {
    final ffApiRequestBody = '''
{
  "data": {
    "parent_uid": "${escapeStringForJson(uid)}",
    "amount": ${amount},
    "reason": "Возврат по просьбе клиента"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'REFUND',
      apiUrl:
          'https://us-central1-r-bgrushapro-xqprbj.cloudfunctions.net/processRefund',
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

  static bool? isSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static String? uid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.transactionUid''',
      ));
  static int? amount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.amount''',
      ));
  static String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.timestamp''',
      ));
  static String? receipt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.receipt_url''',
      ));
}

class ManualCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Manual',
      apiUrl:
          'https://us-central1-r-bgrushapro-xqprbj.cloudfunctions.net/manualCheckSubscriptions',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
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
