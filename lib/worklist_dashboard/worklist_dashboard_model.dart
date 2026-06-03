import '/components/patient_card_widget.dart';
import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'worklist_dashboard_widget.dart' show WorklistDashboardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class WorklistDashboardModel extends AppModel<WorklistDashboardWidget> {

  late TextFieldModel textFieldModel;
  late FlutterFlowDynamicModels<PatientCardModel> patientCardModels;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextFieldModel());
    patientCardModels = FlutterFlowDynamicModels(() => PatientCardModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    patientCardModels.dispose();
  }
}
