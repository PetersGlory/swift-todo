import Foundation

enum SortOption: String, CaseIterable {
    case newestFirst = "Newest First"
    case oldestFirst = "Oldest First"
    case dueDateAscending = "Due Date \u{2191}"
    case dueDateDescending = "Due Date \u{2193}"
}
