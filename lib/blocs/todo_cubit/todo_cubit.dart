import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:todo_app/models/todo_model.dart';

part 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());

  List<TodoModel> todos = [];

  addTodo(String text) {
    todos.add(TodoModel(id: 1, title: text));
    emit(LoadedSuccessful(todos: todos));
  }

  deleteTodo(int id) {
    todos.removeWhere((item) => item.id == id);
    emit(LoadedSuccessful(todos: todos));
  }
}
