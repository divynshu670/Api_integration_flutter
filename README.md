# Flutter API Integration Assignment – Guidelines

## 📌 Assignment Title

**Flutter API Integration Practice – JSONPlaceholder**

---

## 🎯 Objective

The goal of this assignment is to help students **practice real-world API integration in Flutter**. Students will work with public APIs, handle asynchronous data, display responses on UI, and gradually refactor code into a clean, scalable structure.

This assignment focuses on **understanding**, not just copying code.

---

## 🧩 Given Starter Code

You are provided with a **single-file Flutter project** (`main.dart`) that contains:

* API constants
* Network calls
* UI screens
* Navigation logic

All logic is intentionally kept in **one file**.

👉 Your task is to **refactor, enhance, and extend** this code.

---

## 🌐 APIs Used

All APIs are from **JSONPlaceholder**:

* Posts
* Comments
* Albums
* Photos
* Todos
* Users

A total of **15 APIs** are already defined in constants.

---

## 🛠️ Tasks (Mandatory)

### 1️⃣ Project Structure Refactoring

Split the single file into proper folders:

```
lib/
 ├── constants/
 │    └── api_constants.dart
 ├── services/
 │    └── api_service.dart
 ├── models/
 │    └── post.dart, user.dart, todo.dart
 ├── screens/
 │    ├── home_screen.dart
 │    └── api_screen.dart
 └── main.dart
```

---

### 2️⃣ API Service Layer

* Move all HTTP logic into `ApiService`
* Use a reusable method like:

  * `getRequest(String url)`
* Handle:

  * Success
  * Error responses
  * Exceptions

---

### 3️⃣ Model Classes

Convert raw JSON into models:

Examples:

* Post
* User
* Todo

Each model must include:

* fromJson()
* toJson()

❌ No direct `Map<String, dynamic>` usage in UI

---

### 4️⃣ UI Improvements

* Display meaningful fields instead of `.toString()`
* Use:

  * ListTile
  * Card
  * Proper spacing & typography

Example:

* Post → title + body
* User → name + email
* Todo → title + completed status

---

### 5️⃣ Loading & Error Handling

* Show loading indicator while fetching data
* Show user-friendly error messages
* Handle empty state

---

## ⭐ Bonus Tasks (Optional but Recommended)

### 🔹 POST API Integration

* Create a new screen
* Send POST request to `/posts`
* Use TextFields to input data

---

### 🔹 Pagination

* Implement pagination for posts
* Load more data when user scrolls

---

### 🔹 State Management

Refactor using **any one**:

* Provider
* Riverpod
* Bloc

---

### 🔹 Clean Architecture

Follow:

* UI → ViewModel → Service
* No business logic inside widgets

---

## 📦 Submission Guidelines

* Push code to **GitHub**
* Repository name: `api_integration_assignment`
* Include a `README.md` with:

  * Project overview
  * APIs used
  * Folder structure
  * Screenshots

---

## 📝 Evaluation Criteria

| Criteria        | Weight |
| --------------- | ------ |
| API integration | 25%    |
| Code structure  | 25%    |
| UI quality      | 20%    |
| Error handling  | 15%    |
| Best practices  | 15%    |

---

## 🚫 Common Mistakes to Avoid

* Keeping everything in one file
* Writing API calls inside widgets
* No error handling
* Direct JSON usage in UI
* Hardcoding values

---

## 💡 Learning Outcome

By completing this assignment, you will:

* Understand REST APIs
* Write clean Flutter code
* Learn async programming
* Build scalable app architecture
* Be industry-ready for API-based apps

---

## ✅ Final Note

This assignment is **not about finishing fast**.
It is about writing **clean, readable, maintainable code**.

> "First make it work, then make it clean."

Happy coding 🚀
