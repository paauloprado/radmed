import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_label_model.dart';
export 'form_label_model.dart';

class FormLabelWidget extends StatefulWidget {
  const FormLabelWidget({
    super.key,
    String? label,
  }) : this.label = label ?? 'NOME DO PACIENTE';

  final String label;

  @override
  State<FormLabelWidget> createState() => _FormLabelWidgetState();
}

class _FormLabelWidgetState extends State<FormLabelWidget> {
  late FormLabelModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormLabelModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      valueOrDefault<String>(
        widget!.label,
        'NOME DO PACIENTE',
      ),
      style: AppTheme.of(context).labelLarge.override(
            font: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontStyle: AppTheme.of(context).labelLarge.fontStyle,
            ),
            color: AppTheme.of(context).primaryText,
            letterSpacing: 0.0,
            fontWeight: FontWeight.w600,
            fontStyle: AppTheme.of(context).labelLarge.fontStyle,
            lineHeight: 1.2,
          ),
    );
  }
}
