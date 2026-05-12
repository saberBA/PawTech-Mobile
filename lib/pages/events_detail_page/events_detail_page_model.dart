import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'events_detail_page_widget.dart' show EventsDetailPageWidget;
import 'package:flutter/material.dart';

class EventsDetailPageModel extends FlutterFlowModel<EventsDetailPageWidget> {
  ///  Local state fields for this page.
  /// weather api loader
  bool weatherLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (EventWeather)] action in EventsDetailPage widget.
  ApiCallResponse? apiResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
