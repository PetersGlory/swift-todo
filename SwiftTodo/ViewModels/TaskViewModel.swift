import Foundation
import SwiftData
import SwiftUI

@MainActor
@Observable
final class TaskViewModel {
    private var modelContext: ModelContext
    var tasks: [TaskItem] = []
    var searchText = ""
    var sortOption: SortOption = .newestFirst

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchTasks()
    }

    func fetchTasks() {
        let descriptor = FetchDescriptor<TaskItem>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        do {
            tasks = try modelContext.fetch(descriptor)
        } catch {
            print("Failed to fetch tasks: \(error)")
        }
    }

    var filteredTasks: [TaskItem] {
        let filtered: [TaskItem]
        if searchText.isEmpty {
            filtered = tasks
        } else {
            filtered = tasks.filter { task in
                task.title.localizedCaseInsensitiveContains(searchText) ||
                task.taskDescription.localizedCaseInsensitiveContains(searchText)
            }
        }

        switch sortOption {
        case .newestFirst:
            return filtered.sorted { $0.createdAt > $1.createdAt }
        case .oldestFirst:
            return filtered.sorted { $0.createdAt < $1.createdAt }
        case .dueDateAscending:
            return filtered.sorted { a, b in
                guard let dateA = a.dueDate else { return false }
                guard let dateB = b.dueDate else { return true }
                return dateA < dateB
            }
        case .dueDateDescending:
            return filtered.sorted { a, b in
                guard let dateA = a.dueDate else { return true }
                guard let dateB = b.dueDate else { return false }
                return dateA > dateB
            }
        }
    }

    func addTask(title: String, description: String, dueDate: Date?) {
        let task = TaskItem(title: title, description: description, dueDate: dueDate)
        modelContext.insert(task)
        saveContext()
        fetchTasks()
    }

    func updateTask(_ task: TaskItem, title: String, description: String, dueDate: Date?) {
        task.title = title
        task.taskDescription = description
        task.dueDate = dueDate
        saveContext()
        fetchTasks()
    }

    func deleteTask(_ task: TaskItem) {
        modelContext.delete(task)
        saveContext()
        fetchTasks()
    }

    func toggleCompletion(_ task: TaskItem) {
        task.isCompleted.toggle()
        saveContext()
        fetchTasks()
    }

    private func saveContext() {
        do {
            try modelContext.save()
        } catch {
            print("Failed to save context: \(error)")
        }
    }
}
