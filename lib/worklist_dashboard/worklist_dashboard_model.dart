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
  late PatientCardModel patientCardModel1;
  late PatientCardModel patientCardModel2;
  late PatientCardModel patientCardModel3;
  late PatientCardModel patientCardModel4;
  late PatientCardModel patientCardModel5;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextFieldModel());
    patientCardModel1 = createModel(context, () => PatientCardModel());
    patientCardModel2 = createModel(context, () => PatientCardModel());
    patientCardModel3 = createModel(context, () => PatientCardModel());
    patientCardModel4 = createModel(context, () => PatientCardModel());
    patientCardModel5 = createModel(context, () => PatientCardModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    patientCardModel1.dispose();
    patientCardModel2.dispose();
    patientCardModel3.dispose();
    patientCardModel4.dispose();
    patientCardModel5.dispose();
  }
}
