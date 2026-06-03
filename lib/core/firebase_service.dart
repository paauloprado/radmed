import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final DatabaseReference _examsRef = FirebaseDatabase.instance.ref('exams');

  static User? get currentUser => _auth.currentUser;

  static Future<User?> loginOrRegister(String operatorId, String passcode) async {
    if (operatorId.isEmpty || passcode.isEmpty) {
      throw Exception('ID do Operador e Chave de Acesso não podem ser vazios.');
    }
    
    final email = '${operatorId.trim().toLowerCase()}@radlist.com';
    final password = passcode;

    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        final cred = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        return cred.user;
      } else if (e.code == 'invalid-credential') {
        try {
          final cred = await _auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
          return cred.user;
        } on FirebaseAuthException catch (signupError) {
          if (signupError.code == 'email-already-in-use') {
            throw FirebaseAuthException(
              code: 'wrong-password',
              message: 'Chave de acesso incorreta para este operador.',
            );
          }
          rethrow;
        }
      }
      rethrow;
    }
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static Future<void> seedExamsIfEmpty() async {
    try {
      final snapshot = await _examsRef.get();
      if (!snapshot.exists || snapshot.value == null) {
        final defaultExams = [
          {
            'name': 'KARLSSON, ERIK',
            'idCode': '882-09',
            'examType': 'RAIO-X TÓRAX',
            'status': 'Em Andamento',
            'time': '09:15',
            'dateOfBirth': '12/05/1985',
            'room': 'Sala 01',
            'notes': 'Paciente com queixa de tosse persistente.',
          },
          {
            'name': 'CHEN, WEI',
            'idCode': '441-12',
            'examType': 'TOMOGRAFIA ABDOMEN',
            'status': 'Aguardando',
            'time': '09:45',
            'dateOfBirth': '23/08/1992',
            'room': 'Sala 03',
            'notes': 'Tomografia computadorizada de abdômen total com contraste.',
          },
          {
            'name': 'O\'CONNOR, SARAH',
            'idCode': '102-55',
            'examType': 'RM JOELHO',
            'status': 'Aguardando',
            'time': '10:00',
            'dateOfBirth': '04/11/1978',
            'room': 'Ressonância 01',
            'notes': 'Dor no joelho esquerdo pós-entorse.',
          },
          {
            'name': 'AMUNDSEN, ROALD',
            'idCode': '001-90',
            'examType': 'ULTRASSONOGRAFIA',
            'status': 'Concluído',
            'time': '08:30',
            'dateOfBirth': '14/07/1965',
            'room': 'Sala 05',
            'notes': 'Ultrassonografia abdominal de rotina.',
          },
          {
            'name': 'SATO, YUKI',
            'idCode': '339-21',
            'examType': 'RAIO-X MÃO',
            'status': 'Aguardando',
            'time': '10:30',
            'dateOfBirth': '30/01/2001',
            'room': 'Sala 01',
            'notes': 'Suspeita de fratura no quirodáctilo.',
          },
        ];

        for (var exam in defaultExams) {
          final newRef = _examsRef.push();
          await newRef.set(exam);
        }
      }
    } catch (e) {
      print('Seeding database failed: $e');
    }
  }

  static Stream<DatabaseEvent> getExamsStream() {
    return _examsRef.onValue;
  }

  static DatabaseReference getExamRef(String key) {
    return _examsRef.child(key);
  }

  static Future<void> addExam({
    required String name,
    required String idCode,
    required String dateOfBirth,
    required String examType,
    required String time,
    required String room,
    required String status,
    required String notes,
  }) async {
    final newRef = _examsRef.push();
    await newRef.set({
      'name': name.toUpperCase(),
      'idCode': idCode,
      'dateOfBirth': dateOfBirth,
      'examType': examType.toUpperCase(),
      'time': time,
      'room': room,
      'status': status,
      'notes': notes,
    });
  }

  static Future<void> updateExamStatus(String key, String status) async {
    await _examsRef.child(key).update({
      'status': status,
    });
  }

  static Future<void> updateExamMetadata({
    required String key,
    required String name,
    required String dateOfBirth,
    required String examType,
    required String status,
  }) async {
    await _examsRef.child(key).update({
      'name': name.toUpperCase(),
      'dateOfBirth': dateOfBirth,
      'examType': examType,
      'status': status,
    });
  }

  static Future<void> deleteExam(String key) async {
    await _examsRef.child(key).remove();
  }
}
