import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentManagementProvider with ChangeNotifier {
  
  // 1. Point to the 'students' collection in Firestore
  final CollectionReference _studentsRef = FirebaseFirestore.instance.collection('students');

  // 2. READ: Get a real-time stream of students
  Stream<List<StudentModel>> get studentsStream {
    return _studentsRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return StudentModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // 3. CREATE: Add a new student to Firestore
  Future<void> addStudent({required StudentModel student}) async {
    try {
      await _studentsRef.add(student.toMap());
      print("Student added successfully!");
    } catch (e) {
      print("Error adding student: $e");
    }
  }

  // 4. UPDATE: Edit an existing student
  Future<void> updateStudent({required StudentModel student}) async {
    if (student.docId != null) {
      try {
        await _studentsRef.doc(student.docId).update(student.toMap());
        print("Student updated successfully!");
      } catch (e) {
        print("Error updating student: $e");
      }
    }
  }

  // 5. DELETE: Remove a student
  Future<void> deleteStudent(String docId) async {
    try {
      await _studentsRef.doc(docId).delete();
      print("Student deleted successfully!");
    } catch (e) {
      print("Error deleting student: $e");
    }
  }
}