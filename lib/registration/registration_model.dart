import '/components/button_widget.dart';
import '/components/form_field_group_child2_widget.dart';
import '/components/form_field_group_child3_widget.dart';
import '/components/form_field_group_child4_widget.dart';
import '/components/form_field_group_child5_widget.dart';
import '/components/form_field_group_child6_widget.dart';
import '/components/form_field_group_child7_widget.dart';
import '/components/form_field_group_child8_widget.dart';
import '/components/form_field_group_child_widget.dart';
import '/components/form_field_group_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'registration_widget.dart' show RegistrationWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrationModel extends AppModel<RegistrationWidget> {

  late FormFieldGroupModel formFieldGroupModel1;
  late FormFieldGroupModel formFieldGroupModel2;
  late FormFieldGroupModel formFieldGroupModel3;
  late FormFieldGroupModel formFieldGroupModel4;
  late FormFieldGroupModel formFieldGroupModel5;
  late FormFieldGroupModel formFieldGroupModel6;
  late FormFieldGroupModel formFieldGroupModel7;
  late FormFieldGroupModel formFieldGroupModel8;
  late ButtonModel buttonModel1;
  late ButtonModel buttonModel2;

  @override
  void initState(BuildContext context) {
    formFieldGroupModel1 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel2 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel3 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel4 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel5 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel6 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel7 = createModel(context, () => FormFieldGroupModel());
    formFieldGroupModel8 = createModel(context, () => FormFieldGroupModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    formFieldGroupModel1.dispose();
    formFieldGroupModel2.dispose();
    formFieldGroupModel3.dispose();
    formFieldGroupModel4.dispose();
    formFieldGroupModel5.dispose();
    formFieldGroupModel6.dispose();
    formFieldGroupModel7.dispose();
    formFieldGroupModel8.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
