import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child6_model.dart';
export 'form_field_group_child6_model.dart';

class FormFieldGroupChild6Widget extends StatefulWidget {
  const FormFieldGroupChild6Widget({super.key});

  @override
  State<FormFieldGroupChild6Widget> createState() =>
      _FormFieldGroupChild6WidgetState();
}

class _FormFieldGroupChild6WidgetState
    extends State<FormFieldGroupChild6Widget> {
  late FormFieldGroupChild6Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild6Model());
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
        hint: 'A-102',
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
