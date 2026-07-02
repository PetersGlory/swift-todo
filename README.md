# SwiftTodo

A task management iOS application built with SwiftUI and SwiftData, following the MVVM architecture pattern.

## Features

- **Create Tasks** — Add tasks with a title (required), description (optional), and due date (optional)
- **Edit Tasks** — Update any task's title, description, or due date
- **Delete Tasks** — Swipe-to-delete with a confirmation alert
- **Mark Complete** — Tap to toggle completion status; completed tasks show a checkmark and strikethrough styling
- **Search** — Real-time filtering by task title or description (case-insensitive)
- **Sort** — Newest first, oldest first, due date ascending, due date descending
- **Empty State** — Helpful messages when no tasks exist or no results match the search
- **Dark Mode** — Full support for light and dark appearances

## Requirements

- iOS 17.0+
- Xcode 16.0+
- Swift 5+

## Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Open `SwiftTodo.xcodeproj` in Xcode.
3. Select an iOS 17+ simulator or device.
4. Press `Cmd+R` to build and run.

## Architecture

The project follows the **MVVM (Model-View-ViewModel)** pattern:

```
SwiftTodo/
├── Models/          — SwiftData model (TaskItem)
├── ViewModels/      — Observable data logic (TaskViewModel)
├── Views/           — SwiftUI screens and components
│   ├── TaskListView — Main list with search, sort, and CRUD controls
│   ├── TaskRowView  — Single task row with completion toggle
│   ├── AddTaskView  — Modal form for creating a task
│   └── EditTaskView — Form for editing an existing task
├── Persistence/     — SwiftData container setup
└── Utilities/       — Sort options enum
```

### Data Flow

1. **SwiftTodoApp** creates a `ModelContainer` and injects it into the SwiftUI environment.
2. **ContentView** extracts the `modelContext` and passes it to **TaskListView**.
3. **TaskListView** creates a **TaskViewModel** (`@Observable`, `@MainActor`) which acts as the single source of truth for task data.
4. All CRUD operations go through the ViewModel, which reads/writes to SwiftData via the `modelContext`.
5. Views observe the ViewModel and re-render automatically on state changes.

### Persistence

Tasks are persisted to disk using **SwiftData** (SQLite-backed). Data survives app restarts automatically.

## Technology Stack

| Layer | Technology |
|---|---|
| Language | Swift 5+ |
| UI | SwiftUI |
| Persistence | SwiftData |
| Architecture | MVVM |
| Dependencies | None (Apple-native frameworks only) |

## Screenshots

<!-- Add screenshots here -->

## Author

Built as part of the Swift Apps portfolio.
