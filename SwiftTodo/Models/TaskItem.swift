import Foundation
import SwiftData

@Model
final class TaskItem {
    var id: UUID
    var title: String
    var taskDescription: String
    var dueDate: Date?
    var isCompleted: Bool
    var createdAt: Date

    init(title: String, description: String = "", dueDate: Date? = nil) {
        self.id = UUID()
        self.title = title
        self.taskDescription = description
        self.dueDate = dueDate
        self.isCompleted = false
        self.createdAt = Date()
    }
}
