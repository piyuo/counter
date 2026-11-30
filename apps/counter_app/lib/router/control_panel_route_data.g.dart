// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'control_panel_route_data.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $loadingRouteData,
  $startRouteData,
  $interestAreasRouteData,
  $settingsRouteData,
  $businessPeriodsRouteData,
  $businessPeriodDetailRouteData,
  $settingsPiyuoRouteData,
  $settingsServerRouteData,
  $settingsLocalRouteData,
  $aboutRouteData,
  $buildInfoRouteData,
  $detectionRouteData,
  $targetRouteData,
  $uploadLogsRouteData,
  $uploadLogDetailRouteData,
  $recentPayloadsRouteData,
  $metricDetailRouteData,
  $recentPayloadHourRouteData,
  $recentPayloadDetailRouteData,
  $languageRouteData,
  $liveUrlRouteData,
  $videoSourcesRouteData,
  $deviceNotSupportedRouteData,
];

RouteBase get $loadingRouteData => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $LoadingRouteData._fromState,
);

mixin $LoadingRouteData on GoRouteData {
  static LoadingRouteData _fromState(GoRouterState state) =>
      const LoadingRouteData();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $startRouteData => GoRouteData.$route(
  path: '/start',
  hasOverriddenOnExit: false,
  factory: $StartRouteData._fromState,
);

mixin $StartRouteData on GoRouteData {
  static StartRouteData _fromState(GoRouterState state) =>
      const StartRouteData();

  @override
  String get location => GoRouteData.$location('/start');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $interestAreasRouteData => GoRouteData.$route(
  path: '/interest-areas',
  hasOverriddenOnExit: false,
  factory: $InterestAreasRouteData._fromState,
);

mixin $InterestAreasRouteData on GoRouteData {
  static InterestAreasRouteData _fromState(GoRouterState state) =>
      const InterestAreasRouteData();

  @override
  String get location => GoRouteData.$location('/interest-areas');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsRouteData => GoRouteData.$route(
  path: '/settings',
  hasOverriddenOnExit: false,
  factory: $SettingsRouteData._fromState,
);

mixin $SettingsRouteData on GoRouteData {
  static SettingsRouteData _fromState(GoRouterState state) =>
      const SettingsRouteData();

  @override
  String get location => GoRouteData.$location('/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $businessPeriodsRouteData => GoRouteData.$route(
  path: '/settings/business-periods',
  hasOverriddenOnExit: false,
  factory: $BusinessPeriodsRouteData._fromState,
);

mixin $BusinessPeriodsRouteData on GoRouteData {
  static BusinessPeriodsRouteData _fromState(GoRouterState state) =>
      const BusinessPeriodsRouteData();

  @override
  String get location => GoRouteData.$location('/settings/business-periods');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $businessPeriodDetailRouteData => GoRouteData.$route(
  path: '/settings/business-periods/detail',
  hasOverriddenOnExit: false,
  factory: $BusinessPeriodDetailRouteData._fromState,
);

mixin $BusinessPeriodDetailRouteData on GoRouteData {
  static BusinessPeriodDetailRouteData _fromState(GoRouterState state) =>
      BusinessPeriodDetailRouteData($extra: state.extra as BusinessPeriod?);

  BusinessPeriodDetailRouteData get _self =>
      this as BusinessPeriodDetailRouteData;

  @override
  String get location =>
      GoRouteData.$location('/settings/business-periods/detail');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $settingsPiyuoRouteData => GoRouteData.$route(
  path: '/settings/piyuo',
  hasOverriddenOnExit: false,
  factory: $SettingsPiyuoRouteData._fromState,
);

mixin $SettingsPiyuoRouteData on GoRouteData {
  static SettingsPiyuoRouteData _fromState(GoRouterState state) =>
      const SettingsPiyuoRouteData();

  @override
  String get location => GoRouteData.$location('/settings/piyuo');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsServerRouteData => GoRouteData.$route(
  path: '/settings/server',
  hasOverriddenOnExit: false,
  factory: $SettingsServerRouteData._fromState,
);

mixin $SettingsServerRouteData on GoRouteData {
  static SettingsServerRouteData _fromState(GoRouterState state) =>
      const SettingsServerRouteData();

  @override
  String get location => GoRouteData.$location('/settings/server');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsLocalRouteData => GoRouteData.$route(
  path: '/settings/local',
  hasOverriddenOnExit: false,
  factory: $SettingsLocalRouteData._fromState,
);

mixin $SettingsLocalRouteData on GoRouteData {
  static SettingsLocalRouteData _fromState(GoRouterState state) =>
      const SettingsLocalRouteData();

  @override
  String get location => GoRouteData.$location('/settings/local');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $aboutRouteData => GoRouteData.$route(
  path: '/about',
  hasOverriddenOnExit: false,
  factory: $AboutRouteData._fromState,
);

mixin $AboutRouteData on GoRouteData {
  static AboutRouteData _fromState(GoRouterState state) =>
      const AboutRouteData();

  @override
  String get location => GoRouteData.$location('/about');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $buildInfoRouteData => GoRouteData.$route(
  path: '/build-info',
  hasOverriddenOnExit: false,
  factory: $BuildInfoRouteData._fromState,
);

mixin $BuildInfoRouteData on GoRouteData {
  static BuildInfoRouteData _fromState(GoRouterState state) =>
      const BuildInfoRouteData();

  @override
  String get location => GoRouteData.$location('/build-info');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $detectionRouteData => GoRouteData.$route(
  path: '/detection',
  hasOverriddenOnExit: false,
  factory: $DetectionRouteData._fromState,
);

mixin $DetectionRouteData on GoRouteData {
  static DetectionRouteData _fromState(GoRouterState state) =>
      const DetectionRouteData();

  @override
  String get location => GoRouteData.$location('/detection');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $targetRouteData => GoRouteData.$route(
  path: '/target',
  hasOverriddenOnExit: false,
  factory: $TargetRouteData._fromState,
);

mixin $TargetRouteData on GoRouteData {
  static TargetRouteData _fromState(GoRouterState state) =>
      const TargetRouteData();

  @override
  String get location => GoRouteData.$location('/target');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $uploadLogsRouteData => GoRouteData.$route(
  path: '/upload-logs',
  hasOverriddenOnExit: false,
  factory: $UploadLogsRouteData._fromState,
);

mixin $UploadLogsRouteData on GoRouteData {
  static UploadLogsRouteData _fromState(GoRouterState state) =>
      const UploadLogsRouteData();

  @override
  String get location => GoRouteData.$location('/upload-logs');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $uploadLogDetailRouteData => GoRouteData.$route(
  path: '/upload-logs/detail/:attemptedAtMs/:successFlag',
  hasOverriddenOnExit: false,
  factory: $UploadLogDetailRouteData._fromState,
);

mixin $UploadLogDetailRouteData on GoRouteData {
  static UploadLogDetailRouteData _fromState(GoRouterState state) =>
      UploadLogDetailRouteData(
        attemptedAtMs: int.parse(state.pathParameters['attemptedAtMs']!),
        successFlag: int.parse(state.pathParameters['successFlag']!),
      );

  UploadLogDetailRouteData get _self => this as UploadLogDetailRouteData;

  @override
  String get location => GoRouteData.$location(
    '/upload-logs/detail/${Uri.encodeComponent(_self.attemptedAtMs.toString())}/${Uri.encodeComponent(_self.successFlag.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recentPayloadsRouteData => GoRouteData.$route(
  path: '/recent-payloads',
  hasOverriddenOnExit: false,
  factory: $RecentPayloadsRouteData._fromState,
);

mixin $RecentPayloadsRouteData on GoRouteData {
  static RecentPayloadsRouteData _fromState(GoRouterState state) =>
      const RecentPayloadsRouteData();

  @override
  String get location => GoRouteData.$location('/recent-payloads');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $metricDetailRouteData => GoRouteData.$route(
  path: '/metric-detail/:areaId/:metric',
  hasOverriddenOnExit: false,
  factory: $MetricDetailRouteData._fromState,
);

mixin $MetricDetailRouteData on GoRouteData {
  static MetricDetailRouteData _fromState(GoRouterState state) =>
      MetricDetailRouteData(
        areaId: int.parse(state.pathParameters['areaId']!),
        metric: state.pathParameters['metric']!,
      );

  MetricDetailRouteData get _self => this as MetricDetailRouteData;

  @override
  String get location => GoRouteData.$location(
    '/metric-detail/${Uri.encodeComponent(_self.areaId.toString())}/${Uri.encodeComponent(_self.metric)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recentPayloadHourRouteData => GoRouteData.$route(
  path: '/recent-payloads/hour/:year/:month/:day/:hour',
  hasOverriddenOnExit: false,
  factory: $RecentPayloadHourRouteData._fromState,
);

mixin $RecentPayloadHourRouteData on GoRouteData {
  static RecentPayloadHourRouteData _fromState(GoRouterState state) =>
      RecentPayloadHourRouteData(
        year: int.parse(state.pathParameters['year']!),
        month: int.parse(state.pathParameters['month']!),
        day: int.parse(state.pathParameters['day']!),
        hour: int.parse(state.pathParameters['hour']!),
      );

  RecentPayloadHourRouteData get _self => this as RecentPayloadHourRouteData;

  @override
  String get location => GoRouteData.$location(
    '/recent-payloads/hour/${Uri.encodeComponent(_self.year.toString())}/${Uri.encodeComponent(_self.month.toString())}/${Uri.encodeComponent(_self.day.toString())}/${Uri.encodeComponent(_self.hour.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recentPayloadDetailRouteData => GoRouteData.$route(
  path: '/recent-payloads/payload/:payloadId',
  hasOverriddenOnExit: false,
  factory: $RecentPayloadDetailRouteData._fromState,
);

mixin $RecentPayloadDetailRouteData on GoRouteData {
  static RecentPayloadDetailRouteData _fromState(GoRouterState state) =>
      RecentPayloadDetailRouteData(
        payloadId: state.pathParameters['payloadId']!,
      );

  RecentPayloadDetailRouteData get _self =>
      this as RecentPayloadDetailRouteData;

  @override
  String get location => GoRouteData.$location(
    '/recent-payloads/payload/${Uri.encodeComponent(_self.payloadId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $languageRouteData => GoRouteData.$route(
  path: '/language',
  hasOverriddenOnExit: false,
  factory: $LanguageRouteData._fromState,
);

mixin $LanguageRouteData on GoRouteData {
  static LanguageRouteData _fromState(GoRouterState state) =>
      const LanguageRouteData();

  @override
  String get location => GoRouteData.$location('/language');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $liveUrlRouteData => GoRouteData.$route(
  path: '/live-url',
  hasOverriddenOnExit: false,
  factory: $LiveUrlRouteData._fromState,
);

mixin $LiveUrlRouteData on GoRouteData {
  static LiveUrlRouteData _fromState(GoRouterState state) =>
      const LiveUrlRouteData();

  @override
  String get location => GoRouteData.$location('/live-url');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $videoSourcesRouteData => GoRouteData.$route(
  path: '/video-sources',
  hasOverriddenOnExit: false,
  factory: $VideoSourcesRouteData._fromState,
);

mixin $VideoSourcesRouteData on GoRouteData {
  static VideoSourcesRouteData _fromState(GoRouterState state) =>
      const VideoSourcesRouteData();

  @override
  String get location => GoRouteData.$location('/video-sources');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $deviceNotSupportedRouteData => GoRouteData.$route(
  path: '/device-not-supported',
  hasOverriddenOnExit: false,
  factory: $DeviceNotSupportedRouteData._fromState,
);

mixin $DeviceNotSupportedRouteData on GoRouteData {
  static DeviceNotSupportedRouteData _fromState(GoRouterState state) =>
      const DeviceNotSupportedRouteData();

  @override
  String get location => GoRouteData.$location('/device-not-supported');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
