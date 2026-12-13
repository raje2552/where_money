# where_money

A mobile application for personal and business financial management. The app enables individuals, entrepreneurs, and business owners to track cash flows, monitor revenues and liquidity, manage sales and purchases ledgers, and track customer and supplier accounts.

---

## App Features

- **Portfolio & Business Entities Management**:
  - Track investment portfolio performance, compound revenues, and distributable net profit.
  - Monitor bank accounts and cash boxes for each entity independently.
  - View asset allocation charts and monthly budget progress bars.

- **Accounting Ledgers**:
  - **Sales & Progress Invoices Ledger**: Track received payments and active progress claims.
  - **Purchases & Suppliers Ledger**: Track supply bills, paid amounts, and outstanding payables.

- **Contacts Management (Customers, Suppliers & Importers)**:
  - Categorized contact directory (Sales Customers, Material Suppliers, Importers/Exporters).
  - Direct phone calls or instant WhatsApp messaging with a single tap.
  - Generate account statements and track receivables/debts.

- **Multi-Currency & Localization**:
  - Primary currency selector (Saudi Riyal, US Dollar, Euro, UAE Dirham) with instant reactive conversion across all screens.
  - Dual language support (Arabic and English) with dynamic layout direction (RTL / LTR).
  - Support for both Light Mode and Dark Mode.

---

## Architecture (Clean Architecture)

The project adheres to **Clean Architecture** principles using **GetX** for state management, dependency injection, and navigation:

- **Core**: Contains core services, themes, colors, and shared utilities.
- **Domain**: Contains entities, repository contracts, and use cases.
- **Data**: Contains models, local data sources, and repository implementations.
- **Presentation**: Contains pages, GetX controllers, and custom widgets.

---

## Completed Pages

- **PortfolioOverviewPage**: Investment portfolio and revenue overview.
- **BusinessEntityDetailPage**: Company details, liquidity breakdown, and accounting ledgers.
- **SalesLedgerPage**: Sales and progress invoices ledger workspace.
- **PurchasesLedgerPage**: Purchases and supplier invoices ledger workspace.
- **TransactionsPage**: Grouped transaction feed and journal entries.
- **TransactionDetailPage**: Detailed transaction breakdown and actions.
- **AddTransactionPage**: Record new transaction, payment accounts, and categories.
- **CustomersPage**: Manage sales customers, suppliers, and importers/exporters.
- **AddCustomerPage**: Register a new contact entity.
- **SettingsPage**: General preferences, user profile, language, and theme configuration.

---

## Dependencies & Packages

- **flutter**: Core application framework.
- **get**: State management, dependency injection, and routing.
- **equatable**: Value equality comparison for entities and models.
- **dartz**: Functional error handling in the domain layer.
- **get_storage**: Fast key-value local storage.
- **shared_preferences**: Persistent user preferences storage (language, currency, dark mode).
- **url_launcher**: External interactions for phone calls and WhatsApp messaging.
