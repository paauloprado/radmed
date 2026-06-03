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

  late FormFieldGroupChildModel childModel1;
  late FormFieldGroupChild2Model childModel2;
  late FormFieldGroupChild3Model childModel3;
  late FormFieldGroupChild4Model childModel4;
  late FormFieldGroupChild5Model childModel5;
  late FormFieldGroupChild6Model childModel6;
  late FormFieldGroupChild8Model childModel8;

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

    childModel1 = createModel(context, () => FormFieldGroupChildModel());
    childModel2 = createModel(context, () => FormFieldGroupChild2Model());
    childModel3 = createModel(context, () => FormFieldGroupChild3Model());
    childModel4 = createModel(context, () => FormFieldGroupChild4Model());
    childModel5 = createModel(context, () => FormFieldGroupChild5Model());
    childModel6 = createModel(context, () => FormFieldGroupChild6Model());
    childModel8 = createModel(context, () => FormFieldGroupChild8Model());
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

    childModel1.dispose();
    childModel2.dispose();
    childModel3.dispose();
    childModel4.dispose();
    childModel5.dispose();
    childModel6.dispose();
    childModel8.dispose();
  }
}
