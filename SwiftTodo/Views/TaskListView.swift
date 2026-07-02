import SwiftUI

struct TaskListView: View {
    @State private var viewModel: TaskViewModel
    @State private var showingAddSheet = false
    @State private var showingDeleteAlert = false
    @State private var taskToDelete: TaskItem?
    @State private var searchText = ""

    init(modelContext: SwiftData.ModelContext) {
        _viewModel = State(initialValue: TaskViewModel(modelContext: modelContext))
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                searchBar
                    .padding(.horizontal)
                    .padding(.vertical, 8)

                sortPicker
                    .padding(.horizontal)

                if viewModel.filteredTasks.isEmpty {
                    emptyState
                } else {
                    taskList
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTaskView { title, description, dueDate in
                    viewModel.addTask(title: title, description: description, dueDate: dueDate)
                }
            }
            .alert("Delete Task", isPresented: $showingDeleteAlert, presenting: taskToDelete) { task in
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    withAnimation {
                        viewModel.deleteTask(task)
                    }
                }
            } message: { task in
                Text("Are you sure you want to delete \"\(task.title)\"?")
            }
            .onChange(of: searchText) { _, newValue in
                viewModel.searchText = newValue
            }
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            TextField("Search by title or description", text: $searchText)
                .textFieldStyle(.plain)
            if !searchText.isEmpty {
                Button(action: { searchText = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(10)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var sortPicker: some View {
        HStack {
            Text("Sort:")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Picker("Sort", selection: $viewModel.sortOption) {
                ForEach(SortOption.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.menu)
            Spacer()
            Text("\(viewModel.filteredTasks.count) task\(viewModel.filteredTasks.count == 1 ? "" : "s")")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "checklist")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)
            Text(viewModel.searchText.isEmpty ? "No tasks yet" : "No tasks match your search")
                .font(.title2)
                .foregroundStyle(.secondary)
            if viewModel.searchText.isEmpty {
                Button("Create your first task") {
                    showingAddSheet = true
                }
                .buttonStyle(.bordered)
            }
            Spacer()
        }
    }

    private var taskList: some View {
        List {
            ForEach(viewModel.filteredTasks) { task in
                NavigationLink(destination: EditTaskView(task: task, onSave: { title, description, dueDate in
                    viewModel.updateTask(task, title: title, description: description, dueDate: dueDate)
                })) {
                    TaskRowView(task: task, onToggle: {
                        withAnimation {
                            viewModel.toggleCompletion(task)
                        }
                    })
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        taskToDelete = task
                        showingDeleteAlert = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}
