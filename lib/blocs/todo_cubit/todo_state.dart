part of 'todo_cubit.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class LoadedSuccessful extends TodoState {
  final List<TodoModel> todos;

  LoadedSuccessful({required this.todos});
}

final class Failed extends TodoState {}
