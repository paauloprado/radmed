import '/components/action_block_child2_widget.dart';
import '/components/action_block_child3_widget.dart';
import '/components/action_block_child_widget.dart';
import '/components/action_block_widget.dart';
import '/components/button_widget.dart';
import '/components/status_step_widget.dart';
import '/core/icon_button.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:firebase_database/firebase_database.dart';
import '/core/firebase_service.dart';
import 'status_management_model.dart';
export 'status_management_model.dart';

class StatusManagementWidget extends StatefulWidget {
  const StatusManagementWidget({
    super.key,
    this.name,
    this.idCode,
    this.examType,
    this.status,
    this.time,
    this.dbKey,
  });

  final String? name;
  final String? idCode;
  final String? examType;
  final String? status;
  final String? time;
  final String? dbKey;

  static String routeName = 'StatusManagement';
  static String routePath = '/statusManagement';

  @override
  State<StatusManagementWidget> createState() => _StatusManagementWidgetState();
}

class _StatusManagementWidgetState extends State<StatusManagementWidget> {
  late StatusManagementModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusManagementModel());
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
        body: StreamBuilder<DatabaseEvent>(
          stream: widget.dbKey != null 
              ? FirebaseService.getExamRef(widget.dbKey!).onValue 
              : const Stream.empty(),
          builder: (context, snapshot) {
            Map<String, dynamic>? dbData;
            if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
              final val = snapshot.data!.snapshot.value;
              if (val is Map) {
                dbData = Map<String, dynamic>.from(val);
              }
            }

            final name = dbData?['name'] ?? widget.name ?? 'KARLSSON, ERIK';
            final idCode = dbData?['idCode'] ?? widget.idCode ?? '882-09';
            final examType = dbData?['examType'] ?? widget.examType ?? 'RAIO-X TÓRAX';
            final status = dbData?['status'] ?? widget.status ?? 'Aguardando';
            final time = dbData?['time'] ?? widget.time ?? '09:15';

            // Calculate step states based on status
            bool step1Completed = true; // Check-in is always completed
            bool step1Active = false;

            bool step2Completed = status == 'Em Andamento' || status == 'Concluído';
            bool step2Active = status == 'Aguardando';

            bool step3Completed = status == 'Concluído';
            bool step3Active = status == 'Em Andamento';

            bool step4Completed = status == 'Concluído';
            bool step4Active = status == 'Concluído';

            return SingleChildScrollView(
              primary: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.of(context).secondaryBackground,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(28.0),
                        bottomRight: Radius.circular(28.0),
                      ),
                      shape: BoxShape.rectangle,
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                      child: Container(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppIconButton(
                              borderRadius: 8.0,
                              buttonSize: 40.0,
                              fillColor: Colors.transparent,
                              icon: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: AppTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                context.safePop();
                              },
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'STATUS DO EXAME: #$idCode',
                                    style: AppTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle: AppTheme.of(context)
                                                .titleMedium
                                                .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: AppTheme.of(context)
                                              .titleMedium
                                              .fontStyle,
                                          lineHeight: 1.2,
                                        ),
                                  ),
                                  Text(
                                    'PACIENTE: ${name.toUpperCase()}',
                                    style: AppTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: AppTheme.of(context)
                                                .bodySmall
                                                .fontWeight,
                                            fontStyle: AppTheme.of(context)
                                                .bodySmall
                                                .fontStyle,
                                          ),
                                          color: AppTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: AppTheme.of(context)
                                              .bodySmall
                                              .fontWeight,
                                          fontStyle: AppTheme.of(context)
                                              .bodySmall
                                              .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ].divide(const SizedBox(height: 2.0)),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                              ),
                              child: Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    6.0, 12.0, 6.0, 12.0),
                                child: Container(
                                  child: Text(
                                    status.toUpperCase(),
                                    style: AppTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle: AppTheme.of(context)
                                                .labelSmall
                                                .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: AppTheme.of(context)
                                              .labelSmall
                                              .fontStyle,
                                          lineHeight: 1.2,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 16.0)),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(28.0),
                          shape: BoxShape.rectangle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Container(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                wrapWithModel(
                                  model: _model.statusStepModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusStepWidget(
                                    label: 'CHECK-IN REALIZADO',
                                    time: time,
                                    active: step1Active,
                                    completed: step1Completed,
                                    last: false,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.statusStepModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusStepWidget(
                                    label: 'AGUARDANDO TÉCNICO',
                                    time: status == 'Aguardando' ? time : '--:--',
                                    active: step2Active,
                                    completed: step2Completed,
                                    last: false,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.statusStepModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusStepWidget(
                                    label: 'EXAME EM ANDAMENTO',
                                    time: status == 'Em Andamento' || status == 'Concluído' ? time : '--:--',
                                    active: step3Active,
                                    completed: step3Completed,
                                    last: false,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.statusStepModel4,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusStepWidget(
                                    label: 'EXAME CONCLUÍDO',
                                    time: status == 'Concluído' ? time : '--:--',
                                    active: step4Active,
                                    completed: step4Completed,
                                    last: true,
                                  ),
                                ),
                              ].divide(const SizedBox(height: 0.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (widget.dbKey != null)
                          wrapWithModel(
                            model: _model.actionBlockModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: ActionBlockWidget(
                              title: 'TRANSIÇÃO DE FASE',
                              child: () => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (status == 'Aguardando')
                                    InkWell(
                                      onTap: () async {
                                        await FirebaseService.updateExamStatus(widget.dbKey!, 'Em Andamento');
                                      },
                                      child: ButtonWidget(
                                        content: 'INICIAR PROCEDIMENTO',
                                        icon: Icon(
                                          Icons.play_arrow_rounded,
                                          color: AppTheme.of(context).onPrimary,
                                          size: 16.0,
                                        ),
                                        iconPresent: true,
                                        iconEndPresent: false,
                                        variant: 'primary',
                                        size: 'medium',
                                        fullWidth: false,
                                        loading: false,
                                        disabled: false,
                                      ),
                                    ),
                                  if (status == 'Em Andamento')
                                    InkWell(
                                      onTap: () async {
                                        await FirebaseService.updateExamStatus(widget.dbKey!, 'Concluído');
                                      },
                                      child: ButtonWidget(
                                        content: 'CONCLUIR PROCEDIMENTO',
                                        icon: Icon(
                                          Icons.check_circle_rounded,
                                          color: AppTheme.of(context).onPrimary,
                                          size: 16.0,
                                        ),
                                        iconPresent: true,
                                        iconEndPresent: false,
                                        variant: 'success',
                                        size: 'medium',
                                        fullWidth: false,
                                        loading: false,
                                        disabled: false,
                                      ),
                                    ),
                                  if (status == 'Concluído')
                                    ButtonWidget(
                                      content: 'PROCEDIMENTO CONCLUÍDO',
                                      icon: Icon(
                                        Icons.verified_rounded,
                                        color: AppTheme.of(context).secondaryText,
                                        size: 16.0,
                                      ),
                                      iconPresent: true,
                                      iconEndPresent: false,
                                      variant: 'outline',
                                      size: 'medium',
                                      fullWidth: false,
                                      loading: false,
                                      disabled: true,
                                    ),
                                  const SizedBox(height: 12.0),
                                  Text(
                                    status == 'Concluído' ? 'Exame finalizado com sucesso' : 'Duração estimada: 15-20 min',
                                    textAlign: TextAlign.center,
                                    style: AppTheme.of(context).bodySmall.override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: AppTheme.of(context).bodySmall.fontWeight,
                                            fontStyle: AppTheme.of(context).bodySmall.fontStyle,
                                          ),
                                          color: AppTheme.of(context).secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: AppTheme.of(context).bodySmall.fontWeight,
                                          fontStyle: AppTheme.of(context).bodySmall.fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          wrapWithModel(
                            model: _model.actionBlockModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: ActionBlockWidget(
                              title: 'TRANSIÇÃO DE FASE',
                              child: () => ActionBlockChildWidget(),
                            ),
                          ),
                        wrapWithModel(
                          model: _model.actionBlockModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionBlockWidget(
                            title: 'VERIFICAÇÃO DE DADOS',
                            child: () => ActionBlockChild2Widget(
                              name: name,
                              idCode: idCode,
                              examType: examType,
                              dbKey: widget.dbKey,
                            ),
                          ),
                        ),
                        wrapWithModel(
                          model: _model.actionBlockModel3,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionBlockWidget(
                            title: 'RELATAR INCIDENTE',
                            child: () => ActionBlockChild3Widget(),
                          ),
                        ),
                      ].divide(const SizedBox(height: 16.0)),
                    ),
                  ),
                  Container(
                    height: 100.0,
                    decoration: BoxDecoration(
                      color: AppTheme.of(context).secondaryBackground,
                      shape: BoxShape.rectangle,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: AppTheme.of(context).alternate,
                            shape: BoxShape.rectangle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Container(
                            child: Container(
                              height: 67.0,
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppTheme.of(context)
                                            .surfaceVariant,
                                        borderRadius: BorderRadius.circular(16.0),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Container(
                                            child: Column(
                                             mainAxisSize: MainAxisSize.min,
                                             mainAxisAlignment:
                                                 MainAxisAlignment.start,
                                             crossAxisAlignment:
                                                 CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'TEMPO TOTAL DECORRIDO',
                                                style: AppTheme.of(context)
                                                    .labelSmall
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            AppTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            AppTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                      color: AppTheme.of(
                                                              context)
                                                          .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          AppTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          AppTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                              Text(
                                                status == 'Concluído' ? '00:27:14' : '00:08:42',
                                                style: AppTheme.of(context)
                                                    .titleLarge
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight: FontWeight.bold,
                                                        fontStyle:
                                                            AppTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                      color: AppTheme.of(
                                                              context)
                                                          .onSurfaceVariant,
                                                      letterSpacing: 0.0,
                                                      fontWeight: FontWeight.bold,
                                                      fontStyle:
                                                          AppTheme.of(
                                                                  context)
                                                          .titleLarge
                                                          .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                            ].divide(const SizedBox(height: 2.0)),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 56.0,
                                    height: 56.0,
                                    decoration: BoxDecoration(
                                      color: AppTheme.of(context)
                                          .primaryContainer,
                                      borderRadius: BorderRadius.circular(0.0),
                                      shape: BoxShape.rectangle,
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Lottie.network(
                                      'https://dimg.dreamflow.cloud/v1/lottie/technical+scanning+radar+pulse',
                                      width: 36.0,
                                      height: 36.0,
                                      fit: BoxFit.contain,
                                      animate: status != 'Concluído',
                                    ),
                                  ),
                                ].divide(const SizedBox(width: 16.0)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
