import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_step_model.dart';
export 'status_step_model.dart';

class StatusStepWidget extends StatefulWidget {
  const StatusStepWidget({
    super.key,
    String? label,
    String? time,
    bool? active,
    bool? completed,
    bool? last,
  })  : this.label = label ?? 'CHECK-IN REALIZADO',
        this.time = time ?? '09:15',
        this.active = active ?? false,
        this.completed = completed ?? true,
        this.last = last ?? false;

  final String label;
  final String time;
  final bool active;
  final bool completed;
  final bool last;

  @override
  State<StatusStepWidget> createState() => _StatusStepWidgetState();
}

class _StatusStepWidgetState extends State<StatusStepWidget> {
  late StatusStepModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusStepModel());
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 28.0,
              height: 28.0,
              decoration: BoxDecoration(
                color: widget!.active
                    ? Color(0x00000000)
                    : AppTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(0.0),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: widget!.active
                      ? Color(0x00000000)
                      : AppTheme.of(context).onPrimaryContainer,
                  width: widget!.active ? 2.0 : 2.0,
                ),
              ),
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Container(
                width: 16.0,
                height: 16.0,
                child: Stack(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  children: [
                    if (widget!.completed ? false : true)
                      Icon(
                        Icons.circle_rounded,
                        color: widget!.active
                            ? Colors.transparent
                            : AppTheme.of(context).onPrimaryContainer,
                        size: 16.0,
                      ),
                  ],
                ),
              ),
            ),
            if (widget!.last ? false : true)
              Container(
                width: 2.0,
                height: 44.0,
                decoration: BoxDecoration(
                  color: () {
                    if (widget!.last) {
                      return Colors.transparent;
                    } else if (widget!.completed) {
                      return AppTheme.of(context).success;
                    } else {
                      return AppTheme.of(context).alternate;
                    }
                  }(),
                  shape: BoxShape.rectangle,
                ),
              ),
          ].divide(SizedBox(height: 0.0)),
        ),
        Expanded(
          flex: 1,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                valueOrDefault<String>(
                  widget!.label,
                  'CHECK-IN REALIZADO',
                ),
                style: AppTheme.of(context).labelLarge.override(
                      font: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            AppTheme.of(context).labelLarge.fontStyle,
                      ),
                      color: widget!.active
                          ? Colors.transparent
                          : AppTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          AppTheme.of(context).labelLarge.fontStyle,
                      lineHeight: 1.2,
                    ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.time,
                  '09:15',
                ),
                style: AppTheme.of(context).bodySmall.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            AppTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            AppTheme.of(context).bodySmall.fontStyle,
                      ),
                      color: AppTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          AppTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          AppTheme.of(context).bodySmall.fontStyle,
                      lineHeight: 1.4,
                    ),
              ),
            ].divide(SizedBox(height: 4.0)),
          ),
        ),
      ].divide(SizedBox(width: 16.0)),
    );
  }
}
