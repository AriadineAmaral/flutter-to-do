import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ToDoScreen extends StatelessWidget {
  ToDoScreen({super.key});
  final CollectionReference todos = FirebaseFirestore.instance.collection(
    'todos',
  );
  final TextEditingController controller = TextEditingController();

  void addToDo() {
    final text = controller.text;
    if (text.isNotEmpty) {
      todos.add({'title': text, 'done': false});
      controller.clear();
    }
  }

  void toggleDone(DocumentSnapshot doc) {
    todos.doc(doc.id).update({'done': !doc['done']});
  }

  void deleteTodo(DocumentSnapshot doc) {
    todos.doc(doc.id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ToDoApp')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Nova tarefa",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                IconButton(onPressed: addToDo, icon: const Icon(Icons.add)),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: todos.snapshots(),
              builder: (context, snapshot) {
                // Estado de carregando
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                //Caso tenha erro
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Ocorreu um erro ao carrega os dados",
                      style: TextStyle(color: Colors.red),
                    ),
                  );
                }
                //Nenhum registro
                if (!snapshot.hasData) {
                  return Center(
                    child: Text(
                      "Nenhum registro encontrado",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }
                //exibir dados
                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (_, index) {
                    final doc = docs[index];
                    return ListTile(
                      title: Text(
                        doc['title'],
                        style: TextStyle(
                          decoration: doc['done']
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      leading: Checkbox(
                        value: doc['done'],
                        onChanged: (_) => toggleDone(doc),
                      ),
                      trailing: IconButton(
                        onPressed: () => deleteTodo(doc),
                        icon: Icon(Icons.delete),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
