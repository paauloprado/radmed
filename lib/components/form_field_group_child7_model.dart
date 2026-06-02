import '/components/status_selector_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'form_field_group_child7_widget.dart' show FormFieldGroupChild7Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FormFieldGroupChild7Model
    extends AppModel<FormFieldGroupChild7Widget> {

  late StatusSelectorModel statusSelectorModel;

  @override
  void initState(BuildContext context) {
    statusSelectorModel = createModel(context, () => StatusSelectorModel());
  }

  @override
  void dispose() {
    statusSelectorModel.dispose();
  }
}
