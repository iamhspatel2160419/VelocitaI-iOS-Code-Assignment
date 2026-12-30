# FinanceHub - iOS Banking App

A clean architecture iOS app with MVVM, dependency injection, and proper layering.

## Architecture

Flow: Screens → ViewModels → UseCases → Repositories → Services → Models

## Folder Structure

Screens/ (UI)
ViewModels/ (State)
Services/ (Network, Repositories, UseCases)
Components/ (Reusable UI)
Models/ (Data objects)

## Tests

2 unit tests:
- testLoginValidationWithValidCredentials/InvalidCredentials
- testUserRetrievalSuccess/Failure

Uses mocks so no real API calls needed.

## Key Things

- Uses protocols for everything (HTTPClientProtocol, UserRepositoryProtocol, etc)
- AppDependencies container wires all dependencies
- Reusable components created
