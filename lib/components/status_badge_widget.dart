import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_badge_model.dart';
export 'status_badge_model.dart';

class StatusBadgeWidget extends StatefulWidget {
  const StatusBadgeWidget({
    super.key,
    String? status,
  }) : this.status = status ?? 'done';

  final String status;

  @override
  State<StatusBadgeWidget> createState() => _StatusBadgeWidgetState();
}

class _StatusBadgeWidgetState extends State<StatusBadgeWidget> {
  late StatusBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusBadgeModel());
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
        color: () {
          if (widget!.status == 'in_progress') {
            return Color(0x00000000);
          } else if (widget!.status == 'em_andamento') {
            return AppTheme.of(context).primaryContainer;
          } else if (widget!.status == 'Concluído') {
            return AppTheme.of(context).success;
          } else {
            return AppTheme.of(context).surfaceVariant;
          }
        }(),
        borderRadius: BorderRadius.circular(0.0),
        shape: BoxShape.rectangle,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
        child: Container(
          child: Text(
            valueOrDefault<String>(
              widget!.status,
              'done',
            ),
            style: AppTheme.of(context).labelSmall.override(
                  font: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        AppTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: () {
                    if (widget!.status == 'em_andamento') {
                      return AppTheme.of(context).onPrimaryContainer;
                    } else if (widget!.status == 'Concluído') {
                      return AppTheme.of(context).onSuccess;
                    } else {
                      return AppTheme.of(context).onSurfaceVariant;
                    }
                  }(),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: AppTheme.of(context).labelSmall.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
      ),
    );
  }
}
