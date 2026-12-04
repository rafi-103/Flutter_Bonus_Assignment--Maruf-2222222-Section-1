class StudentModel {
  String? docId; // This holds the Firestore Document ID (used for update/delete)
  final int id;
  final String name;
  final String department;
  final double cgpa;

  StudentModel({
    this.docId,
    required this.id,
    required this.name,
    required this.department,
    required this.cgpa,
  });

  // 1. Convert Dart object to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'department': department,
      'cgpa': cgpa,
    };
  }

  // 2. Create Dart object from Firestore Map
  factory StudentModel.fromMap(Map<String, dynamic> map, String documentId) {
    return StudentModel(
      docId: documentId,
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      department: map['department'] ?? '',
      cgpa: (map['cgpa'] ?? 0.0).toDouble(),
    );
  }

  @override
  String toString() {
    return "ID: $id , name: $name, dept: $department , CGPA: $cgpa ";
  }
}