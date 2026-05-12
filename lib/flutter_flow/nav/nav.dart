import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:pawtech_1/backend/backend.dart';

import 'package:pawtech_1/backend/schema/enums/enums.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/lat_lng.dart';
import 'package:pawtech_1/flutter_flow/place.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import 'package:pawtech_1/index.dart';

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

  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/signin',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => SigninWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => SigninWidget(),
        ),
        FFRoute(
          name: SigninWidget.routeName,
          path: SigninWidget.routePath,
          builder: (context, params) => SigninWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: SuccessWidget.routeName,
          path: SuccessWidget.routePath,
          builder: (context, params) => SuccessWidget(),
        ),
        FFRoute(
          name: ForgetpasswortWidget.routeName,
          path: ForgetpasswortWidget.routePath,
          builder: (context, params) => ForgetpasswortWidget(),
        ),
        FFRoute(
          name: ResetpassWidget.routeName,
          path: ResetpassWidget.routePath,
          builder: (context, params) => ResetpassWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProfilesettingsWidget.routeName,
          path: ProfilesettingsWidget.routePath,
          builder: (context, params) => ProfilesettingsWidget(),
        ),
        FFRoute(
          name: ChangepasswordWidget.routeName,
          path: ChangepasswordWidget.routePath,
          builder: (context, params) => ChangepasswordWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: DashboardWidget.routeName,
          path: DashboardWidget.routePath,
          builder: (context, params) => DashboardWidget(),
        ),
        FFRoute(
          name: DashboardreclamationWidget.routeName,
          path: DashboardreclamationWidget.routePath,
          builder: (context, params) => DashboardreclamationWidget(),
        ),
        FFRoute(
          name: DashdetailsreclamationWidget.routeName,
          path: DashdetailsreclamationWidget.routePath,
          asyncParams: {
            'detailreclamation':
                getDoc(['Reclamation'], ReclamationRecord.fromSnapshot),
          },
          builder: (context, params) => DashdetailsreclamationWidget(
            detailreclamation: params.getParam(
              'detailreclamation',
              ParamType.Document,
            ),
            eiditreclamation: params.getParam(
              'eiditreclamation',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Reclamation'],
            ),
          ),
        ),
        FFRoute(
          name: DashreplyWidget.routeName,
          path: DashreplyWidget.routePath,
          asyncParams: {
            'getreclamationreply':
                getDoc(['Reclamation'], ReclamationRecord.fromSnapshot),
          },
          builder: (context, params) => DashreplyWidget(
            getreclamationreply: params.getParam(
              'getreclamationreply',
              ParamType.Document,
            ),
            getreclamationreply2: params.getParam(
              'getreclamationreply2',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Reclamation'],
            ),
          ),
        ),
        FFRoute(
          name: DasheditrecWidget.routeName,
          path: DasheditrecWidget.routePath,
          asyncParams: {
            'editReclamations':
                getDoc(['Reclamation'], ReclamationRecord.fromSnapshot),
          },
          builder: (context, params) => DasheditrecWidget(
            getReclamation: params.getParam(
              'getReclamation',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Reclamation'],
            ),
            editReclamations: params.getParam(
              'editReclamations',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: NotificationWidget.routeName,
          path: NotificationWidget.routePath,
          builder: (context, params) => NotificationWidget(),
        ),
        FFRoute(
          name: NotifWidget.routeName,
          path: NotifWidget.routePath,
          builder: (context, params) => NotifWidget(),
        ),
        FFRoute(
          name: NotificationsWidget.routeName,
          path: NotificationsWidget.routePath,
          builder: (context, params) => NotificationsWidget(),
        ),
        FFRoute(
          name: HomescreennewWidget.routeName,
          path: HomescreennewWidget.routePath,
          builder: (context, params) => HomescreennewWidget(),
        ),
        FFRoute(
          name: HomePageSidebarWidget.routeName,
          path: HomePageSidebarWidget.routePath,
          builder: (context, params) => HomePageSidebarWidget(),
        ),
        FFRoute(
          name: ListReclamationWidget.routeName,
          path: ListReclamationWidget.routePath,
          builder: (context, params) => ListReclamationWidget(),
        ),
        FFRoute(
          name: AddReclamationWidget.routeName,
          path: AddReclamationWidget.routePath,
          builder: (context, params) => AddReclamationWidget(),
        ),
        FFRoute(
          name: DetailsReclamationWidget.routeName,
          path: DetailsReclamationWidget.routePath,
          asyncParams: {
            'detailreclamation':
                getDoc(['Reclamation'], ReclamationRecord.fromSnapshot),
          },
          builder: (context, params) => DetailsReclamationWidget(
            detailreclamation: params.getParam(
              'detailreclamation',
              ParamType.Document,
            ),
            eiditreclamation: params.getParam(
              'eiditreclamation',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Reclamation'],
            ),
          ),
        ),
        FFRoute(
          name: EditReclWidget.routeName,
          path: EditReclWidget.routePath,
          asyncParams: {
            'editReclamations':
                getDoc(['Reclamation'], ReclamationRecord.fromSnapshot),
          },
          builder: (context, params) => EditReclWidget(
            getReclamation: params.getParam(
              'getReclamation',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Reclamation'],
            ),
            editReclamations: params.getParam(
              'editReclamations',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: StationsWidget.routeName,
          path: StationsWidget.routePath,
          builder: (context, params) => StationsWidget(),
        ),
        FFRoute(
          name: StationDashboardWidget.routeName,
          path: StationDashboardWidget.routePath,
          builder: (context, params) => StationDashboardWidget(),
        ),
        FFRoute(
          name: AddStationWidget.routeName,
          path: AddStationWidget.routePath,
          builder: (context, params) => AddStationWidget(),
        ),
        FFRoute(
          name: EditStationWidget.routeName,
          path: EditStationWidget.routePath,
          builder: (context, params) => EditStationWidget(
            observationRef: params.getParam(
              'observationRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['ObservationStation'],
            ),
          ),
        ),
        FFRoute(
          name: StationViewWidget.routeName,
          path: StationViewWidget.routePath,
          builder: (context, params) => StationViewWidget(
            stationRef: params.getParam(
              'stationRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['observation_station'],
            ),
          ),
        ),
        FFRoute(
          name: TableWidget.routeName,
          path: TableWidget.routePath,
          builder: (context, params) => TableWidget(),
        ),
        FFRoute(
          name: AdddogWidget.routeName,
          path: AdddogWidget.routePath,
          builder: (context, params) => AdddogWidget(),
        ),
        FFRoute(
          name: ViewWidget.routeName,
          path: ViewWidget.routePath,
          builder: (context, params) => ViewWidget(
            view: params.getParam(
              'view',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Dogs'],
            ),
            edit: params.getParam(
              'edit',
              ParamType.Document,
              isList: false,
              collectionNamePath: ['Dogs'],
            ),
          ),
        ),
        FFRoute(
          name: EditWidget.routeName,
          path: EditWidget.routePath,
          builder: (context, params) => EditWidget(
            edit: params.getParam(
              'edit',
              ParamType.Document,
              isList: false,
              collectionNamePath: ['Dogs'],
            ),
          ),
        ),
        FFRoute(
          name: AlertsWidget.routeName,
          path: AlertsWidget.routePath,
          builder: (context, params) => AlertsWidget(),
        ),
        FFRoute(
          name: CameraMenuWidget.routeName,
          path: CameraMenuWidget.routePath,
          builder: (context, params) => CameraMenuWidget(),
        ),
        FFRoute(
          name: CameraControlWidget.routeName,
          path: CameraControlWidget.routePath,
          builder: (context, params) => CameraControlWidget(),
        ),
        FFRoute(
          name: ListeconsultationsWidget.routeName,
          path: ListeconsultationsWidget.routePath,
          builder: (context, params) => ListeconsultationsWidget(
            diagnostic: params.getParam<String>(
              'diagnostic',
              ParamType.String,
              isList: true,
            ),
          ),
        ),
        FFRoute(
          name: AjoutCWidget.routeName,
          path: AjoutCWidget.routePath,
          builder: (context, params) => AjoutCWidget(),
        ),
        FFRoute(
          name: ModifierCWidget.routeName,
          path: ModifierCWidget.routePath,
          builder: (context, params) => ModifierCWidget(
            refModif: params.getParam(
              'refModif',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['consultation'],
            ),
          ),
        ),
        FFRoute(
          name: ListesuivisWidget.routeName,
          path: ListesuivisWidget.routePath,
          builder: (context, params) => ListesuivisWidget(),
        ),
        FFRoute(
          name: AjoutsuiviWidget.routeName,
          path: AjoutsuiviWidget.routePath,
          builder: (context, params) => AjoutsuiviWidget(),
        ),
        FFRoute(
          name: ModifierSWidget.routeName,
          path: ModifierSWidget.routePath,
          builder: (context, params) => ModifierSWidget(
            refSuivi: params.getParam(
              'refSuivi',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['suivi'],
            ),
          ),
        ),
        FFRoute(
          name: PredictionIAWidget.routeName,
          path: PredictionIAWidget.routePath,
          builder: (context, params) => PredictionIAWidget(
            jsonResultat: params.getParam(
              'jsonResultat',
              ParamType.JSON,
            ),
          ),
        ),
        FFRoute(
          name: AjoutvetWidget.routeName,
          path: AjoutvetWidget.routePath,
          builder: (context, params) => AjoutvetWidget(),
        ),
        FFRoute(
          name: ListevetWidget.routeName,
          path: ListevetWidget.routePath,
          builder: (context, params) => ListevetWidget(),
        ),
        FFRoute(
          name: ZiptagTrackWidget.routeName,
          path: ZiptagTrackWidget.routePath,
          builder: (context, params) => ZiptagTrackWidget(),
        ),
        // Events module routes
        FFRoute(
          name: EventsWidget.routeName,
          path: EventsWidget.routePath,
          builder: (context, params) => EventsWidget(),
        ),
        FFRoute(
          name: EventAddPageWidget.routeName,
          path: EventAddPageWidget.routePath,
          builder: (context, params) => EventAddPageWidget(),
        ),
        FFRoute(
          name: EventEditPageWidget.routeName,
          path: EventEditPageWidget.routePath,
          builder: (context, params) => EventEditPageWidget(
            idEvent: params.getParam(
              'idEvent',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['events'],
            ),
            title: params.getParam<String>(
              'title',
              ParamType.String,
            ),
            type: params.getParam<String>(
              'type',
              ParamType.String,
            ),
            startDate: params.getParam<DateTime>(
              'startDate',
              ParamType.DateTime,
            ),
            endDate: params.getParam<DateTime>(
              'endDate',
              ParamType.DateTime,
            ),
            lieu: params.getParam<String>(
              'lieu',
              ParamType.String,
            ),
            ville: params.getParam<String>(
              'ville',
              ParamType.String,
            ),
            image: params.getParam<String>(
              'image',
              ParamType.String,
            ),
            maxCapacity: params.getParam<int>(
              'maxCapacity',
              ParamType.int,
            ),
            description: params.getParam<String>(
              'description',
              ParamType.String,
            ),
            statut: params.getParam<String>(
              'statut',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: EventsDetailPageWidget.routeName,
          path: EventsDetailPageWidget.routePath,
          builder: (context, params) => EventsDetailPageWidget(
            titreParam: params.getParam<String>(
              'titre',
              ParamType.String,
            ),
            typeParam: params.getParam<String>(
              'type',
              ParamType.String,
            ),
            statutParam: params.getParam<String>(
              'statut',
              ParamType.String,
            ),
            capaciteParam: params.getParam<int>(
              'capacite',
              ParamType.int,
            ),
            debutParam: params.getParam<DateTime>(
              'debut',
              ParamType.DateTime,
            ),
            finParam: params.getParam<DateTime>(
              'fin',
              ParamType.DateTime,
            ),
            lieuParam: params.getParam<String>(
              'lieu',
              ParamType.String,
            ),
            descParam: params.getParam<String>(
              'desc',
              ParamType.String,
            ),
            ref: params.getParam(
              'ref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['events'],
            ),
            imageParam: params.getParam<String>(
              'image',
              ParamType.String,
            ),
          ),
        ),
        // Shop module routes
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: ProductDetailWidget.routeName,
          path: ProductDetailWidget.routePath,
          builder: (context, params) => ProductDetailWidget(
            productRef: params.getParam(
              'productRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['products'],
            ),
          ),
        ),
        FFRoute(
          name: CartWidget.routeName,
          path: CartWidget.routePath,
          builder: (context, params) => CartWidget(),
        ),
        FFRoute(
          name: FavoriteWidget.routeName,
          path: FavoriteWidget.routePath,
          builder: (context, params) => FavoriteWidget(),
        )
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
    if (canPop()) {
      pop();
    } else {
      go(AppStateNotifier.instance.loggedIn ? '/table' : '/signin');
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
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    if (param is! String) {
      return param;
    }
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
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
            return '/signin';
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
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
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
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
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
