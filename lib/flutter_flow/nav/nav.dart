import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? PrivetstviyeWidget() : PageSigninWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? PrivetstviyeWidget()
              : PageSigninWidget(),
          routes: [
            FFRoute(
              name: CreateAccountWidget.routeName,
              path: CreateAccountWidget.routePath,
              builder: (context, params) => CreateAccountWidget(),
            ),
            FFRoute(
              name: SupportCenterWidget.routeName,
              path: SupportCenterWidget.routePath,
              requireAuth: true,
              builder: (context, params) => SupportCenterWidget(),
            ),
            FFRoute(
              name: ForgotPasswordWidget.routeName,
              path: ForgotPasswordWidget.routePath,
              builder: (context, params) => ForgotPasswordWidget(),
            ),
            FFRoute(
              name: ZakazZakaz4ikWidget.routeName,
              path: ZakazZakaz4ikWidget.routePath,
              builder: (context, params) => ZakazZakaz4ikWidget(
                zakaz: params.getParam(
                  'zakaz',
                  ParamType.DocumentReference,
                  isList: false,
                  collectionNamePath: ['Zakaz'],
                ),
              ),
            ),
            FFRoute(
              name: Anketa2Widget.routeName,
              path: Anketa2Widget.routePath,
              builder: (context, params) => Anketa2Widget(
                isEdit: params.getParam(
                  'isEdit',
                  ParamType.bool,
                ),
                isIspolnitel: params.getParam(
                  'isIspolnitel',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
              name: ChatWidget.routeName,
              path: ChatWidget.routePath,
              asyncParams: {
                'chat': getDoc(['chats'], ChatsRecord.fromSnapshot),
                'ispol': getDoc(['users'], UsersRecord.fromSnapshot),
              },
              builder: (context, params) => ChatWidget(
                chat: params.getParam(
                  'chat',
                  ParamType.Document,
                ),
                ispol: params.getParam(
                  'ispol',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: AllChatZakWidget.routeName,
              path: AllChatZakWidget.routePath,
              builder: (context, params) => AllChatZakWidget(),
            ),
            FFRoute(
              name: DashboardWidget.routeName,
              path: DashboardWidget.routePath,
              builder: (context, params) => DashboardWidget(),
            ),
            FFRoute(
              name: OtklikWidget.routeName,
              path: OtklikWidget.routePath,
              builder: (context, params) => OtklikWidget(),
            ),
            FFRoute(
              name: ProfileWidget.routeName,
              path: ProfileWidget.routePath,
              builder: (context, params) => ProfileWidget(
                user: params.getParam(
                  'user',
                  ParamType.DocumentReference,
                  isList: false,
                  collectionNamePath: ['users'],
                ),
              ),
            ),
            FFRoute(
              name: PaymentforservicesWidget.routeName,
              path: PaymentforservicesWidget.routePath,
              builder: (context, params) => PaymentforservicesWidget(),
            ),
            FFRoute(
              name: PageSigninWidget.routeName,
              path: PageSigninWidget.routePath,
              builder: (context, params) => PageSigninWidget(),
            ),
            FFRoute(
              name: HomeWidget.routeName,
              path: HomeWidget.routePath,
              builder: (context, params) => HomeWidget(),
            ),
            FFRoute(
              name: PrivetstviyeWidget.routeName,
              path: PrivetstviyeWidget.routePath,
              builder: (context, params) => PrivetstviyeWidget(),
            ),
            FFRoute(
              name: HomeZakWidget.routeName,
              path: HomeZakWidget.routePath,
              builder: (context, params) => HomeZakWidget(),
            ),
            FFRoute(
              name: MoiZakazyWidget.routeName,
              path: MoiZakazyWidget.routePath,
              builder: (context, params) => MoiZakazyWidget(),
            ),
            FFRoute(
              name: IspolnitelySpecWidget.routeName,
              path: IspolnitelySpecWidget.routePath,
              builder: (context, params) => IspolnitelySpecWidget(),
            ),
            FFRoute(
              name: RazmestZakazWidget.routeName,
              path: RazmestZakazWidget.routePath,
              builder: (context, params) => RazmestZakazWidget(),
            ),
            FFRoute(
              name: ZakazWidget.routeName,
              path: ZakazWidget.routePath,
              builder: (context, params) => ZakazWidget(
                time: params.getParam(
                  'time',
                  ParamType.DateTime,
                ),
              ),
            ),
            FFRoute(
              name: KontactWidget.routeName,
              path: KontactWidget.routePath,
              asyncParams: {
                'docIspolnitel': getDoc(['users'], UsersRecord.fromSnapshot),
                'zakaz': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
              },
              builder: (context, params) => KontactWidget(
                docIspolnitel: params.getParam(
                  'docIspolnitel',
                  ParamType.Document,
                ),
                zakaz: params.getParam(
                  'zakaz',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: HomeIspolWidget.routeName,
              path: HomeIspolWidget.routePath,
              builder: (context, params) => HomeIspolWidget(),
            ),
            FFRoute(
              name: ZayavkaIspolnWidget.routeName,
              path: ZayavkaIspolnWidget.routePath,
              asyncParams: {
                'docZakaz': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
              },
              builder: (context, params) => ZayavkaIspolnWidget(
                docZakaz: params.getParam(
                  'docZakaz',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: MoiZayavkiWidget.routeName,
              path: MoiZayavkiWidget.routePath,
              builder: (context, params) => MoiZayavkiWidget(),
            ),
            FFRoute(
              name: ZayavkaMoyaWidget.routeName,
              path: ZayavkaMoyaWidget.routePath,
              asyncParams: {
                'zayavka': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
              },
              builder: (context, params) => ZayavkaMoyaWidget(
                zayavka: params.getParam(
                  'zayavka',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: ProfWidget.routeName,
              path: ProfWidget.routePath,
              builder: (context, params) => ProfWidget(),
            ),
            FFRoute(
              name: Profile2Widget.routeName,
              path: Profile2Widget.routePath,
              builder: (context, params) => Profile2Widget(),
            ),
            FFRoute(
              name: TestWidget.routeName,
              path: TestWidget.routePath,
              builder: (context, params) => TestWidget(),
            ),
            FFRoute(
              name: EditWidget.routeName,
              path: EditWidget.routePath,
              builder: (context, params) => EditWidget(),
            ),
            FFRoute(
              name: Profile223223Widget.routeName,
              path: Profile223223Widget.routePath,
              builder: (context, params) => Profile223223Widget(),
            ),
            FFRoute(
              name: UpdateZakazWidget.routeName,
              path: UpdateZakazWidget.routePath,
              asyncParams: {
                'zakaz': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
              },
              builder: (context, params) => UpdateZakazWidget(
                zakaz: params.getParam(
                  'zakaz',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: AllChatIspolWidget.routeName,
              path: AllChatIspolWidget.routePath,
              builder: (context, params) => AllChatIspolWidget(),
            ),
            FFRoute(
              name: MoreWidget.routeName,
              path: MoreWidget.routePath,
              builder: (context, params) => MoreWidget(),
            ),
            FFRoute(
              name: ReviewWidget.routeName,
              path: ReviewWidget.routePath,
              asyncParams: {
                'reviewDoc': getDoc(['reviews'], ReviewsRecord.fromSnapshot),
              },
              builder: (context, params) => ReviewWidget(
                reviewDoc: params.getParam(
                  'reviewDoc',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: ReviewsZakWidget.routeName,
              path: ReviewsZakWidget.routePath,
              builder: (context, params) => ReviewsZakWidget(),
            ),
            FFRoute(
              name: AddReviewWidget.routeName,
              path: AddReviewWidget.routePath,
              asyncParams: {
                'zakazDoc': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
                'review': getDoc(['reviews'], ReviewsRecord.fromSnapshot),
              },
              builder: (context, params) => AddReviewWidget(
                zakazDoc: params.getParam(
                  'zakazDoc',
                  ParamType.Document,
                ),
                isEdit: params.getParam(
                  'isEdit',
                  ParamType.bool,
                ),
                review: params.getParam(
                  'review',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: CongratZakWidget.routeName,
              path: CongratZakWidget.routePath,
              asyncParams: {
                'zak': getDoc(['Zakaz'], ZakazRecord.fromSnapshot),
              },
              builder: (context, params) => CongratZakWidget(
                zak: params.getParam(
                  'zak',
                  ParamType.Document,
                ),
              ),
            ),
            FFRoute(
              name: PaymentPageWidget.routeName,
              path: PaymentPageWidget.routePath,
              builder: (context, params) => PaymentPageWidget(
                amount: params.getParam(
                  'amount',
                  ParamType.int,
                ),
                description: params.getParam(
                  'description',
                  ParamType.String,
                ),
                zakaz: params.getParam(
                  'zakaz',
                  ParamType.DocumentReference,
                  isList: false,
                  collectionNamePath: ['Zakaz'],
                ),
                ifTarrif: params.getParam(
                  'ifTarrif',
                  ParamType.bool,
                ),
                tarrifPlan: params.getParam(
                  'tarrifPlan',
                  ParamType.String,
                ),
                isReg: params.getParam(
                  'isReg',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
              name: ChooseTarrifWidget.routeName,
              path: ChooseTarrifWidget.routePath,
              builder: (context, params) => ChooseTarrifWidget(
                isReg: params.getParam(
                  'isReg',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
              name: PaymentsIspolWidget.routeName,
              path: PaymentsIspolWidget.routePath,
              builder: (context, params) => PaymentsIspolWidget(),
            ),
            FFRoute(
              name: PaymentDetailsWidget.routeName,
              path: PaymentDetailsWidget.routePath,
              asyncParams: {
                'paymentDoc': getDoc(['Payments'], PaymentsRecord.fromSnapshot),
              },
              builder: (context, params) => PaymentDetailsWidget(
                paymentDoc: params.getParam(
                  'paymentDoc',
                  ParamType.Document,
                ),
              ),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/pageSignin';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? isWeb
                  ? Container()
                  : Container(
                      color: Colors.transparent,
                      child: Image.asset(
                        'assets/images/__.png',
                        fit: BoxFit.fill,
                      ),
                    )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
