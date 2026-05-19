class Student {
  final String id;
  final String name;
  final int rollNumber;
  final String course;

  Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.course,
  });

  // Create Student from Firestore document
  factory Student.fromFirestore(Map data, String documentId) {
    return Student(
      id: documentId,
      name: data['name'] ?? '',
      rollNumber: data['rollNumber'] ?? 0,
      course: data['course'] ?? '',
    );
  }

  // Convert Student to Map
  Map toMap() {
    return {
      'name': name,
      'rollNumber': rollNumber,
      'course': course,
    };
  }
}