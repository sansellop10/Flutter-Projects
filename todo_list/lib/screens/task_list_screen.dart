import 'package:flutter/material.dart';
import 'package:todo_list/models/tarea.dart';
import 'package:todo_list/screens/add_task_screen.dart';
import 'package:todo_list/widgets/widget_button.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  static List<Tarea> tareas = [];

  void agregarTareas(Tarea tarea) {
    setState(() {
      
      tareas.add(tarea);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                Text("Lista de tareas"),
                Text("Total de tareas: ${tareas.length}")
            ],
        )
        ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                return Card(
                    margin: EdgeInsets.only(top: 5, right: 40, left: 40, bottom: 5),
                    child: ListTile(
                        title: Text(tareas[index].titulo),
                        subtitle: Text(tareas[index].descripcion),
                        trailing:MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child:GestureDetector(
                                onTap: (){
                                    setState(() {
                                      tareas.removeAt(index);
                                    });
                                    
                                },
                                child: Icon(Icons.check_box),
                            ),
                        
                        ) 
                        
                    ),
                    
                  
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: WidgetButton(
        onPressed: () async {
          final tarea = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTaskScreen()),
          );
          if (tarea != null) {
            agregarTareas(tarea);
          }
        },
        icono: Icons.add,
      ),
    );
  }
}
