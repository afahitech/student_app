import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'students';

  // Get all students as a stream
  Stream getStudents() {
    return _firestore
        .collection(_collectionName)
        .orderBy('rollNumber')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Student.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // Get all students as a future (one-time fetch)
  Future getStudentsOnce() async {
    QuerySnapshot snapshot = await _firestore
        .collection(_collectionName)
        .orderBy('rollNumber')
        .get();

    return snapshot.docs.map((doc) {
      return Student.fromFirestore(
        doc.data() as Map,
        doc.id,
      );
    }).toList();
  }
}
