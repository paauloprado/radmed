import '/components/button_widget.dart';
import '/components/form_label_widget.dart';
import '/components/status_chip_widget.dart';
import '/components/text_field_widget.dart';
import '/core/drop_down.dart';
import '/core/icon_button.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import '/core/form_field_controller.dart';
import 'dart:ui';
import 'edit_appointment_widget.dart' show EditAppointmentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditAppointmentModel extends AppModel<EditAppointmentWidget> {

  late FormLabelModel formLabelModel1;
  late TextFieldModel textFieldModel1;
  late FormLabelModel formLabelModel2;
  late TextFieldModel textFieldModel2;
  late FormLabelModel formLabelModel3;
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;
  late FormLabelModel formLabelModel4;
  late FormLabelModel formLabelModel5;
  late StatusChipModel statusChipModel1;
  late StatusChipModel statusChipModel2;
  late StatusChipModel statusChipModel3;
  late FormLabelModel formLabelModel6;
  late ButtonModel buttonModel1;
  late ButtonModel buttonModel2;
  late ButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    formLabelModel1 = createModel(context, () => FormLabelModel());
    textFieldModel1 = createModel(context, () => TextFieldModel());
    formLabelModel2 = createModel(context, () => FormLabelModel());
    textFieldModel2 = createModel(context, () => TextFieldModel());
    formLabelModel3 = createModel(context, () => FormLabelModel());
    formLabelModel4 = createModel(context, () => FormLabelModel());
    formLabelModel5 = createModel(context, () => FormLabelModel());
    statusChipModel1 = createModel(context, () => StatusChipModel());
    statusChipModel2 = createModel(context, () => StatusChipModel());
    statusChipModel3 = createModel(context, () => StatusChipModel());
    formLabelModel6 = createModel(context, () => FormLabelModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    formLabelModel1.dispose();
    textFieldModel1.dispose();
    formLabelModel2.dispose();
    textFieldModel2.dispose();
    formLabelModel3.dispose();
    formLabelModel4.dispose();
    formLabelModel5.dispose();
    statusChipModel1.dispose();
    statusChipModel2.dispose();
    statusChipModel3.dispose();
    formLabelModel6.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
