import '/components/action_block_child2_widget.dart';
import '/components/action_block_child3_widget.dart';
import '/components/action_block_child_widget.dart';
import '/components/action_block_widget.dart';
import '/components/status_step_widget.dart';
import '/core/icon_button.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'status_management_widget.dart' show StatusManagementWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class StatusManagementModel extends AppModel<StatusManagementWidget> {

  late StatusStepModel statusStepModel1;
  late StatusStepModel statusStepModel2;
  late StatusStepModel statusStepModel3;
  late StatusStepModel statusStepModel4;
  late ActionBlockModel actionBlockModel1;
  late ActionBlockModel actionBlockModel2;
  late ActionBlockModel actionBlockModel3;

  @override
  void initState(BuildContext context) {
    statusStepModel1 = createModel(context, () => StatusStepModel());
    statusStepModel2 = createModel(context, () => StatusStepModel());
    statusStepModel3 = createModel(context, () => StatusStepModel());
    statusStepModel4 = createModel(context, () => StatusStepModel());
    actionBlockModel1 = createModel(context, () => ActionBlockModel());
    actionBlockModel2 = createModel(context, () => ActionBlockModel());
    actionBlockModel3 = createModel(context, () => ActionBlockModel());
  }

  @override
  void dispose() {
    statusStepModel1.dispose();
    statusStepModel2.dispose();
    statusStepModel3.dispose();
    statusStepModel4.dispose();
    actionBlockModel1.dispose();
    actionBlockModel2.dispose();
    actionBlockModel3.dispose();
  }
}
