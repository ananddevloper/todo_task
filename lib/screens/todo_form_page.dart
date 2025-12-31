import 'package:flutter/material.dart';
import 'package:todo_task/modal/todo_model.dart';

class TodoFormPage extends StatefulWidget {
  const TodoFormPage({super.key});

  @override
  State<TodoFormPage> createState() => _TodoFormPageState();
}

class _TodoFormPageState extends State<TodoFormPage> {
  var titleController = TextEditingController();
  var subTitleController = TextEditingController();
  var descriptionController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Container(child: Text('Todo Form'))),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15),
                ),
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      spacing: 15,
                      children: [
                        getTodoFormPage(
                          title: 'TITLE',
                          controllers: titleController,
                        ),
                        getTodoFormPage(
                          title: 'SUBTITLE',
                          controllers: subTitleController,
                        ),
                        getTodoFormPage(
                          title: 'DESCRIPTION',
                          controllers: descriptionController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print('FORM VALIDATED SUCESSFULLY');
            
                      TodoModel todoModel = TodoModel(
                        title: titleController.text,
                        subtitle: subTitleController.text,
                        description: descriptionController.text,
                      );

                      Navigator.pop(context, todoModel);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text('SUBMIT', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextFormField getTodoFormPage({
    required String title,
    required TextEditingController controllers,
  }) {
    return TextFormField(
      controller: controllers,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        labelText: title,
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $title';
        }
        return null;
      },
    );
  }
}
