import '/components/button_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'action_block_child3_model.dart';
export 'action_block_child3_model.dart';

class ActionBlockChild3Widget extends StatefulWidget {
  const ActionBlockChild3Widget({super.key});

  @override
  State<ActionBlockChild3Widget> createState() =>
      _ActionBlockChild3WidgetState();
}

class _ActionBlockChild3WidgetState extends State<ActionBlockChild3Widget> {
  late ActionBlockChild3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActionBlockChild3Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: wrapWithModel(
            model: _model.buttonModel1,
            updateCallback: () => safeSetState(() {}),
            child: ButtonWidget(
              content: 'ATRASO',
              icon: Icon(
                Icons.timer_rounded,
                color: AppTheme.of(context).onSecondary,
                size: 16.0,
              ),
              iconPresent: true,
              iconEndPresent: false,
              variant: 'secondary',
              size: 'medium',
              fullWidth: false,
              loading: false,
              disabled: false,
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: wrapWithModel(
            model: _model.buttonModel2,
            updateCallback: () => safeSetState(() {}),
            child: ButtonWidget(
              content: 'CANCELAR',
              icon: Icon(
                Icons.close_rounded,
                color: AppTheme.of(context).onError,
                size: 16.0,
              ),
              iconPresent: true,
              iconEndPresent: false,
              variant: 'destructive',
              size: 'medium',
              fullWidth: false,
              loading: false,
              disabled: false,
            ),
          ),
        ),
      ].divide(SizedBox(width: 12.0)),
    );
  }
}
