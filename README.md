# flutter_practical_demo

A Flutter application that demonstrates fetching posts from an API, managing state efficiently, and persisting user bookmarks using local storage.

---

## 📱 Flutter Posts App

This project showcases clean architecture, Provider-based state management, and a responsive UI with search, bookmarks, and pull-to-refresh functionality.

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

- Flutter SDK (stable channel)
- Android Studio or VS Code
- Android Emulator / iOS Simulator or a physical device

---

### 🔧 Installation & Run

### For Android
```bash
cd flutter_practical_demo
flutter pub get
flutter run
```

### For iOS
```bash
cd flutter_practical_demo
flutter pub get
cd ios
pod install
flutter run
```

### 🔧 Installation & Run

The project follows a clean and scalable architecture, separating UI, business logic, and data layers.

---

###  State Management

- **Provider** is used for simplicity and scalability
- `PostProvider` acts as the single source of truth for:
  - Posts
  - Filtered posts
  - Bookmarked posts
  - Loading and error states

---

###  API Handling

- All network calls are centralized in `ApiService`
- Status-code–based error handling:
  - **401** – Unauthorized  
  - **403** – Forbidden  
  - **404** – Not Found  
  - **500** – Server Error
- `PostRepository` abstracts API logic from the UI layer

---

###  User Handling

- Users are fetched once and stored in a `Map<int, User>`
- Posts reference users via `userId`
- Enables **O(1)** lookup instead of repeated API calls
- Improves performance and avoids redundant network requests

---

###  UI Architecture

- UI widgets are kept **stateless**
- Business logic lives inside providers
- Reusable UI components:
  - Custom AppBar
  - SearchBar
  - Empty state widgets

---

###  Performance & UX Enhancements

- Pull-to-refresh for reloading data
- SharedPreferences used for persistent bookmarks
- Smooth loading and error handling states

---

### Screenshots

#### Posts Screen
![Posts Screen](assets/images/posts_screen.png)

#### Bookmarks Screen
![Bookmarks Screen](assets/images/bookmark_screen.png)