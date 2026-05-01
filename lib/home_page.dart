import 'package:flutter/material.dart';

class Habit {
  String name;
  bool isCompleted;

  Habit({required this.name, this.isCompleted = false});
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List of habits
  final List<Habit> _habitList = [
    Habit(name: 'Minum air'),
    Habit(name: 'Belajar'),
    Habit(name: 'Olahraga'),
    Habit(name: 'Membaca buku'),
  ];

  // Controller for the text field in the dialog
  final TextEditingController _controller = TextEditingController();

  // Function to toggle habit completion
  void _toggleHabit(int index) {
    setState(() {
      _habitList[index].isCompleted = !_habitList[index].isCompleted;
    });
  }

  // Function to delete a habit
  void _deleteHabit(int index) {
    setState(() {
      _habitList.removeAt(index);
    });
  }

  // Function to add a new habit
  void _addNewHabit() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Habit Baru'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(hintText: 'Nama Habit'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _controller.clear();
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  setState(() {
                    _habitList.add(Habit(name: _controller.text));
                  });
                  _controller.clear();
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Habit Tracker',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey[900],
        onPressed: _addNewHabit,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: _habitList.length,
        itemBuilder: (context, index) {
          final habit = _habitList[index];
          return Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Checkbox(
                  value: habit.isCompleted,
                  onChanged: (value) => _toggleHabit(index),
                  activeColor: Colors.black,
                ),
                title: Text(
                  habit.name,
                  style: TextStyle(
                    decoration: habit.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: habit.isCompleted ? Colors.grey : Colors.black,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => _deleteHabit(index),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
