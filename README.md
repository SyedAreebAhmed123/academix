# Academix

**Student Name:** Syed Areeb Ahmed
**Student ID:** SE221002

## Application Screenshots

### Splash Screen
![Splash Screen](./screenshots/Spash-Screen.png)

### Registration Screen
![Registration Screen](./screenshots/Register.png)

### Login Screen
![Login Screen](./screenshots/Login.png)

### Student Dashboard
![Dashboard](./screenshots/Dashboard.png)

### Course Details
![Course Details](./screenshots/Course-Details.png)

## API Integration (CRUD)
- **API Used:** JSONPlaceholder
- **Documentation Reference:** [JSONPlaceholder Guide](https://jsonplaceholder.typicode.com/guide)
- **Branch Name:** `feature/course-api-integration`

### API Dashboard Screenshot
![API Dashboard](./screenshots/API-Dashboard.png)

## Offline Support & State Management
- **Branch Name:** `feature/offline-cache-and-state-manangement`
- **Tools and Packages Used:** `shared_preferences` (for local persistence), `provider` (for state management), `http` (for API requests).
- **Architecture Explanation:** The app utilizes the **Repository Pattern**. A centralized `CourseRepository` acts as the single source of truth, orchestrating data between the remote `CourseService` (REST API) and the local `LocalStorageService` (cache). The UI communicates exclusively with the `CourseController`, which in turn depends on the Repository.
- **Offline & State Management Approach:** The application employs **Optimistic UI Updates**. When a user adds, edits, or deletes a course, the `CourseController` immediately applies the changes to local memory and visually updates the UI before the API call finishes. The data is synchronously cached locally via `SharedPreferences`. If the network request fails, the controller automatically rolls back the local state to ensure data integrity and alerts the user. If the device is offline during a fetch, the repository seamlessly serves the last-known cached data from local storage.

### Offline State Screenshots
![Offline Dashboard](./screenshots/Offline-Dashboard.png)
![Search & Filter](./screenshots/Search-Filter.png)
