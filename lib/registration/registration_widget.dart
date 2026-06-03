import '/components/button_widget.dart';
import '/components/form_field_group_child2_widget.dart';
import '/components/form_field_group_child3_widget.dart';
import '/components/form_field_group_child4_widget.dart';
import '/components/form_field_group_child5_widget.dart';
import '/components/form_field_group_child6_widget.dart';
import '/components/form_field_group_child7_widget.dart';
import '/components/form_field_group_child8_widget.dart';
import '/components/form_field_group_child_widget.dart';
import '/components/form_field_group_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '/core/firebase_service.dart';
import 'registration_model.dart';
export 'registration_model.dart';

class RegistrationWidget extends StatefulWidget {
  const RegistrationWidget({super.key});

  static String routeName = 'Registration';
  static String routePath = '/registration';

  @override
  State<RegistrationWidget> createState() => _RegistrationWidgetState();
}

class _RegistrationWidgetState extends State<RegistrationWidget> {
  late RegistrationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RegistrationModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: AppTheme.of(context).primaryBackground,
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16.0),
                    bottomRight: Radius.circular(16.0),
                  ),
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(24.0, 32.0, 24.0, 32.0),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RADLIST // SISTEMA',
                          style:
                              AppTheme.of(context).labelSmall.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: AppTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: AppTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: AppTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                    lineHeight: 1.2,
                                  ),
                        ),
                        Text(
                          'Novo Exame',
                          style: AppTheme.of(context)
                              .headlineMedium
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: AppTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: AppTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: AppTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                                lineHeight: 1.1,
                              ),
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 4.0,
                              height: 20.0,
                              decoration: BoxDecoration(
                                color: AppTheme.of(context).primary,
                                borderRadius: BorderRadius.circular(0.0),
                                shape: BoxShape.rectangle,
                              ),
                            ),
                            Text(
                              'IDENTIFICAÇÃO DO PACIENTE',
                              style: AppTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: AppTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: AppTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: AppTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                    lineHeight: 1.43,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                        wrapWithModel(
                          model: _model.formFieldGroupModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: FormFieldGroupWidget(
                            label: 'NOME COMPLETO',
                            child: () => wrapWithModel(
                              model: _model.childModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: FormFieldGroupChildWidget(),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.formFieldGroupModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: FormFieldGroupWidget(
                                  label: 'ID DO PACIENTE',
                                  child: () => wrapWithModel(
                                    model: _model.childModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: FormFieldGroupChild2Widget(),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.formFieldGroupModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: FormFieldGroupWidget(
                                  label: 'DATA DE NASC.',
                                  child: () => wrapWithModel(
                                    model: _model.childModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: FormFieldGroupChild3Widget(),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 16.0)),
                        ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                    Divider(
                      height: 16.0,
                      thickness: 1.0,
                      indent: 0.0,
                      endIndent: 0.0,
                      color: AppTheme.of(context).alternate,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 4.0,
                              height: 20.0,
                              decoration: BoxDecoration(
                                color: AppTheme.of(context).primary,
                                borderRadius: BorderRadius.circular(0.0),
                                shape: BoxShape.rectangle,
                              ),
                            ),
                            Text(
                              'ESPECIFICAÇÕES DO EXAME',
                              style: AppTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: AppTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: AppTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: AppTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                    lineHeight: 1.43,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                        wrapWithModel(
                          model: _model.formFieldGroupModel4,
                          updateCallback: () => safeSetState(() {}),
                          child: FormFieldGroupWidget(
                            label: 'MODALIDADE / TIPO DE EXAME',
                            child: () => wrapWithModel(
                              model: _model.childModel4,
                              updateCallback: () => safeSetState(() {}),
                              child: FormFieldGroupChild4Widget(),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.formFieldGroupModel5,
                                updateCallback: () => safeSetState(() {}),
                                child: FormFieldGroupWidget(
                                  label: 'HORÁRIO',
                                  child: () => wrapWithModel(
                                    model: _model.childModel5,
                                    updateCallback: () => safeSetState(() {}),
                                    child: FormFieldGroupChild5Widget(),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.formFieldGroupModel6,
                                updateCallback: () => safeSetState(() {}),
                                child: FormFieldGroupWidget(
                                  label: 'SALA',
                                  child: () => wrapWithModel(
                                    model: _model.childModel6,
                                    updateCallback: () => safeSetState(() {}),
                                    child: FormFieldGroupChild6Widget(),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 16.0)),
                        ),
                        wrapWithModel(
                          model: _model.formFieldGroupModel7,
                          updateCallback: () => safeSetState(() {}),
                          child: FormFieldGroupWidget(
                            label: 'STATUS INICIAL',
                            child: () => FormFieldGroupChild7Widget(),
                          ),
                        ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                    wrapWithModel(
                      model: _model.formFieldGroupModel8,
                      updateCallback: () => safeSetState(() {}),
                      child: FormFieldGroupWidget(
                        label: 'OBSERVAÇÕES CLÍNICAS',
                        child: () => wrapWithModel(
                          model: _model.childModel8,
                          updateCallback: () => safeSetState(() {}),
                          child: FormFieldGroupChild8Widget(),
                        ),
                      ),
                    ),
                    Container(
                      height: 32.0,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            final name = _model.childModel1.textFieldModel.inputTextController?.text ?? '';
                            final idCode = _model.childModel2.textFieldModel.inputTextController?.text ?? '';
                            final dob = _model.childModel3.textFieldModel.inputTextController?.text ?? '';
                            final examType = _model.childModel4.dropdownValue ?? 'RAIO-X';
                            final time = _model.childModel5.textFieldModel.inputTextController?.text ?? '';
                            final room = _model.childModel6.textFieldModel.inputTextController?.text ?? '';
                            final notes = _model.childModel8.textFieldModel.inputTextController?.text ?? '';

                            if (name.isEmpty || idCode.isEmpty || examType.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Nome, ID do Paciente e Tipo de Exame são obrigatórios.'),
                                  backgroundColor: AppTheme.of(context).error,
                                ),
                              );
                              return;
                            }

                            try {
                              await FirebaseService.addExam(
                                name: name,
                                idCode: idCode,
                                dateOfBirth: dob.isEmpty ? '12/05/1985' : dob,
                                examType: examType,
                                time: time.isEmpty ? '09:00' : time,
                                room: room.isEmpty ? 'Sala 01' : room,
                                status: 'Aguardando',
                                notes: notes,
                              );
                              
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Exame registrado com sucesso!'),
                                    backgroundColor: AppTheme.of(context).success,
                                  ),
                                );
                                context.safePop();
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Erro ao registrar exame: $e'),
                                    backgroundColor: AppTheme.of(context).error,
                                  ),
                                );
                              }
                            }
                          },
                          child: wrapWithModel(
                            model: _model.buttonModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: ButtonWidget(
                              content: 'REGISTRAR EXAME',
                              icon: Icon(
                                Icons.add_rounded,
                                color: AppTheme.of(context).onPrimary,
                                size: 16.0,
                              ),
                              iconPresent: true,
                              iconEndPresent: false,
                              variant: 'primary',
                              size: 'large',
                              fullWidth: false,
                              loading: false,
                              disabled: false,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            context.safePop();
                          },
                          child: wrapWithModel(
                            model: _model.buttonModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: ButtonWidget(
                              content: 'CANCELAR',
                              iconPresent: false,
                              iconEndPresent: false,
                              variant: 'outline',
                              size: 'large',
                              fullWidth: false,
                              loading: false,
                              disabled: false,
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Container(
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 16.0, 0.0, 16.0),
                        child: Container(
                          child: Container(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Text(
                              'LOCAL: UNIDADE CENTRAL // UTC-3',
                              style: AppTheme.of(context)
                                  .labelSmall
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: AppTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: AppTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: AppTheme.of(context).accent3,
                                    letterSpacing: 0.0,
                                    fontWeight: AppTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: AppTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                    lineHeight: 1.2,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 24.0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
