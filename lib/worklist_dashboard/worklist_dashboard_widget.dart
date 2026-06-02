import '/components/patient_card_widget.dart';
import '/components/text_field_widget.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'worklist_dashboard_model.dart';
export 'worklist_dashboard_model.dart';

class WorklistDashboardWidget extends StatefulWidget {
  const WorklistDashboardWidget({super.key});

  static String routeName = 'WorklistDashboard';
  static String routePath = '/worklistDashboard';

  @override
  State<WorklistDashboardWidget> createState() =>
      _WorklistDashboardWidgetState();
}

class _WorklistDashboardWidgetState extends State<WorklistDashboardWidget> {
  late WorklistDashboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WorklistDashboardModel());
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
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            context.pushNamed(RegistrationWidget.routeName);
          },
          backgroundColor: AppTheme.of(context).primary,
          icon: Icon(
            Icons.add_rounded,
            color: AppTheme.of(context).onPrimary,
            size: 24.0,
          ),
          elevation: 0.0,
          label: Text(
            'NOVA ENTRADA',
            style: AppTheme.of(context).labelLarge.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        AppTheme.of(context).labelLarge.fontWeight,
                    fontStyle:
                        AppTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: AppTheme.of(context).onPrimary,
                  letterSpacing: 0.0,
                  fontWeight:
                      AppTheme.of(context).labelLarge.fontWeight,
                  fontStyle: AppTheme.of(context).labelLarge.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                child: Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 1,
                        child: wrapWithModel(
                          model: _model.textFieldModel,
                          updateCallback: () => safeSetState(() {}),
                          child: TextFieldWidget(
                            label: '',
                            labelPresent: false,
                            helper: '',
                            helperPresent: false,
                            hint: 'Buscar por ID do Paciente',
                            value: '',
                            onChange: '',
                            onSubmit: '',
                            leadingIcon: Icon(
                              Icons.search_rounded,
                            ),
                            leadingIconPresent: true,
                            trailingIconPresent: false,
                            variant: 'outlined',
                            error: false,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: AppTheme.of(context).primaryContainer,
                          borderRadius: BorderRadius.circular(16.0),
                          shape: BoxShape.rectangle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Container(
                            child: Container(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Icon(
                                Icons.tune_rounded,
                                color: AppTheme.of(context).onPrimary,
                                size: 24.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 16.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(16.0),
                        shape: BoxShape.rectangle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Container(
                          child: Container(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'TOTAL',
                                  style: AppTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .secondaryText,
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
                                Text(
                                  '12',
                                  style: AppTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: AppTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(16.0),
                        shape: BoxShape.rectangle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Container(
                          child: Container(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'PENDENTE',
                                  style: AppTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .secondaryText,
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
                                Text(
                                  '05',
                                  style: AppTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .onBackground,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: AppTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.of(context).primaryContainer,
                        borderRadius: BorderRadius.circular(16.0),
                        shape: BoxShape.rectangle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Container(
                          child: Container(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'ATIVO',
                                  style: AppTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .onPrimary,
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
                                Text(
                                  '01',
                                  style: AppTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .primary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: AppTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Container(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 12.0),
                                child: Container(
                                  child: Text(
                                    'FILA EM TEMPO REAL',
                                    style: AppTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                AppTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                AppTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: AppTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                          lineHeight: 1.2,
                                        ),
                                  ),
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(
                                    StatusManagementWidget.routeName,
                                    queryParameters: {
                                      'name': 'KARLSSON, ERIK',
                                      'idCode': '882-09',
                                      'examType': 'RAIO-X TÓRAX',
                                      'status': 'Em Andamento',
                                      'time': '09:15',
                                    }.withoutNulls,
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.patientCardModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PatientCardWidget(
                                    examType: 'RAIO-X TÓRAX',
                                    idCode: '882-09',
                                    name: 'KARLSSON, ERIK',
                                    status: 'Em Andamento',
                                    time: '09:15',
                                  ),
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(
                                    StatusManagementWidget.routeName,
                                    queryParameters: {
                                      'name': 'CHEN, WEI',
                                      'idCode': '441-12',
                                      'examType': 'TOMOGRAFIA ABDOMEN',
                                      'status': 'Aguardando',
                                      'time': '09:45',
                                    }.withoutNulls,
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.patientCardModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PatientCardWidget(
                                    examType: 'TOMOGRAFIA ABDOMEN',
                                    idCode: '441-12',
                                    name: 'CHEN, WEI',
                                    status: 'Aguardando',
                                    time: '09:45',
                                  ),
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(
                                    StatusManagementWidget.routeName,
                                    queryParameters: {
                                      'name': 'O\'CONNOR, SARAH',
                                      'idCode': '102-55',
                                      'examType': 'RM JOELHO',
                                      'status': 'Aguardando',
                                      'time': '10:00',
                                    }.withoutNulls,
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.patientCardModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PatientCardWidget(
                                    examType: 'RM JOELHO',
                                    idCode: '102-55',
                                    name: 'O\'CONNOR, SARAH',
                                    status: 'Aguardando',
                                    time: '10:00',
                                  ),
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(
                                    StatusManagementWidget.routeName,
                                    queryParameters: {
                                      'name': 'AMUNDSEN, ROALD',
                                      'idCode': '001-90',
                                      'examType': 'ULTRASSONOGRAFIA',
                                      'status': 'Concluído',
                                      'time': '08:30',
                                    }.withoutNulls,
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.patientCardModel4,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PatientCardWidget(
                                    examType: 'ULTRASSONOGRAFIA',
                                    idCode: '001-90',
                                    name: 'AMUNDSEN, ROALD',
                                    status: 'Concluído',
                                    time: '08:30',
                                  ),
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(
                                    StatusManagementWidget.routeName,
                                    queryParameters: {
                                      'name': 'SATO, YUKI',
                                      'idCode': '339-21',
                                      'examType': 'RAIO-X MÃO',
                                      'status': 'Aguardando',
                                      'time': '10:30',
                                    }.withoutNulls,
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.patientCardModel5,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PatientCardWidget(
                                    examType: 'RAIO-X MÃO',
                                    idCode: '339-21',
                                    name: 'SATO, YUKI',
                                    status: 'Aguardando',
                                    time: '10:30',
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
