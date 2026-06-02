import '/core/drop_down.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import '/core/form_field_controller.dart';
import 'form_field_group_child4_widget.dart' show FormFieldGroupChild4Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FormFieldGroupChild4Model
    extends AppModel<FormFieldGroupChild4Widget> {

  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
