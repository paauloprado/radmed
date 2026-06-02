import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child_model.dart';
export 'form_field_group_child_model.dart';

class FormFieldGroupChildWidget extends StatefulWidget {
  const FormFieldGroupChildWidget({super.key});

  @override
  State<FormFieldGroupChildWidget> createState() =>
      _FormFieldGroupChildWidgetState();
}

class _FormFieldGroupChildWidgetState extends State<FormFieldGroupChildWidget> {
  late FormFieldGroupChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChildModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithModel(
      model: _model.textFieldModel,
      updateCallback: () => safeSetState(() {}),
      child: TextFieldWidget(
        label: '',
        labelPresent: false,
        helper: '',
        helperPresent: false,
        hint: 'Digite o nome do paciente',
        value: '',
        onChange: '',
        onSubmit: '',
        leadingIcon: Icon(
          Icons.person_rounded,
        ),
        leadingIconPresent: true,
        trailingIconPresent: false,
        variant: 'outlined',
        error: false,
      ),
    );
  }
}
