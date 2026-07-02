# To-Do App

## Project Overview

Build a task management application using SwiftUI. The project should demonstrate SwiftUI fundamentals, state management, data persistence, and clean UI implementation.

---

# Objectives

Evaluate:

* SwiftUI basics
* State management
* Data flow
* CRUD operations
* Local persistence
* MVVM architecture

---

# Technical Requirements

## Language

* Swift 5+

## Frameworks

* SwiftUI

## Minimum iOS Version

* iOS 16+

---

# Core Features

## Task List

Display all tasks.

Each task should contain:

* Title
* Description
* Due date
* Completion status

---

## Create Task

Allow users to:

* Add title
* Add description
* Select due date

Validation:

* Title required
* Due date optional

---

## Update Task

Allow users to:

* Edit title
* Edit description
* Change due date

---

## Delete Task

Support:

* Swipe to delete
* Delete confirmation

---

## Mark Complete

Users should be able to:

* Toggle completed state

Completed tasks should:

* Display checkmark
* Show visual distinction

---

# State Management

Developer must use:

* @State
* @Binding
* @StateObject
* @ObservedObject

Demonstrate understanding of data flow in SwiftUI.

---

# Persistence

Implement local storage.

Preferred:

* SwiftData
* Core Data

Alternative:

* UserDefaults

Tasks must persist after app restart.

---

# Screens

## Task List Screen

Display:

* All tasks
* Search field
* Add button

---

## Add Task Screen

Display:

* Form inputs
* Save button

---

## Edit Task Screen

Display:

* Existing task data
* Update button

---

# Search Functionality

Allow filtering tasks by:

* Title
* Description

Search should update results in real time.

---

# Sorting

Support:

* Newest first
* Oldest first
* Due date ascending
* Due date descending

---

# Architecture

Use MVVM.

Structure:

Project
├── Models
├── ViewModels
├── Views
├── Persistence
└── Utilities

---

# UI Requirements

Use native SwiftUI components:

* NavigationStack
* List
* Form
* DatePicker
* Toolbar

Application should support:

* Light mode
* Dark mode

---

# Deliverables

Developer must provide:

* Source code
* README setup guide
* Screenshots
* Architecture explanation

---

# Bonus Features

Optional:

* Task categories
* Priority levels
* Notifications
* Drag-and-drop sorting
* Widget support

---

# Evaluation Criteria

* SwiftUI fundamentals
* State management
* Data persistence
* Code quality
* Architecture
* User experience
* Maintainability
