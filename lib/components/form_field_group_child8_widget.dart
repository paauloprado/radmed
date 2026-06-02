import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child8_model.dart';
export 'form_field_group_child8_model.dart';

class FormFieldGroupChild8Widget extends StatefulWidget {
  const FormFieldGroupChild8Widget({super.key});

  @override
  State<FormFieldGroupChild8Widget> createState() =>
      _FormFieldGroupChild8WidgetState();
}

class _FormFieldGroupChild8WidgetState
    extends State<FormFieldGroupChild8Widget> {
  late FormFieldGroupChild8Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild8Model());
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
        hint: 'Adicione dados clínicos relevantes...',
        value: '',
        onChange: '',
        onSubmit: '',
        leadingIconPresent: false,
        trailingIconPresent: false,
        variant: 'outlined',
        error: false,
      ),
    );
  }
}
