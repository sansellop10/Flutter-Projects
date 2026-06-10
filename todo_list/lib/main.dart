import 'package:flutter/material.dart';
//
//import 'package:provider/provider.dart';
import 'package:todo_list/screens/task_list_screen.dart';

void main() {
    runApp(
        const ToDoList(),          
    );    
}

class ToDoList extends StatelessWidget {
    const ToDoList({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: "Lista de Tareas",
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                primarySwatch: Colors.deepOrange,
                useMaterial3: true,
                scaffoldBackgroundColor: const Color.fromRGBO(191, 199, 202, 1),
                appBarTheme: const AppBarTheme(
                    backgroundColor: Colors.orange,
                    foregroundColor: Color.fromARGB(255, 227, 230, 231),
                    elevation: 0,
                ),
            ),
            initialRoute: "/",
            routes: {
                "/":(context) => const TaskListScreen(),
           
            },
            
        );
    }    
}