import SwiftUI

struct EditTaskView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var title: String
    @State private var description: String
    @State private var dueDate: Date
    @State private var hasDueDate: Bool
    @State private var showingValidationError = false

    var task: TaskItem
    var onSave: (String, String, Date?) -> Void

    init(task: TaskItem, onSave: @escaping (String, String, Date?) -> Void) {
        self.task = task
        self.onSave = onSave
        _title = State(initialValue: task.title)
        _description = State(initialValue: task.taskDescription)
        _dueDate = State(initialValue: task.dueDate ?? Date())
        _hasDueDate = State(initialValue: task.dueDate != nil)
    }

    var body: some View {
        Form {
            Section("Task Details") {
                TextField("Title", text: $title)
                    .accessibilityLabel("Task title")

                ZStack(alignment: .topLeading) {
                    if description.isEmpty {
                        Text("Description")
                            .foregroundStyle(.secondary)
                            .padding(.top, 8)
                            .padding(.leading, 4)
                    }
                    TextEditor(text: $description)
                        .frame(minHeight: 100)
                }
                .accessibilityLabel("Task description")
            }

            Section("Due Date") {
                Toggle("Set due date", isOn: $hasDueDate)
                if hasDueDate {
                    DatePicker("Due date", selection: $dueDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                }
            }

            Section {
                Button(action: updateTask) {
                    HStack {
                        Spacer()
                        Text("Update Task")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
                .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                .buttonStyle(.borderedProminent)
                .listRowBackground(Color.clear)
            }
        }
        .navigationTitle("Edit Task")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Validation Error", isPresented: $showingValidationError) {
            Button("OK") { }
        } message: {
            Text("Title is required.")
        }
    }

    private func updateTask() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)
        guard !trimmedTitle.isEmpty else {
            showingValidationError = true
            return
        }
        onSave(trimmedTitle, description.trimmingCharacters(in: .whitespacesAndNewlines), hasDueDate ? dueDate : nil)
        dismiss()
    }
}
