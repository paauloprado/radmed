import '/components/button_widget.dart';
import '/components/form_label_widget.dart';
import '/components/status_chip_widget.dart';
import '/components/text_field_widget.dart';
import '/core/drop_down.dart';
import '/core/icon_button.dart';
import '/core/theme.dart';
import '/core/util.dart';
import '/core/widgets.dart';
import '/core/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_database/firebase_database.dart';
import '/core/firebase_service.dart';
import 'edit_appointment_model.dart';
export 'edit_appointment_model.dart';

class EditAppointmentWidget extends StatefulWidget {
  const EditAppointmentWidget({
    super.key,
    this.name,
    this.idCode,
    this.examType,
    this.dbKey,
  });

  final String? name;
  final String? idCode;
  final String? examType;
  final String? dbKey;

  static String routeName = 'EditAppointment';
  static String routePath = '/editAppointment';

  @override
  State<EditAppointmentWidget> createState() => _EditAppointmentWidgetState();
}

class _EditAppointmentWidgetState extends State<EditAppointmentWidget> {
  late EditAppointmentModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isLoading = true;
  String? _name;
  String? _dateOfBirth;
  String? _examType;
  String? _status;

  String _getNormalizedExamType(String? examType) {
    if (examType == null) return 'Raio-X Tórax (PA/Perfil)';
    final upper = examType.toUpperCase();
    if (upper.contains('RAIO-X') || upper.contains('X-RAY') || upper.contains('MAO') || upper.contains('MÃO') || upper.contains('TÓRAX')) {
      return 'Raio-X Tórax (PA/Perfil)';
    } else if (upper.contains('TOMOGRAFIA') || upper.contains('CT') || upper.contains('ABDOMEN')) {
      return 'Tomografia Craniana';
    } else if (upper.contains('RM') || upper.contains('RESSON') || upper.contains('JOELHO')) {
      return 'Ressonância Magnética';
    } else if (upper.contains('ULTRASS') || upper.contains('US')) {
      return 'Ultrassom Abdominal';
    }
    return 'Raio-X Tórax (PA/Perfil)';
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditAppointmentModel());
    _loadExamData();
  }

  Future<void> _loadExamData() async {
    if (widget.dbKey != null) {
      try {
        final snapshot = await FirebaseService.getExamRef(widget.dbKey!).get();
        if (snapshot.exists && snapshot.value is Map) {
          final data = Map<String, dynamic>.from(snapshot.value as Map);
          setState(() {
            _name = data['name'] ?? widget.name;
            _dateOfBirth = data['dateOfBirth'] ?? '12/05/1985';
            _examType = data['examType'] ?? widget.examType;
            _status = data['status'] ?? 'Aguardando';
            _isLoading = false;
          });
          return;
        }
      } catch (e) {
        print('Error loading exam: $e');
      }
    }
    setState(() {
      _name = widget.name;
      _dateOfBirth = '12/05/1985';
      _examType = widget.examType;
      _status = 'Aguardando';
      _isLoading = false;
    });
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
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.of(context).secondaryBackground,
                  shape: BoxShape.rectangle,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 20.0, 16.0, 20.0),
                      child: Container(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppIconButton(
                              borderRadius: 8.0,
                              buttonSize: 40.0,
                              fillColor: Colors.transparent,
                              icon: Icon(
                                Icons.arrow_back_rounded,
                                color: AppTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                context.safePop();
                              },
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Editar Agendamento',
                                  style: AppTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .titleLarge
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: AppTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: AppTheme.of(context)
                                            .titleLarge
                                            .fontWeight,
                                        fontStyle: AppTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                                Text(
                                  'ID: ${widget.idCode ?? '882-09'}',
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
                              ].divide(SizedBox(height: 2.0)),
                            ),
                          ].divide(SizedBox(width: 16.0)),
                        ),
                      ),
                    ),
                    Container(
                      height: 1.0,
                      decoration: BoxDecoration(
                        color: AppTheme.of(context).alternate,
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        wrapWithModel(
                          model: _model.formLabelModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'NOME DO PACIENTE',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.textFieldModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: TextFieldWidget(
                            label: '',
                            labelPresent: false,
                            helper: '',
                            helperPresent: false,
                            hint: 'Digite o nome completo',
                            value: _name ?? 'KARLSSON, ERIK',
                            onChange: '',
                            onSubmit: '',
                            leadingIconPresent: false,
                            trailingIconPresent: false,
                            variant: 'outlined',
                            error: false,
                          ),
                        ),
                        wrapWithModel(
                          model: _model.formLabelModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'DATA DE NASCIMENTO',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.textFieldModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: TextFieldWidget(
                            label: '',
                            labelPresent: false,
                            helper: '',
                            helperPresent: false,
                            hint: 'Type here...',
                            value: _dateOfBirth ?? '12/05/1985',
                            onChange: '',
                            onSubmit: '',
                            leadingIcon: Icon(
                              Icons.calendar_today_rounded,
                            ),
                            leadingIconPresent: true,
                            trailingIconPresent: false,
                            variant: 'outlined',
                            error: false,
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        wrapWithModel(
                          model: _model.formLabelModel3,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'TIPO DE EXAME',
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 12.0, 16.0, 12.0),
                          child: AppDropDown<String>(
                            controller: _model.dropdownValueController ??=
                                FormFieldController<String>(
                              _model.dropdownValue ??=
                                  _getNormalizedExamType(_examType),
                            ),
                            options: [
                              'Raio-X Tórax (PA/Perfil)',
                              'Ultrassom Abdominal',
                              'Tomografia Craniana',
                              'Ressonância Magnética'
                            ],
                            onChanged: (val) =>
                                safeSetState(() => _model.dropdownValue = val),
                            width: 200.0,
                            height: 40.0,
                            textStyle: AppTheme.of(context)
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
                                  letterSpacing: 0.0,
                                  fontWeight: AppTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: AppTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                  lineHeight: 1.5,
                                ),
                            hintText: 'Raio-X Tórax (PA/Perfil)',
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            fillColor: AppTheme.of(context)
                                .secondaryBackground,
                            elevation: 2.0,
                            borderColor: AppTheme.of(context).alternate,
                            borderWidth: 1.0,
                            borderRadius: 16.0,
                            margin: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            hidesUnderline: true,
                            isOverButton: false,
                            isSearchable: false,
                            isMultiSelect: false,
                          ),
                        ),
                        wrapWithModel(
                          model: _model.formLabelModel4,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'MODALIDADE',
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppTheme.of(context).primary,
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 10.0, 20.0, 10.0),
                                child: Container(
                                  child: Text(
                                    'CR',
                                    style: AppTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                AppTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: AppTheme.of(context)
                                              .onPrimary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: AppTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 10.0, 20.0, 10.0),
                                child: Container(
                                  child: Text(
                                    'DR',
                                    style: AppTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                AppTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                AppTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: AppTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: AppTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 10.0, 20.0, 10.0),
                                child: Container(
                                  child: Text(
                                    'CT',
                                    style: AppTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                AppTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                AppTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: AppTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              AppTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              AppTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        wrapWithModel(
                          model: _model.formLabelModel5,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'STATUS DA FILA',
                          ),
                        ),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          alignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          direction: Axis.horizontal,
                          runAlignment: WrapAlignment.start,
                          verticalDirection: VerticalDirection.down,
                          clipBehavior: Clip.none,
                          children: [
                            InkWell(
                              onTap: () => setState(() => _status = 'Aguardando'),
                              child: wrapWithModel(
                                model: _model.statusChipModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: StatusChipWidget(
                                  color: 'warning',
                                  label: 'AGUARDANDO',
                                  selected: _status == 'Aguardando',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => setState(() => _status = 'Em Andamento'),
                              child: wrapWithModel(
                                model: _model.statusChipModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: StatusChipWidget(
                                  color: 'warning',
                                  label: 'EM ANDAMENTO',
                                  selected: _status == 'Em Andamento',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => setState(() => _status = 'Concluído'),
                              child: wrapWithModel(
                                model: _model.statusChipModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: StatusChipWidget(
                                  color: 'warning',
                                  label: 'CONCLUÍDO',
                                  selected: _status == 'Concluído',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ].divide(SizedBox(height: 12.0)),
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
                        wrapWithModel(
                          model: _model.formLabelModel6,
                          updateCallback: () => safeSetState(() {}),
                          child: FormLabelWidget(
                            label: 'AÇÕES ADMINISTRATIVAS',
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            if (widget.dbKey == null) return;
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Confirmar Cancelamento'),
                                content: const Text('Deseja realmente cancelar este agendamento? Esta ação não pode ser desfeita.'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('NÃO'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    child: const Text('SIM'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              await FirebaseService.deleteExam(widget.dbKey!);
                              context.goNamed('WorklistDashboard');
                            }
                          },
                          child: wrapWithModel(
                            model: _model.buttonModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: ButtonWidget(
                              content: 'CANCELAR AGENDAMENTO',
                              icon: Icon(
                                Icons.block_rounded,
                                color: AppTheme.of(context).onError,
                                size: 16.0,
                              ),
                              iconPresent: true,
                              iconEndPresent: false,
                              variant: 'destructive',
                              size: 'medium',
                              fullWidth: true,
                              loading: false,
                              disabled: widget.dbKey == null,
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Container(
                      height: 80.0,
                    ),
                  ].divide(SizedBox(height: 24.0)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(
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
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 16.0, 24.0, 16.0),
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
                                  child: InkWell(
                                    onTap: () async {
                                      context.safePop();
                                    },
                                    child: wrapWithModel(
                                      model: _model.buttonModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonWidget(
                                        content: 'DESCARTAR',
                                        iconPresent: false,
                                        iconEndPresent: false,
                                        variant: 'outline',
                                        size: 'medium',
                                        fullWidth: true,
                                        loading: false,
                                        disabled: false,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () async {
                                      if (widget.dbKey != null) {
                                        final nameText = _model.textFieldModel1.inputTextController?.text?.trim() ?? '';
                                        final dobText = _model.textFieldModel2.inputTextController?.text?.trim() ?? '';
                                        final typeText = _model.dropdownValue ?? _examType ?? '';
                                        final statusText = _status ?? 'Aguardando';

                                        if (nameText.isEmpty) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: const Text('Nome do paciente não pode ser vazio.'),
                                              backgroundColor: AppTheme.of(context).error,
                                            ),
                                          );
                                          return;
                                        }

                                        try {
                                          await FirebaseService.updateExamMetadata(
                                            key: widget.dbKey!,
                                            name: nameText,
                                            dateOfBirth: dobText,
                                            examType: typeText,
                                            status: statusText,
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Erro ao salvar: $e'),
                                              backgroundColor: AppTheme.of(context).error,
                                            ),
                                          );
                                          return;
                                        }
                                      }
                                      context.safePop();
                                    },
                                    child: wrapWithModel(
                                      model: _model.buttonModel3,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonWidget(
                                        content: 'SALVAR',
                                        icon: Icon(
                                          Icons.save_rounded,
                                          color: AppTheme.of(context)
                                              .onPrimary,
                                          size: 16.0,
                                        ),
                                        iconPresent: true,
                                        iconEndPresent: false,
                                        variant: 'primary',
                                        size: 'medium',
                                        fullWidth: true,
                                        loading: false,
                                        disabled: false,
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
