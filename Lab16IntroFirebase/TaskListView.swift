import SwiftUI
import FirebaseFirestore

struct TaskListView: View {
    @State private var taskText = ""
    @State private var tasks: [Task] = []

    var body: some View {
        VStack {
            List(tasks) { task in
                Text(task.task)
            }
            .listStyle(PlainListStyle())

            HStack {
                TextField("Type a task...", text: $taskText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Send") {
                    addTask()
                }
                .disabled(taskText.isEmpty)
            }
            .padding()
        }
        .onAppear {
            loadTasks()
        }
    }

    func addTask() {
        guard !taskText.isEmpty else { return }
        let db = Firestore.firestore()
        let data = ["task": taskText]
        var ref: DocumentReference? = nil
        ref = db.collection("tasks").addDocument(data: data) { error in
            if error == nil, let documentID = ref?.documentID {
                let newTask = Task(id: documentID, task: taskText)
                tasks.append(newTask)
                taskText = ""
            }
        }
    }

    func loadTasks() {
        let db = Firestore.firestore()
        db.collection("tasks").getDocuments { snapshot, error in
            if let docs = snapshot?.documents {
                self.tasks = docs.compactMap { doc in
                    if let taskText = doc.data()["task"] as? String {
                        return Task(id: doc.documentID, task: taskText)
                    }
                    return nil
                }
            }
        }
    }
}
