import 'package:flutter/material.dart';
import 'package:todo_task/modal/todo_model.dart';
import 'package:todo_task/screens/todo_form_page.dart';

class TodoApps extends StatefulWidget {
  const TodoApps({super.key});

  @override
  State<TodoApps> createState() => _TodoAppsState();
}

class _TodoAppsState extends State<TodoApps> {
  List<TodoModel>todoTaskList= [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Icon(Icons.menu),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(child: Icon(Icons.man)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final data = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TodoFormPage()),
          );
          // ES CODE KA USE EK PAGE SE DUSARE PAGE PE JANE KLY KIYA AJATA HAI
          if (data != null) { // form page se map me data aa raha hai
            print(data.toString());
            todoTaskList.add(data);
            setState(() {
              
            });

          }
        },
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return getDatalist(
              rahul: todoTaskList[index].title, 
              subtitle: todoTaskList[index].subtitle, 
              description: todoTaskList[index].description,
              index: index,
              isCompleted: todoTaskList[index].isCompleted,
              );
          },
          separatorBuilder: (context, index) =>
              Divider(color: Colors.transparent),
          itemCount: todoTaskList.length,
        ),
      ),
    );
  }

  Card getDatalist({
    required String rahul,
    required String subtitle,
    required String description,
    required int index,
    required bool isCompleted,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Checkbox(
              value: isCompleted, 
              onChanged: (value) {
              TodoModel updatedValue = TodoModel(title: rahul, subtitle: subtitle, description: description, isCompleted: value!);
                    todoTaskList[index]= updatedValue;        
              setState(() {
                
              });
            }),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rahul,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                  ),
                  Text(
                    description,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: (){
                print('$rahul'); // es line ka jaad value nahi hota hai ye eko nahi likhte hai to bhi chalega
                todoTaskList.removeAt(index);
                setState(() {
                  
                });
              },
              
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: Colors.red,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.delete),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
