import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_indicator_model.dart';
export 'status_indicator_model.dart';

class StatusIndicatorWidget extends StatefulWidget {
  const StatusIndicatorWidget({
    super.key,
    String? status,
  }) : this.status = status ?? 'waiting';

  final String status;

  @override
  State<StatusIndicatorWidget> createState() => _StatusIndicatorWidgetState();
}

class _StatusIndicatorWidgetState extends State<StatusIndicatorWidget> {
  late StatusIndicatorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusIndicatorModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget!.status == 'completed'
            ? Color(0x00000000)
            : Color(0x00000000),
        borderRadius: BorderRadius.circular(0.0),
        shape: BoxShape.rectangle,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
        child: Container(
          child: Text(
            valueOrDefault<String>(
              widget!.status,
              'waiting',
            ),
            style: AppTheme.of(context).labelLarge.override(
                  font: GoogleFonts.robotoMono(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        AppTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: widget!.status == 'completed'
                      ? Color(0x00000000)
                      : Color(0x00000000),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: AppTheme.of(context).labelLarge.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
      ),
    );
  }
}
