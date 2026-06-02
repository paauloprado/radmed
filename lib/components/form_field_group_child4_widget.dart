import '/core/drop_down.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import '/core/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_field_group_child4_model.dart';
export 'form_field_group_child4_model.dart';

class FormFieldGroupChild4Widget extends StatefulWidget {
  const FormFieldGroupChild4Widget({super.key});

  @override
  State<FormFieldGroupChild4Widget> createState() =>
      _FormFieldGroupChild4WidgetState();
}

class _FormFieldGroupChild4WidgetState
    extends State<FormFieldGroupChild4Widget> {
  late FormFieldGroupChild4Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldGroupChild4Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppDropDown<String>(
      controller: _model.dropdownValueController ??=
          FormFieldController<String>(
        _model.dropdownValue ??= 'RAIO-X',
      ),
      options: ['RAIO-X', 'TOMOGRAFIA', 'RESSONÂNCIA', 'ULTRASSOM'],
      onChanged: (val) => safeSetState(() => _model.dropdownValue = val),
      width: double.infinity,
      height: 46.0,
      textStyle: AppTheme.of(context).bodyMedium.override(
            font: GoogleFonts.poppins(
              fontWeight: AppTheme.of(context).bodyMedium.fontWeight,
              fontStyle: AppTheme.of(context).bodyMedium.fontStyle,
            ),
            letterSpacing: 0.0,
            fontWeight: AppTheme.of(context).bodyMedium.fontWeight,
            fontStyle: AppTheme.of(context).bodyMedium.fontStyle,
            lineHeight: 1.2,
          ),
      hintText: 'Selecione a modalidade',
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppTheme.of(context).secondaryText,
        size: 24.0,
      ),
      fillColor: AppTheme.of(context).secondaryBackground,
      elevation: 2.0,
      borderColor: AppTheme.of(context).alternate,
      borderWidth: 1.0,
      borderRadius: 8.0,
      margin: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      hidesUnderline: true,
      isOverButton: false,
      isSearchable: false,
      isMultiSelect: false,
    );
  }
}
