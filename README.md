# FinanceHub - iOS Banking App

FinanceHub is an iOS banking application developed using Swift. The project follows MVVM and Clean Architecture principles to keep the code clean, reusable, and easy to maintain.

## Architecture

Screens → ViewModels → UseCases → Repositories → Services → Models

## Folder Structure

- Screens – UI screens
- ViewModels – Handles UI logic and state
- Services – API and network-related logic
- Components – Reusable UI components
- Models – Data models
- Repositories – Handles data operations
- UseCases – Handles business logic

## Key Features

- Implemented MVVM architecture.
- Used Dependency Injection through AppDependencies.
- Used protocols like HTTPClientProtocol and UserRepositoryProtocol.
- Created reusable UI components.
- Used mock objects for unit testing.

## Unit Tests

Added unit tests for:

- Login validation with valid and invalid credentials.
- User retrieval success and failure scenarios.

Tests use mock objects, so no real API calls are required.
