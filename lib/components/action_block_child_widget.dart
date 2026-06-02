import '/components/button_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'action_block_child_model.dart';
export 'action_block_child_model.dart';

class ActionBlockChildWidget extends StatefulWidget {
  const ActionBlockChildWidget({super.key});

  @override
  State<ActionBlockChildWidget> createState() => _ActionBlockChildWidgetState();
}

class _ActionBlockChildWidgetState extends State<ActionBlockChildWidget> {
  late ActionBlockChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActionBlockChildModel());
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
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        wrapWithModel(
          model: _model.buttonModel,
          updateCallback: () => safeSetState(() {}),
          child: ButtonWidget(
            content: 'INICIAR PROCEDIMENTO',
            icon: Icon(
              Icons.play_arrow_rounded,
              color: AppTheme.of(context).onPrimary,
              size: 16.0,
            ),
            iconPresent: true,
            iconEndPresent: false,
            variant: 'primary',
            size: 'medium',
            fullWidth: false,
            loading: false,
            disabled: false,
          ),
        ),
        Text(
          'Duração estimada: 15-20 min',
          textAlign: TextAlign.center,
          style: AppTheme.of(context).bodySmall.override(
                font: GoogleFonts.poppins(
                  fontWeight: AppTheme.of(context).bodySmall.fontWeight,
                  fontStyle: AppTheme.of(context).bodySmall.fontStyle,
                ),
                color: AppTheme.of(context).secondaryText,
                letterSpacing: 0.0,
                fontWeight: AppTheme.of(context).bodySmall.fontWeight,
                fontStyle: AppTheme.of(context).bodySmall.fontStyle,
                lineHeight: 1.4,
              ),
        ),
      ].divide(SizedBox(height: 12.0)),
    );
  }
}
