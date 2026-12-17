## Database Migration

Use `golang-migrate` to create migration files for initializing the database schema.

### 1. Create Migration Files

Run the following command:

```bash
migrate create -ext sql -dir db/migration -seq init_schema
```

This generates two migration files:

- `000001_init_schema.up.sql` – Creates the database schema.
- `000001_init_schema.down.sql` – Reverts the schema changes.

### 2. Run Database Migrations

Execute the following command to apply all pending migrations:

```bash
migrate -path db/migration \
  -database "postgresql://postgres:<PASSWORD>@localhost:32768/simple_bank?sslmode=disable" \
  -verbose up
```

> **Note:** Replace `<PASSWORD>` with your actual PostgreSQL password. If your password contains special characters such as `@`, URL-encode them (for example, `%40`).

---

## Approaches to Implementing CRUD Operations

There are several approaches to performing CRUD (Create, Read, Update, Delete) operations in Go applications.

### 1. Database/SQL (Standard Library)

- **Performance:** Very fast and straightforward.
- **Field Mapping:** Requires manually mapping SQL query results to Go variables.
- **Limitations:** More prone to manual errors, which may only be detected at runtime.

### 2. GORM (ORM)

- **Development Speed:** Provides built-in CRUD operations, resulting in shorter application code.
- **Querying:** Requires learning GORM's APIs and query-building methods.
- **Performance:** ORM abstraction can introduce overhead compared with direct SQL, depending on the workload and query complexity.

### 3. SQLX

- **Performance:** Lightweight and relatively fast.
- **Field Mapping:** Automatically maps query results to Go structs using struct tags.
- **Limitations:** Many query and mapping errors are detected at runtime rather than compile time.

### 4. SQLC

- **Performance:** Generates efficient Go code that uses SQL directly.
- **Code Generation:** Automatically generates Go functions and structs from SQL queries.
- **Type Safety:** Validates SQL queries against the database schema during code generation, catching many errors before runtime.
- **Database Support:** Strong PostgreSQL support, with MySQL support available but less mature.

---

## Comparison Summary

| Approach | Main Advantage | Main Limitation |
|---|---|---|
| Database/SQL | Maximum control and performance | Manual mapping |
| GORM | Faster development with built-in CRUD | ORM abstraction and overhead |
| SQLX | Simple struct mapping | Runtime query validation |
| SQLC | Type-safe generated Go code | Requires a code-generation workflow |

**Recommendation:** SQLC is a strong choice for this project because it combines the control and performance of handwritten SQL with the convenience of generated Go code.


use go mod init and go mod tidy to install and manage the dependencies