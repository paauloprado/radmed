import '/components/button_widget.dart';
import '/components/status_badge_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'patient_card_widget.dart' show PatientCardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PatientCardModel extends AppModel<PatientCardWidget> {

  late StatusBadgeModel statusBadgeModel;
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    statusBadgeModel = createModel(context, () => StatusBadgeModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    statusBadgeModel.dispose();
    buttonModel.dispose();
  }
}
