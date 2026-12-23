# RetailBanking — iOS Application

## Overview

RetailBanking is a simplified retail banking iOS application developed using Swift and SwiftUI as part of an iOS coding assessment.

The application demonstrates clean architecture, MVVM, REST API integration, mock authentication, account summaries, bottom tab navigation, and unit testing.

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
- Unit tests using Apple's Swift Testing framework.

## Technology Stack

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

Minimum deployment target: iOS 17+

Development environment: Xcode 26

External dependencies: None.

## Architecture

The application follows Clean Architecture with MVVM.

### Presentation Layer

Responsible for displaying UI and managing presentation state.

- Views
- ViewModels
- AppCoordinator
- MainTabView

### Domain Layer

Contains application business logic and domain models.

- Customer
- BankAccount
- AuthenticationRepository
- CustomerRepository
- LoginUseCase
- GetCustomerUseCase

### Data Layer

Responsible for networking, data mapping, and mock data.

- NetworkClient
- CustomerAPIService
- CustomerDTO
- CustomerRepositoryImpl
- MockAuthenticationRepository
- MockAccountData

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

Account information is maintained locally for assessment purposes.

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

Fake repositories are injected into the use cases and ViewModels to avoid real network dependencies during these tests.

Run tests using:

`Cmd + U`

## Build Instructions

1. Open `RetailBanking.xcodeproj` in Xcode 26.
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
- No persistent user session or production security implementation is included.

## Future Improvements

- Integrate real authentication and account APIs.
- Implement transaction history.
- Add payment functionality with appropriate security controls.
- Introduce persistent session management.
- Add UI tests and accessibility improvements.
- Expand network and repository test coverage.

## Disclaimer

This application is developed solely for demonstration and assessment purposes. It is not intended for real banking transactions or production use.

