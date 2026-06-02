import '/components/status_selector_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child7_model.dart';
export 'form_field_group_child7_model.dart';

class FormFieldGroupChild7Widget extends StatefulWidget {
  const FormFieldGroupChild7Widget({super.key});

  @override
  State<FormFieldGroupChild7Widget> createState() =>
      _FormFieldGroupChild7WidgetState();
}

class _FormFieldGroupChild7WidgetState
    extends State<FormFieldGroupChild7Widget> {
  late FormFieldGroupChild7Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild7Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithModel(
      model: _model.statusSelectorModel,
      updateCallback: () => safeSetState(() {}),
      child: StatusSelectorWidget(
        selectedStatus: 'AGUARDANDO',
      ),
    );
  }
}
