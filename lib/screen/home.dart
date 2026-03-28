import 'package:flutter/material.dart';
import '../model/todo.dart';
import '../constants/colors.dart';
import '../widgets/todo_item.dart';
import 'login.dart'; // 🔥 IMPORT LOGIN PAGE

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final todosList = ToDo.todoList();
  List<ToDo> _foundToDo = [];
  final _todoController = TextEditingController();

  @override
  void initState() {
    _foundToDo = todosList;
    super.initState();
  }

  // 🔥 Dynamic Date
  String _getFormattedDate() {
    final now = DateTime.now();

    final weekdays = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];

    final months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    return "${months[now.month - 1]} ${now.day}, ${weekdays[now.weekday - 1]}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tdBGColor,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _searchBox(),
                const SizedBox(height: 20),

                Expanded(
                  child: ListView(
                    children: [
                      // 🔥 HEADER
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [tdPrimary, tdSecondary],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getFormattedDate(),
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "My Daily Planner ✨",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "${_foundToDo.length} Tasks Today",
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔥 TASK LIST
                      for (ToDo todo in _foundToDo.reversed)
                        ToDoItem(
                          todo: todo,
                          onToDoChanged: _handleToDoChange,
                          onDeleteItem: _deleteToDoItem,
                          onEditItem: _editToDoItem,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 🔥 ADD TASK INPUT
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _todoController,
                      decoration: const InputDecoration(
                        hintText: "Add a new task...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                FloatingActionButton(
                  backgroundColor: tdPrimary,
                  child: const Icon(Icons.add),
                  onPressed: () {
                    _addToDoItem(_todoController.text);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ TOGGLE
  void _handleToDoChange(ToDo todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  // ✅ DELETE
  void _deleteToDoItem(String id) {
    setState(() {
      todosList.removeWhere((item) => item.id == id);
    });
  }

  // ✅ ADD
  void _addToDoItem(String text) {
    if (text.isEmpty) return;

    setState(() {
      todosList.add(ToDo(id: DateTime.now().toString(), todoText: text));
    });

    _todoController.clear();
  }

  // ✅ EDIT
  void _editToDoItem(ToDo todo) {
    TextEditingController editController = TextEditingController(
      text: todo.todoText,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Task"),
          content: TextField(controller: editController),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: const Text("Save"),
              onPressed: () {
                setState(() {
                  todo.todoText = editController.text;
                });
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  // 🔍 SEARCH (FIXED)
  Widget _searchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        onChanged: (value) {
          _foundToDo = todosList.where((item) {
            final text = item.todoText.toLowerCase();
            return text.contains(value.toLowerCase());
          }).toList();

          setState(() {});
        },
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          hintText: "Search tasks...",
        ),
      ),
    );
  }

  // 🎨 APP BAR WITH LOGOUT
  AppBar _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [tdPrimary, tdSecondary]),
        ),
      ),
      title: const Text("ToDo App"),
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          },
        ),
        const SizedBox(width: 10),
      ],
    );
  }
}
