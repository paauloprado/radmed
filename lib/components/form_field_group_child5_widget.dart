import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child5_model.dart';
export 'form_field_group_child5_model.dart';

class FormFieldGroupChild5Widget extends StatefulWidget {
  const FormFieldGroupChild5Widget({super.key});

  @override
  State<FormFieldGroupChild5Widget> createState() =>
      _FormFieldGroupChild5WidgetState();
}

class _FormFieldGroupChild5WidgetState
    extends State<FormFieldGroupChild5Widget> {
  late FormFieldGroupChild5Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild5Model());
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
        hint: '00:00',
        value: '',
        onChange: '',
        onSubmit: '',
        leadingIcon: Icon(
          Icons.schedule_rounded,
        ),
        leadingIconPresent: true,
        trailingIconPresent: false,
        variant: 'outlined',
        error: false,
      ),
    );
  }
}
