import 'package:material_ui/material_ui.dart';
import '../models/task.dart';

class TodoPage extends StatefulWidget {
  final List<Task> tasks;
  const TodoPage({super.key, required this.tasks});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        widget.tasks.add(Task(title: _controller.text.trim()));
        _controller.clear();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final done = widget.tasks.where((t) => t.isDone).length;

    return Scaffold(
      appBar: AppBar(title: const Text('My plans', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$done / ${widget.tasks.length} terminées', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF5E35B1))),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onSubmitted: (_) => _addTask(),
                        decoration: const InputDecoration(hintText: 'Ajouter un plan cinéma...', prefixIcon: Icon(Icons.add_task)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(height: 54, child: FilledButton(onPressed: _addTask, child: const Icon(Icons.add))),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: widget.tasks.isEmpty
                      ? const Center(child: Text('Aucun plan enregistré', style: TextStyle(color: Colors.grey)))
                      : ListView.builder(
                          itemCount: widget.tasks.length,
                          itemBuilder: (context, i) {
                            final task = widget.tasks[i];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: CheckboxListTile(
                                value: task.isDone,
                                controlAffinity: ListTileControlAffinity.leading,
                                title: Text(
                                  task.title,
                                  style: TextStyle(decoration: task.isDone ? TextDecoration.lineThrough : null),
                                ),
                                secondary: IconButton(
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                  onPressed: () => setState(() => widget.tasks.removeAt(i)),
                                ),
                                onChanged: (v) => setState(() => task.isDone = v ?? false),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}