import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_selector_model.dart';
export 'status_selector_model.dart';

class StatusSelectorWidget extends StatefulWidget {
  const StatusSelectorWidget({
    super.key,
    String? selectedStatus,
  }) : this.selectedStatus = selectedStatus ?? 'AGUARDANDO';

  final String selectedStatus;

  @override
  State<StatusSelectorWidget> createState() => _StatusSelectorWidgetState();
}

class _StatusSelectorWidgetState extends State<StatusSelectorWidget> {
  late StatusSelectorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusSelectorModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.0,
      decoration: BoxDecoration(
        color: AppTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(8.0),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: AppTheme.of(context).alternate,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              flex: 1,
              child: Text(
                valueOrDefault<String>(
                  widget!.selectedStatus,
                  'AGUARDANDO',
                ),
                maxLines: 1,
                style: AppTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.robotoMono(
                        fontWeight: AppTheme.of(context)
                            .bodyMedium
                            .fontWeight,
                        fontStyle:
                            AppTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: AppTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          AppTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          AppTheme.of(context).bodyMedium.fontStyle,
                      lineHeight: 1.2,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              color: AppTheme.of(context).primaryText,
              size: 24.0,
            ),
          ],
        ),
      ),
    );
  }
}
