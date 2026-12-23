# RetailBanking — iOS Application

## Overview

RetailBanking is a simplified retail banking iOS application developed using Swift and SwiftUI as part of an iOS coding assessment.
The application demonstrates clean architecture, MVVM, REST API integration, mock authentication, account summaries, bottom tab navigation, and unit testing.

## Media
https://github.com/user-attachments/assets/71df3720-2ee6-48fb-af09-b6dd8d1adfa0

https://github.com/user-attachments/assets/c91e2bea-860e-4148-a07d-d19258bc39ec


## Features
- Native iOS Launch Screen.
- Login with mock authentication.
- Home dashboard displaying customer information.
- Account summary with locally mocked account data.
- Bottom tab navigation:
  - Home
  - Payments
  - Cards
  - Profile
- REST API integration using URLSession.
- Async/await networking.
- Loading and error states.
- Retry functionality.
- Pull-to-refresh customer data.
- Mock session persistence with logout.
- Account details navigation.
- Accessibility labels for account actions.
- Unit tests using Apple's Swift Testing framework.

## Technology Stack
Minimum deployment target: iOS 17+
Development environment: Xcode 27.0

| Technology | Purpose |
|---|---|
| Swift | Programming language |
| SwiftUI | User interface |
| MVVM | Presentation architecture |
| Clean Architecture | Separation of responsibilities |
| URLSession | REST API networking |
| async/await | Asynchronous operations |
| Swift Testing | Unit testing |
| @Observable | ViewModel state management |

## Architecture
The application follows Clean Architecture with MVVM.

### App Layer
Composes application dependencies and controls root-level navigation.
- RetailBankingAppApp
- AppRootView
- AppCoordinator
- AppDependencies

### Core Layer
Contains shared state and reusable UI components.
- CustomerStore
- ErrorView

### Presentation Layer
Responsible for feature UI, presentation state, and feature navigation.
- Authentication views and view models
- Home views, view models, components, and navigation
- Profile views and view models
- Payments and Cards placeholder views

### Domain Layer
Contains application business logic, domain models, and repository contracts.
- Customer
- BankAccount
- AuthenticationRepository
- CustomerRepository
- LoginUseCase
- GetCustomerUseCase

### Data Layer
Responsible for networking, API models, data mapping, repository implementations, and mock data.
- NetworkClient
- CustomerAPIService
- CustomerDTO
- CustomerRepositoryImpl
- MockAuthenticationRepository
- MockAccountData

### Tests
`RetailBankingAppTests` contains Swift Testing tests with fake repositories so test runs do not depend on the network.

### Core Application Flow
View → ViewModel → Use Case → Repository → Data Source
Dependencies are provided through AppDependencies.

## API Integration
The application uses the following public REST API:
`https://jsonplaceholder.typicode.com/users`
HTTP Method: GET
The first user returned by the API is used as the mock signed-in customer.

Customer information displayed:
- Name
- Username
- Email

The API response is decoded into a DTO and mapped into the Customer domain model.

## Mock Authentication
The application uses local mock authentication.

| Field | Value |
|---|---|
| Username | testuser |
| Password | Password123 |

No password is persisted.

## Mock Account Information
Account information is maintained locally.

| Account | Account Number | Balance |
|---|---|---:|
| Current Account | ****1234 | £5,250.00 |
| Savings Account | ****5678 | £12,750.00 |
| Credit Card | ****9012 | £1,200.00 |
The credit card amount represents an outstanding balance.

## Unit Testing
The project uses Apple's Swift Testing framework.

Tests cover:
- Successful login.
- Empty username validation.
- Successful customer data loading.
- Customer data loading failure.
- Logout clears the persisted mock session.

Fake repositories are injected into the use cases and ViewModels to avoid real network dependencies during these tests.
Run tests using:
`Cmd + U`

## Build Instructions
1. Open the provided Xcode project in Xcode 27.
2. Select the RetailBanking application scheme.
3. Select an iOS Simulator or connected device.
4. Build and run using `Cmd + R`.
5. Run unit tests using `Cmd + U`.

## Design Decisions
- Clean Architecture separates business logic from infrastructure.
- MVVM keeps presentation logic outside SwiftUI views.
- Dependency injection improves testability and reduces coupling.
- URLSession provides native networking without third-party dependencies.
- async/await simplifies asynchronous API operations.
- Decimal is used for financial amounts to avoid common floating-point precision issues.
- Mock account data avoids requiring a real banking backend.
- Swift Testing provides readable and maintainable unit tests.

## Limitations
- Authentication is mocked and does not use a real authentication service.
- Account information is locally mocked.
- JSONPlaceholder provides sample customer data, not banking information.
- Payments and Cards screens are placeholders.
- No real financial transactions are supported.
- Session persistence is a mock UserDefaults flag, not production authentication or secure token storage.

## Future Improvements

- Integrate real authentication and account APIs.
- Implement transaction history.
- Add payment functionality with appropriate security controls.
- Add UI tests and expand accessibility coverage.
- Expand network and repository test coverage.

## Disclaimer
This application is developed solely for demonstration and assessment purposes. It is not intended for real banking transactions or production use.

