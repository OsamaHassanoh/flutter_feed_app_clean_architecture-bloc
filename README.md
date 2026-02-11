# 📱 Feed App - Clean Architecture with Bloc

A production-ready Flutter feed application demonstrating **Clean Architecture**, **Bloc state management**, and **SOLID principles**.


## ✨ Features

- ✅ **Multi-section Feed** (Discover, Following, Trending)
- ✅ **Pull to Refresh**
- ✅ **Image Caching**
- ✅ **Post Details**
- ✅ **Error Handling with Retry**
- ✅ **Loading States**
- ✅ **Offline Support Ready**
- ✅ **Responsive UI**

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:
```
┌─────────────────────────────────────────────┐
│           Presentation Layer                │
│  (Bloc, Events, States, UI Widgets)        │
└──────────────────┬──────────────────────────┘
                   │
┌──────────────────▼──────────────────────────┐
│             Domain Layer                     │
│   (Entities, Use Cases, Repository          │
│            Interfaces)                       │
└──────────────────┬──────────────────────────┘
                   │
┌──────────────────▼──────────────────────────┐
│              Data Layer                      │
│  (DTOs, Data Sources, Repository            │
│        Implementation)                       │
└─────────────────────────────────────────────┘
```

### Layer Responsibilities

#### 🎨 Presentation Layer
- **Bloc**: State management
- **Events**: User actions
- **States**: UI states (Loading, Loaded, Error)
- **Widgets**: Reusable UI components

#### 🎯 Domain Layer
- **Entities**: Core business models (pure Dart)
- **Use Cases**: Business logic
- **Repository Interfaces**: Contracts for data access

#### 📦 Data Layer
- **DTOs**: Data Transfer Objects
- **Data Sources**: API/Local database access
- **Repository Implementation**: Implements domain contracts
- **Mappers**: DTO ↔ Entity conversion

---

## 📂 Project Structure
```
lib/
├── main.dart                          # App entry point
│
├── core/                              # Shared infrastructure
│   ├── di/
│   │   └── injection_container.dart   # Dependency injection setup
│   ├── network/
│   │   ├── network_service.dart       # HTTP client (Dio)
│   │   └── api_endpoints.dart         # API URLs
│   └── error/
│       ├── failures.dart              # Domain failures
│       └── exceptions.dart            # Data exceptions
│
└── features/                          # Features
    └── feed/
        ├── data/
        │   ├── models/
        │   │   ├── feed_response_dto.dart
        │   │   ├── feed_section_dto.dart
        │   │   ├── post_dto.dart
        │   │   └── user_dto.dart
        │   ├── datasources/
        │   │   └── feed_remote_datasource.dart
        │   └── repositories/
        │       └── feed_repository_impl.dart
        │
        ├── domain/
        │   ├── entities/
        │   │   ├── feed_section_entity.dart
        │   │   ├── post_entity.dart
        │   │   └── user_entity.dart
        │   ├── repositories/
        │   │   └── feed_repository.dart
        │   └── usecases/
        │       └── fetch_feeds_usecase.dart
        │
        └── presentation/
            ├── bloc/
            │   ├── feed_bloc.dart
            │   ├── feed_event.dart
            │   ├── feed_event.freezed.dart
            │   ├── feed_state.dart
            │   └── feed_state.freezed.dart
            ├── screens/
            │   ├── feed_screen.dart
            │   └── post_detail_screen.dart
            └── widgets/
                ├── feed_content.dart
                ├── feed_post_card.dart
                ├── loading_widget.dart
                └── error_widget.dart
```



## 🎯 SOLID Principles Implementation

### **S** - Single Responsibility Principle
Each class has one reason to change:
```dart
✅ FeedBloc        → Manages feed state
✅ FetchFeedsUseCase → Fetches feeds
✅ FeedRepository   → Data access
```

### **O** - Open/Closed Principle
Open for extension, closed for modification:
```dart
✅ Abstract FeedRepository (interface)
✅ Concrete FeedRepositoryImpl (implementation)
```

### **L** - Liskov Substitution Principle
Implementations are substitutable:
```dart
✅ FeedRepository repository = FeedRepositoryImpl();
✅ FeedRepository mockRepo = MockFeedRepository();
```

### **I** - Interface Segregation Principle
Focused interfaces:
```dart
✅ FeedRepository    → Only feed operations
✅ NetworkService    → Only network operations
```

### **D** - Dependency Inversion Principle
Depend on abstractions:
```dart
✅ FetchFeedsUseCase(FeedRepository repository)  // Interface
❌ FetchFeedsUseCase(FeedRepositoryImpl repo)    // Concrete
```



## 🎨 Design Patterns Used

### 1. **Repository Pattern**
```dart
abstract class FeedRepository {
  Future<Either<Failure, List<FeedSectionEntity>>> fetchFeeds();
}
```

### 2. **Use Case Pattern**
```dart
class FetchFeedsUseCase {
  Future<Either<Failure, List<FeedSectionEntity>>> execute();
}
```

### 3. **BLoC Pattern**
```dart
class FeedBloc extends Bloc<FeedEvent, FeedState> {
  // State management
}
```

### 4. **Factory Pattern**
```dart
getIt.registerFactory<FeedBloc>(() => FeedBloc(getIt()));
```

### 5. **Singleton Pattern**
```dart
getIt.registerLazySingleton<NetworkService>(() => NetworkService());
```
