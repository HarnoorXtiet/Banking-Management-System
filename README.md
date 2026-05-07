# Banking Management System (PostgreSQL RDBMS)

A relational database management system built in PostgreSQL to model and manage core banking operations — customers, accounts, transactions, loans, cards, branches, employees, and services. The project demonstrates end-to-end database design including schema modeling, normalization, constraints, indexing, triggers, stored procedures, views, and functions.

Built as the final project for the Database Management Systems course at Thapar Institute of Engineering and Technology.

## Tech Stack

- **Database:** PostgreSQL
- **Language:** SQL (DDL, DML, PL/pgSQL)
- **Tools:** pgAdmin, Lucidchart (for ERD)

## Features

- 13 normalized tables covering customers, accounts, transactions, loans, payments, branches, employees, bankers, cards, card transactions, credit card details, services, and customer services
- Foreign key constraints across all relationships to enforce referential integrity
- ENUM types for account types, transaction types, loan types, card types, employee positions, and status values
- Indexes on frequently queried columns to improve read performance
- Triggers for automatic timestamp updates, transaction logging, balance enforcement, and loan status updates
- Stored procedures for common operations across all entities (account creation, customer onboarding, loan disbursal, payment processing, etc.)
- Views for simplified reporting on accounts, customers, employees, loans, and transactions
- User-defined functions for entity-specific calculations and lookups

## Entity-Relationship Diagram

The full ERD is available in `erd.png` and `output.pdf`.

## Repository Structure

```
Banking-Management-System/
├── schema/                  # Table creation, constraints, indexes
├── data/                    # Sample data inserts
├── triggers/                # Database triggers
├── procedures/              # Stored procedures
├── views/                   # Database views
├── functions/               # User-defined functions
├── erd.png                  # Entity-Relationship Diagram
├── output.pdf               # Full ERD documentation
├── LICENSE                  # MIT License
└── README.md
```

## Setup

### Prerequisites

- PostgreSQL 13 or later
- A SQL client like pgAdmin, DBeaver, or `psql`

### Installation

1. **Create the database:**
   ```sql
   CREATE DATABASE banking_management;
   \c banking_management
   ```

2. **Create schema, constraints, and indexes (in order):**
   ```bash
   psql -d banking_management -f schema/"creating schema.sql"
   psql -d banking_management -f schema/02_create_constraints.sql
   psql -d banking_management -f schema/03_create_indexes.sql
   ```

3. **Insert sample data:**
   ```bash
   psql -d banking_management -f data/"insert data.sql"
   ```

4. **Load triggers, procedures, views, and functions:**
   ```bash
   for f in triggers/*.sql procedures/*.sql views/*.sql functions/*.sql; do
     psql -d banking_management -f "$f"
   done
   ```

## Key Design Decisions

- **ENUMs over lookup tables** for fixed value sets (account types, transaction types, etc.) — improves type safety and query performance for small, stable domains.
- **Separate `Bankers` and `Employees` tables** because bankers have a one-to-one relationship with branches (UNIQUE constraint on `branch_id`), while regular employees can share branches.
- **Audit trail via timestamp triggers** on customer, account, and employee tables — every update automatically refreshes `updated_at`.
- **Card_Transactions decoupled from Transactions** so card-specific operations (POS, ATM withdrawals) can be tracked separately from general account transfers.

## License

MIT License — see [LICENSE](LICENSE).
