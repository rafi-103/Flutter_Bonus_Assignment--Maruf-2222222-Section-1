import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/provider/student_management_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddStudentsPage extends StatefulWidget {
  final StudentModel? student; // ADDED: Accept an optional student for editing

  const AddStudentsPage({super.key, this.student});

  @override
  State<AddStudentsPage> createState() => _AddStudentsPageState();
}

class _AddStudentsPageState extends State<AddStudentsPage> {
  
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController cgpaController = TextEditingController();
  final TextEditingController disController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // ADDED: If editing, pre-fill the text fields with existing data
    if (widget.student != null) {
      nameController.text = widget.student!.name;
      idController.text = widget.student!.id.toString();
      cgpaController.text = widget.student!.cgpa.toString();
      disController.text = widget.student!.department;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    // Check if we are updating or adding
    final isEditing = widget.student != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Update Student" : "Add Student"), // Dynamic Title
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            foregroundColor: Colors.white,
            backgroundColor: isEditing ? Colors.blue : Colors.pink, // Blue for update
          ),
          onPressed: () async {
            
            if(formKey.currentState!.validate()){
              StudentModel studentModel = StudentModel(
                docId: widget.student?.docId, // IMPORTANT: Keep the docId for updates
                id: int.tryParse(idController.text) ?? 0000, 
                name: nameController.text, 
                department: disController.text, 
                cgpa: double.tryParse(cgpaController.text) ?? 0.0
              );

              final studentManagementProvider = Provider.of<StudentManagementProvider>(context, listen: false);
              
              if (isEditing) {
                // UPDATE FIRESTORE
                await studentManagementProvider.updateStudent(student: studentModel);
              } else {
                // ADD TO FIRESTORE
                await studentManagementProvider.addStudent(student: studentModel);
              }

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(isEditing ? "Student Updated!" : "Student Added!"))
                );
                Navigator.of(context).pop();
              }
            }
          }, 
          child: Text(isEditing ? "Update Student" : "Save Student")
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  label: const Text("Student Name"),
                  prefixIcon: const Icon(Icons.person, color: Colors.pink),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value){
                  if(value == null || value.isEmpty) return "Name is required";
                  else if(value.length < 3) return "Name must be at least 3 letters";
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: idController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: const Text("Student ID"),
                  prefixIcon: const Icon(Icons.person, color: Colors.pink),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value){
                  if(value == null || int.tryParse(value) == null) return "Enter a valid ID";
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: cgpaController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  label: const Text("Student CGPA"),
                  prefixIcon: const Icon(Icons.numbers, color: Colors.pink),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: disController,
                keyboardType: TextInputType.multiline,
                maxLines: 5,
                decoration: InputDecoration(
                  label: const Text("Student Info (Department)"),
                  prefixIcon: const Icon(Icons.info, color: Colors.pink),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}