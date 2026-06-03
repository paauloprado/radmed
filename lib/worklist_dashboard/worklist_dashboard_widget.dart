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
import 'package:firebase_database/firebase_database.dart';
import '/core/firebase_service.dart';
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
            StreamBuilder<DatabaseEvent>(
              stream: FirebaseService.getExamsStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                
                if (snapshot.hasError) {
                  return Expanded(
                    child: Center(
                      child: Text('Erro: ${snapshot.error}'),
                    ),
                  );
                }

                final List<Map<String, dynamic>> exams = [];
                
                if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                  final data = snapshot.data!.snapshot.value;
                  if (data is Map) {
                    data.forEach((key, value) {
                      if (value is Map) {
                        exams.add({
                          'key': key.toString(),
                          ...Map<String, dynamic>.from(value),
                        });
                      }
                    });
                  }
                }

                // Sorting: by time or name
                exams.sort((a, b) => (a['time'] ?? '').compareTo(b['time'] ?? ''));

                // Dynamic stats
                final int totalCount = exams.length;
                final int pendingCount = exams.where((e) => e['status'] == 'Aguardando').length;
                final int activeCount = exams.where((e) => e['status'] == 'Em Andamento').length;

                final String totalStr = totalCount < 10 ? '0$totalCount' : '$totalCount';
                final String pendingStr = pendingCount < 10 ? '0$pendingCount' : '$pendingCount';
                final String activeStr = activeCount < 10 ? '0$activeCount' : '$activeCount';

                // Filter by search text (Patient ID or Name)
                final String query = _model.textFieldModel.inputTextController?.text.toLowerCase() ?? '';
                final List<Map<String, dynamic>> filteredExams = query.isEmpty 
                    ? exams 
                    : exams.where((e) => 
                        (e['idCode'] ?? '').toLowerCase().contains(query) ||
                        (e['name'] ?? '').toLowerCase().contains(query)
                      ).toList();

                return Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                                            totalStr,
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
                                            pendingStr,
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
                                            activeStr,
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
                                        if (filteredExams.isEmpty)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 32.0),
                                            child: Center(
                                              child: Text(
                                                'Nenhum exame encontrado.',
                                                style: AppTheme.of(context).bodyMedium,
                                              ),
                                            ),
                                          )
                                        else
                                          ...filteredExams.mapIndexed((index, exam) {
                                            final key = exam['key'];
                                            final name = exam['name'] ?? '';
                                            final idCode = exam['idCode'] ?? '';
                                            final examType = exam['examType'] ?? '';
                                            final status = exam['status'] ?? '';
                                            final time = exam['time'] ?? '';
                                            
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor: Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  StatusManagementWidget.routeName,
                                                  queryParameters: {
                                                    'name': name,
                                                    'idCode': idCode,
                                                    'examType': examType,
                                                    'status': status,
                                                    'time': time,
                                                    'key': key,
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: wrapWithModel(
                                                model: _model.patientCardModels.getModel(key, index),
                                                updateCallback: () => safeSetState(() {}),
                                                child: PatientCardWidget(
                                                  examType: examType,
                                                  idCode: idCode,
                                                  name: name,
                                                  status: status,
                                                  time: time,
                                                ),
                                              ),
                                            );
                                          }),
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
