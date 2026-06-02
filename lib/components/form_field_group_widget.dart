import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_model.dart';
export 'form_field_group_model.dart';

class FormFieldGroupWidget extends StatefulWidget {
  const FormFieldGroupWidget({
    super.key,
    String? label,
    this.child,
  }) : this.label = label ?? 'NOME COMPLETO';

  final String label;
  final Widget Function()? child;

  @override
  State<FormFieldGroupWidget> createState() => _FormFieldGroupWidgetState();
}

class _FormFieldGroupWidgetState extends State<FormFieldGroupWidget> {
  late FormFieldGroupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          valueOrDefault<String>(
            widget!.label,
            'NOME COMPLETO',
          ),
          style: AppTheme.of(context).labelMedium.override(
                font: GoogleFonts.robotoMono(
                  fontWeight: FontWeight.bold,
                  fontStyle: AppTheme.of(context).labelMedium.fontStyle,
                ),
                color: AppTheme.of(context).primaryText,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontStyle: AppTheme.of(context).labelMedium.fontStyle,
                lineHeight: 1.2,
              ),
        ),
        Builder(builder: (_) {
          return widget.child != null ? widget.child!() : SizedBox.shrink();
        }),
      ].divide(SizedBox(height: 8.0)),
    );
  }
}
