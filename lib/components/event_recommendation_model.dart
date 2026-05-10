import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'event_recommendation_widget.dart' show EventRecommendationWidget;
import 'package:flutter/material.dart';

class EventRecommendationModel
    extends FlutterFlowModel<EventRecommendationWidget> {
  ///  Local state fields for this component.

  bool hasRequestedRecommendations = false;

  bool isLoadingRecommendations = false;

  bool hasRecommendationError = false;

  List<String> recommendedIds = [];
  void addToRecommendedIds(String item) => recommendedIds.add(item);
  void removeFromRecommendedIds(String item) => recommendedIds.remove(item);
  void removeAtIndexFromRecommendedIds(int index) =>
      recommendedIds.removeAt(index);
  void insertAtIndexInRecommendedIds(int index, String item) =>
      recommendedIds.insert(index, item);
  void updateRecommendedIdsAtIndex(int index, Function(String) updateFn) =>
      recommendedIds[index] = updateFn(recommendedIds[index]);

  List<EventRecord> recommendedEvents = [];
  void addToRecommendedEvents(EventRecord item) => recommendedEvents.add(item);
  void removeFromRecommendedEvents(EventRecord item) =>
      recommendedEvents.remove(item);
  void removeAtIndexFromRecommendedEvents(int index) =>
      recommendedEvents.removeAt(index);
  void insertAtIndexInRecommendedEvents(int index, EventRecord item) =>
      recommendedEvents.insert(index, item);
  void updateRecommendedEventsAtIndex(
          int index, Function(EventRecord) updateFn) =>
      recommendedEvents[index] = updateFn(recommendedEvents[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for EventTypeDropdown widget.
  String? eventTypeDropdownValue;
  FormFieldController<String>? eventTypeDropdownValueController;
  // State field(s) for CityField widget.
  FocusNode? cityFieldFocusNode;
  TextEditingController? cityFieldTextController;
  String? Function(BuildContext, String?)? cityFieldTextControllerValidator;
  // State field(s) for TimeframeDropdown widget.
  String? timeframeDropdownValue;
  FormFieldController<String>? timeframeDropdownValueController;
  // Stores action output result for [Backend Call - API (recommendEvent)] action in Button widget.
  ApiCallResponse? apiResultg5c;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    cityFieldFocusNode?.dispose();
    cityFieldTextController?.dispose();
  }
}
