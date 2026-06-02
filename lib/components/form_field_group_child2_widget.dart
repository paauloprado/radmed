import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child2_model.dart';
export 'form_field_group_child2_model.dart';

class FormFieldGroupChild2Widget extends StatefulWidget {
  const FormFieldGroupChild2Widget({super.key});

  @override
  State<FormFieldGroupChild2Widget> createState() =>
      _FormFieldGroupChild2WidgetState();
}

class _FormFieldGroupChild2WidgetState
    extends State<FormFieldGroupChild2Widget> {
  late FormFieldGroupChild2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild2Model());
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
        hint: 'PRONT-0000',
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
