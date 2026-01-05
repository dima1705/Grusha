import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? isWeb
          ? Container()
          : Container(
              color: Colors.transparent,
              child: Image.asset(
                'assets/images/__.png',
                fit: BoxFit.fill,
              ),
            )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'CreateAccount': ParameterData.none(),
  'SupportCenter': ParameterData.none(),
  'ForgotPassword': ParameterData.none(),
  'zakaz_zakaz4ik': (data) async => ParameterData(
        allParams: {
          'zakaz': getParameter<DocumentReference>(data, 'zakaz'),
        },
      ),
  'Anketa2': (data) async => ParameterData(
        allParams: {
          'isEdit': getParameter<bool>(data, 'isEdit'),
          'isIspolnitel': getParameter<bool>(data, 'isIspolnitel'),
        },
      ),
  'chat': (data) async => ParameterData(
        allParams: {
          'chat': await getDocumentParameter<ChatsRecord>(
              data, 'chat', ChatsRecord.fromSnapshot),
          'ispol': await getDocumentParameter<UsersRecord>(
              data, 'ispol', UsersRecord.fromSnapshot),
        },
      ),
  'AllChatZak': ParameterData.none(),
  'dashboard': ParameterData.none(),
  'otklik': ParameterData.none(),
  'profile': (data) async => ParameterData(
        allParams: {
          'user': getParameter<DocumentReference>(data, 'user'),
        },
      ),
  'paymentforservices': ParameterData.none(),
  'page_signin': ParameterData.none(),
  'home': ParameterData.none(),
  'Privetstviye': ParameterData.none(),
  'Home_Zak': ParameterData.none(),
  'Moi_Zakazy': ParameterData.none(),
  'Ispolnitely-Spec': ParameterData.none(),
  'RazmestZakaz': ParameterData.none(),
  'Zakaz': (data) async => ParameterData(
        allParams: {
          'time': getParameter<DateTime>(data, 'time'),
        },
      ),
  'Kontact': (data) async => ParameterData(
        allParams: {
          'docIspolnitel': await getDocumentParameter<UsersRecord>(
              data, 'docIspolnitel', UsersRecord.fromSnapshot),
          'zakaz': await getDocumentParameter<ZakazRecord>(
              data, 'zakaz', ZakazRecord.fromSnapshot),
        },
      ),
  'Home_Ispol': ParameterData.none(),
  'Zayavka_Ispoln': (data) async => ParameterData(
        allParams: {
          'docZakaz': await getDocumentParameter<ZakazRecord>(
              data, 'docZakaz', ZakazRecord.fromSnapshot),
        },
      ),
  'MoiZayavki': ParameterData.none(),
  'Zayavka_Moya': (data) async => ParameterData(
        allParams: {
          'zayavka': await getDocumentParameter<ZakazRecord>(
              data, 'zayavka', ZakazRecord.fromSnapshot),
        },
      ),
  'prof': ParameterData.none(),
  'profile2': ParameterData.none(),
  'test': ParameterData.none(),
  'edit': ParameterData.none(),
  'profile223223': ParameterData.none(),
  'updateZakaz': (data) async => ParameterData(
        allParams: {
          'zakaz': await getDocumentParameter<ZakazRecord>(
              data, 'zakaz', ZakazRecord.fromSnapshot),
        },
      ),
  'AllChatIspol': ParameterData.none(),
  'More': ParameterData.none(),
  'Review': (data) async => ParameterData(
        allParams: {
          'reviewDoc': await getDocumentParameter<ReviewsRecord>(
              data, 'reviewDoc', ReviewsRecord.fromSnapshot),
        },
      ),
  'ReviewsZak': ParameterData.none(),
  'AddReview': (data) async => ParameterData(
        allParams: {
          'zakazDoc': await getDocumentParameter<ZakazRecord>(
              data, 'zakazDoc', ZakazRecord.fromSnapshot),
          'isEdit': getParameter<bool>(data, 'isEdit'),
          'review': await getDocumentParameter<ReviewsRecord>(
              data, 'review', ReviewsRecord.fromSnapshot),
        },
      ),
  'CongratZak': (data) async => ParameterData(
        allParams: {
          'zak': await getDocumentParameter<ZakazRecord>(
              data, 'zak', ZakazRecord.fromSnapshot),
        },
      ),
  'PaymentPage': (data) async => ParameterData(
        allParams: {
          'amount': getParameter<int>(data, 'amount'),
          'description': getParameter<String>(data, 'description'),
          'zakaz': getParameter<DocumentReference>(data, 'zakaz'),
          'ifTarrif': getParameter<bool>(data, 'ifTarrif'),
          'tarrifPlan': getParameter<String>(data, 'tarrifPlan'),
          'isReg': getParameter<bool>(data, 'isReg'),
        },
      ),
  'ChooseTarrif': (data) async => ParameterData(
        allParams: {
          'isReg': getParameter<bool>(data, 'isReg'),
        },
      ),
  'PaymentsIspol': ParameterData.none(),
  'PaymentDetails': (data) async => ParameterData(
        allParams: {
          'paymentDoc': await getDocumentParameter<PaymentsRecord>(
              data, 'paymentDoc', PaymentsRecord.fromSnapshot),
        },
      ),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
