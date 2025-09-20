import 'package:flutter/material.dart';
import 'package:todo_app/blocs/todo_cubit/todo_cubit.dart';
import 'package:todo_app/screens/details_screen.dart';
import 'package:bloc/bloc.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'My Todos',
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [Icon(Icons.search, color: Colors.grey)],
      ),
      body: Column(
        children: [
          BlocBuilder<TodoCubit, TodoInitial>(
            builder: (context, state) {
              return Expanded(
                child: ListView(
                  children: [
                    TodoItem(title: 'Grocery Shopping', isChecked: false),
                    TodoItem(title: 'Book Appointment', isChecked: false),
                    TodoItem(title: 'Pay Bills', isChecked: false),
                    TodoItem(title: 'Gym', isChecked: false),
                    TodoItem(title: 'Read a book', isChecked: false),
                    TodoItem(title: 'Call Mom', isChecked: false),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => DetailsScreen()));
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
      ),
    );
  }
}

class TodoItem extends StatelessWidget {
  final String title;
  final bool isChecked;

  TodoItem({super.key, required this.title, required this.isChecked});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],

      child: ListTile(
        leading: Checkbox(
          value: isChecked,
          onChanged: (bool? value) {},
          activeColor: Colors.blue,
        ),
        title: Text(
          title,
          style: TextStyle(
            decoration: isChecked ? TextDecoration.lineThrough : TextDecoration
                .none,
          ),
        ),
        trailing: Icon(Icons.delete, color: Colors.red),
      ),
    );
  }
}