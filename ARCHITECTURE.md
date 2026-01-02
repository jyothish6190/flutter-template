# Architecture Documentation

This project follows the **Clean Architecture** pattern to ensure separation of concerns, maintainability, and testability.

## 🏗 High-Level Architecture

The application is divided into three main layers:

1.  **Presentation Layer (`features/`)**
    *   Visual components (Widgets, Screens)
    *   State management (Riverpod Providers)
    *   Depends on the Domain Layer

2.  **Domain Layer (`domain/`)**
    *   **Entities**: Pure Dart business objects
    *   **Repositories**: Abstract interfaces for data access
    *   **Use Cases**: Encapsulated business logic
    *   Identify business rules here. No external dependencies (no Flutter, no libraries).

3.  **Data Layer (`data/`)**
    *   **Models**: Data transfer objects (DTOs) with serialization logic
    *   **Data Sources**: Direct access to APIs, databases, or local storage
    *   **Repositories**: Concrete implementations of Domain repositories

## 📂 Project Structure

*   `core/`: Shared infrastructure (Router, Design System, Services, Utilities)
*   `data/`: Data layer implementations
*   `domain/`: Business logic and interfaces
*   `features/`: Feature-specific code (Auth, Profile, Home)
*   `shared/`: Shared UI components

## 🔑 Key Decisions

*   **State Management**: Riverpod (`flutter_riverpod`) is used for dependency injection and state management.
*   **Routing**: `go_router` for declarative navigation.
*   **Design System**: Centralized in `core/design_system/` for consistency.
*   **Error Handling**: Standardized `Failure` classes in `core/error/`.
*   **Logging**: `LoggerService` in `core/services/` (wrapper around `logging` package).

## 🧪 Testing Strategy

*   **Unit Tests**: Test logic in Domain (Use Cases) and Data (Repositories) layers.
*   **Widget Tests**: Test UI components in Presentation layer.

## 🔄 Dependency Flow

`Presentation` -> `Domain` <- `Data` (Dependency Inversion)

The Presentation layer talks to the Domain layer (Use Cases/Repositories). The Data layer implements the Domain layer interfaces.
