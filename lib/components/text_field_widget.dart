import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'text_field_model.dart';
export 'text_field_model.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({
    super.key,
    String? label,
    bool? labelPresent,
    String? helper,
    bool? helperPresent,
    String? hint,
    String? value,
    String? onChange,
    String? onSubmit,
    this.leadingIcon,
    bool? leadingIconPresent,
    this.trailingIcon,
    bool? trailingIconPresent,
    String? variant,
    bool? error,
    bool? obscureText,
  })  : this.label = label ?? '',
        this.labelPresent = labelPresent ?? false,
        this.helper = helper ?? '',
        this.helperPresent = helperPresent ?? false,
        this.hint = hint ?? 'Digite seu código ID',
        this.value = value ?? '',
        this.onChange = onChange ?? '',
        this.onSubmit = onSubmit ?? '',
        this.leadingIconPresent = leadingIconPresent ?? true,
        this.trailingIconPresent = trailingIconPresent ?? false,
        this.variant = variant ?? 'outlined',
        this.error = error ?? false,
        this.obscureText = obscureText ?? false;

  final String label;
  final bool labelPresent;
  final String helper;
  final bool helperPresent;
  final String hint;
  final String value;
  final String onChange;
  final String onSubmit;
  final Widget? leadingIcon;
  final bool leadingIconPresent;
  final Widget? trailingIcon;
  final bool trailingIconPresent;
  final String variant;
  final bool error;
  final bool obscureText;

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  late TextFieldModel _model;
  bool _obscureText = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextFieldModel());

    _model.inputTextController ??= TextEditingController(text: widget!.value);
    _model.inputFocusNode ??= FocusNode();
    _obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (valueOrDefault<bool>(
            widget!.labelPresent,
            false,
          ))
            Text(
              widget!.label,
              style: AppTheme.of(context).labelMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight:
                          AppTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          AppTheme.of(context).labelMedium.fontStyle,
                    ),
                    color: widget!.error
                        ? AppTheme.of(context).error
                        : AppTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        AppTheme.of(context).labelMedium.fontWeight,
                    fontStyle:
                        AppTheme.of(context).labelMedium.fontStyle,
                    lineHeight: 1.2,
                  ),
            ),
          Container(
            height: 46.0,
            decoration: BoxDecoration(
              color: () {
                if (widget!.variant == 'filled') {
                  return AppTheme.of(context).secondaryBackground;
                } else if (widget!.variant == 'ghost') {
                  return Colors.transparent;
                } else {
                  return Colors.transparent;
                }
              }(),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(valueOrDefault<double>(
                  () {
                    if (widget!.variant == 'filled') {
                      return 8.0;
                    } else if (widget!.variant == 'ghost') {
                      return 8.0;
                    } else {
                      return 8.0;
                    }
                  }(),
                  0.0,
                )),
                topRight: Radius.circular(valueOrDefault<double>(
                  () {
                    if (widget!.variant == 'filled') {
                      return 8.0;
                    } else if (widget!.variant == 'ghost') {
                      return 8.0;
                    } else {
                      return 8.0;
                    }
                  }(),
                  0.0,
                )),
                bottomLeft: Radius.circular(valueOrDefault<double>(
                  () {
                    if (widget!.variant == 'filled') {
                      return 8.0;
                    } else if (widget!.variant == 'ghost') {
                      return 8.0;
                    } else {
                      return 8.0;
                    }
                  }(),
                  0.0,
                )),
                bottomRight: Radius.circular(valueOrDefault<double>(
                  () {
                    if (widget!.variant == 'filled') {
                      return 8.0;
                    } else if (widget!.variant == 'ghost') {
                      return 8.0;
                    } else {
                      return 8.0;
                    }
                  }(),
                  0.0,
                )),
              ),
              shape: BoxShape.rectangle,
              border: Border.all(
                color: () {
                  if (widget!.error) {
                    return AppTheme.of(context).error;
                  } else if (widget!.variant == 'filled') {
                    return Colors.transparent;
                  } else if (widget!.variant == 'ghost') {
                    return Colors.transparent;
                  } else {
                    return AppTheme.of(context).alternate;
                  }
                }(),
                width: () {
                  if (widget!.error) {
                    return 1.0;
                  } else if (widget!.variant == 'filled') {
                    return 1.0;
                  } else if (widget!.variant == 'ghost') {
                    return 0.0;
                  } else {
                    return 1.0;
                  }
                }(),
              ),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (valueOrDefault<bool>(
                    widget!.leadingIconPresent,
                    true,
                  ) && widget!.leadingIcon != null) ...[
                    IconTheme.merge(
                      data: IconThemeData(
                        color: AppTheme.of(context).secondaryText,
                        size: 20.0,
                      ),
                      child: widget!.leadingIcon!,
                    ),
                    const SizedBox(width: 8.0),
                  ],
                  Expanded(
                    flex: 1,
                    child: TextFormField(
                      controller: _model.inputTextController,
                      focusNode: _model.inputFocusNode,
                      obscureText: _obscureText,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: AppTheme.of(context).primary,
                      cursorHeight: 18.0,
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                        hintText: valueOrDefault<String>(
                          widget!.hint,
                          'Digite seu código ID',
                        ),
                        hintStyle: AppTheme.of(context)
                            .bodyMedium
                            .override(
                              font: GoogleFonts.poppins(
                                fontWeight: AppTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: AppTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: () {
                                if (widget!.variant == 'filled') {
                                  return AppTheme.of(context).accent3;
                                } else if (widget!.variant == 'ghost') {
                                  return AppTheme.of(context).accent3;
                                } else {
                                  return AppTheme.of(context).accent3;
                                }
                              }(),
                              letterSpacing: 0.0,
                              fontWeight: AppTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: AppTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                              lineHeight: 1.2,
                            ),
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                      ),
                      style: AppTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: AppTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: AppTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: () {
                              if (widget!.variant == 'filled') {
                                return AppTheme.of(context).primaryText;
                              } else if (widget!.variant == 'ghost') {
                                return AppTheme.of(context).primaryText;
                              } else {
                                return AppTheme.of(context).primaryText;
                              }
                            }(),
                            letterSpacing: 0.0,
                            fontWeight: AppTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: AppTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                            lineHeight: 1.2,
                          ),
                      validator: _model.inputTextControllerValidator
                          .asValidator(context),
                    ),
                  ),
                  if (valueOrDefault<bool>(
                    widget!.trailingIconPresent,
                    false,
                  ) && (widget!.trailingIcon != null || widget!.obscureText)) ...[
                    const SizedBox(width: 8.0),
                    GestureDetector(
                      onTap: () {
                        if (widget!.obscureText) {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        }
                      },
                      child: IconTheme.merge(
                        data: IconThemeData(
                          color: AppTheme.of(context).secondaryText,
                          size: 20.0,
                        ),
                        child: widget!.obscureText
                            ? Icon(_obscureText
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded)
                            : widget!.trailingIcon!,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (valueOrDefault<bool>(
            widget!.helperPresent,
            false,
          ))
            Text(
              widget!.helper,
              style: AppTheme.of(context).bodySmall.override(
                    font: GoogleFonts.poppins(
                      fontWeight:
                          AppTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          AppTheme.of(context).bodySmall.fontStyle,
                    ),
                    color: widget!.error
                        ? AppTheme.of(context).error
                        : AppTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        AppTheme.of(context).bodySmall.fontWeight,
                    fontStyle: AppTheme.of(context).bodySmall.fontStyle,
                    lineHeight: 1.4,
                  ),
            ),
        ].divide(SizedBox(height: 6.0)),
      ),
    );
  }
}
