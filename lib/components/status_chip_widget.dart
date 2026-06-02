import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_chip_model.dart';
export 'status_chip_model.dart';

class StatusChipWidget extends StatefulWidget {
  const StatusChipWidget({
    super.key,
    String? color,
    String? label,
    bool? selected,
  })  : this.color = color ?? 'warning',
        this.label = label ?? 'AGUARDANDO',
        this.selected = selected ?? false;

  final String color;
  final String label;
  final bool selected;

  @override
  State<StatusChipWidget> createState() => _StatusChipWidgetState();
}

class _StatusChipWidgetState extends State<StatusChipWidget> {
  late StatusChipModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusChipModel());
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
        color: widget!.selected
            ? Color(0x00000000)
            : AppTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: widget!.selected
              ? AppTheme.of(context).primary
              : AppTheme.of(context).alternate,
          width: widget!.selected ? 1.0 : 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
        child: Container(
          child: Text(
            valueOrDefault<String>(
              widget!.label,
              'AGUARDANDO',
            ),
            style: AppTheme.of(context).labelMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        AppTheme.of(context).labelMedium.fontStyle,
                  ),
                  color: widget!.selected
                      ? AppTheme.of(context).onPrimary
                      : AppTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                  fontStyle: AppTheme.of(context).labelMedium.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
      ),
    );
  }
}
