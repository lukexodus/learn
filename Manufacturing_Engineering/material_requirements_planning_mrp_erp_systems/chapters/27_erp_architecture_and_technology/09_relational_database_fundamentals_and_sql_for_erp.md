## Relational Database Fundamentals and SQL for ERP


### Overview

Relational database concepts and SQL are the concrete implementation mechanism underlying much of what has been discussed structurally in prior topics — the database layer described in Presentation, Application, and Database Layers, the referential integrity underpinning Integrated Database and Single Source of Truth, and the master-data/transactional-data distinction referenced throughout. This topic grounds those architectural concepts in the specific relational model and SQL constructs ERP systems are built on.

### The Relational Model

**Definition**: A data organization model in which information is stored in **tables** (relations), each consisting of **rows** (tuples/records) and **columns** (attributes), with relationships between tables established through shared key values rather than physical nesting or embedding.

**Key Points**

- **Tables represent entities**: In ERP, tables correspond to master data entities (Customer, Item, Vendor) and transactional entities (Sales Order, Purchase Order, Journal Entry) — directly reflecting the master data vs. transactional data distinction discussed in Integrated Database and Single Source of Truth.
- **Primary keys**: Each table has a primary key — one or more columns whose value uniquely identifies each row (e.g., a Customer ID uniquely identifying each customer record). No two rows in a table may share the same primary key value.
- **Foreign keys**: A column (or set of columns) in one table that references the primary key of another table, establishing a relationship. A Sales Order Line table's Customer ID column, referencing the Customer table's primary key, is the literal mechanism by which "a sales order references the customer master by key rather than duplicating it" (as discussed in Integrated Database and Single Source of Truth) is implemented.

```mermaid
erDiagram
    CUSTOMER ||--o{ SALES_ORDER : places
    SALES_ORDER ||--|{ SALES_ORDER_LINE : contains
    ITEM ||--o{ SALES_ORDER_LINE : references
    CUSTOMER {
        string customer_id PK
        string name
        string credit_limit
    }
    SALES_ORDER {
        string order_id PK
        string customer_id FK
        date order_date
    }
    SALES_ORDER_LINE {
        string line_id PK
        string order_id FK
        string item_id FK
        int quantity
    }
    ITEM {
        string item_id PK
        string description
        decimal unit_price
    }
```

### Referential Integrity

**Key Points**

- **Definition**: A database constraint ensuring that a foreign key value in one table must correspond to an existing primary key value in the referenced table — a Sales Order Line cannot reference a Customer ID that doesn't exist in the Customer table.
- **Enforcement prevents orphaned records**: Without referential integrity enforcement, deleting a customer record while sales orders still reference it would leave those orders pointing to a non-existent customer — precisely the class of data inconsistency error the database layer is responsible for preventing, as discussed in Presentation, Application, and Database Layers.
- **Cascading behaviors**: Databases can be configured with cascading rules defining what happens when a referenced row is deleted or updated — e.g., `ON DELETE RESTRICT` (prevent deletion of a customer with existing orders), `ON DELETE CASCADE` (deleting a customer also deletes their orders — rarely appropriate for master data), or `ON DELETE SET NULL`. [Inference] ERP systems typically favor restrictive cascading behavior for master data specifically to prevent accidental loss of transactional history, given the audit and compliance importance discussed in Definition, Scope, and Objectives of ERP.

### Normalization

**Definition**: A systematic process of organizing relational data to minimize redundancy and avoid data anomalies (update, insertion, and deletion anomalies), typically described through a series of "normal forms."

**Key Points**

- **First Normal Form (1NF)**: Each column holds atomic (indivisible) values, and each row is uniquely identifiable — no repeating groups or multi-valued fields within a single column.
- **Second Normal Form (2NF)**: Builds on 1NF; every non-key column must depend on the *entire* primary key (relevant primarily for tables with composite/multi-column primary keys).
- **Third Normal Form (3NF)**: Builds on 2NF; no non-key column may depend on another non-key column (eliminating transitive dependencies) — e.g., a Sales Order table should not store a Customer Name column directly if Customer Name is derivable from the Customer ID foreign key, since that would duplicate data already stored in the Customer master table and risk it going out of sync.
- **Why this matters for the single-source-of-truth principle**: Normalization is the formal database-design discipline underlying the SSOT principle discussed in Integrated Database and Single Source of Truth — storing an attribute once, in its owning table, and referencing it elsewhere by foreign key, is precisely what normalization to 3NF (and beyond) achieves structurally.
- **Deliberate denormalization trade-off**: [Inference] ERP systems sometimes deliberately denormalize specific tables (reintroducing some redundancy) for query performance reasons — e.g., storing a snapshot of the unit price on a sales order line at the time of sale, rather than always deriving it from the current item master price, is actually a *necessary* denormalization (not an error) because historical transactions must preserve the price as it was at transaction time, not the item's current price, which may have since changed.

### Core SQL Operations for ERP Data

**Data Definition Language (DDL)** — defines structure:

```sql
CREATE TABLE customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    credit_limit DECIMAL(12,2)
);

CREATE TABLE sales_order (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);
```

**Data Manipulation Language (DML)** — reads and writes data:

```sql
-- Insert a new sales order
INSERT INTO sales_order (order_id, customer_id, order_date)
VALUES ('SO1001', 'CUST0042', '2026-09-15');

-- Query: orders for a specific customer, joined with customer name
SELECT so.order_id, so.order_date, c.name
FROM sales_order so
JOIN customer c ON so.customer_id = c.customer_id
WHERE c.customer_id = 'CUST0042';

-- Update: adjust a customer's credit limit
UPDATE customer
SET credit_limit = 50000.00
WHERE customer_id = 'CUST0042';
```

**Key Points**

- **JOINs implement relationship traversal**: The `JOIN` clause above is the SQL-level mechanism corresponding conceptually to OData's `$expand` and GraphQL's nested field resolution (discussed in APIs: REST, SOAP, OData, and GraphQL) — retrieving related data across the foreign-key relationship rather than duplicating it.
- **Aggregate queries underpin planning and reporting logic**: MRP netting calculations, capacity load summaries, and financial roll-ups are fundamentally SQL aggregation queries (`SUM`, `GROUP BY`) run against transactional and master data — directly connecting to the OLTP/OLAP performance discussion in In Memory Databases and Columnar Storage, since these aggregate queries are exactly the workload columnar storage optimizes for.

```sql
-- Simplified MRP-style net requirements aggregation
SELECT item_id,
       SUM(gross_requirement) AS total_gross_requirement,
       SUM(on_hand_quantity) AS total_on_hand,
       SUM(gross_requirement) - SUM(on_hand_quantity) AS net_requirement
FROM demand_and_supply_view
GROUP BY item_id
HAVING SUM(gross_requirement) - SUM(on_hand_quantity) > 0;
```

### Transactions and ACID Properties

**Key Points**

- **Atomicity**: A transaction (a group of operations) either completes entirely or not at all — e.g., posting a goods receipt that updates inventory, closes a PO line, and creates a financial posting must succeed as one unit; a partial failure must roll back all three changes, not leave the database in an inconsistent state where inventory was updated but the financial posting wasn't.
- **Consistency**: A transaction moves the database from one valid state to another, respecting all defined constraints (referential integrity, data types, business rules enforced at the database level).
- **Isolation**: Concurrent transactions do not interfere with each other's intermediate states — critical in ERP given many simultaneous users (e.g., two warehouse staff processing shipments against the same inventory item concurrently must not both read a stale on-hand quantity and cause an incorrect double-decrement).
- **Durability**: Once a transaction is committed, it survives system failures — the write-ahead logging mechanism discussed in In Memory Databases and Columnar Storage is precisely how in-memory databases achieve durability despite RAM being the primary (volatile) storage medium.

```mermaid
flowchart TD
    Start[Begin Transaction: Goods Receipt (svg_diagram)]
    Start --> Step1[Update Inventory On-Hand]
    Step1 --> Step2[Close PO Line]
    Step2 --> Step3[Create Financial Posting]
    Step3 --> Check{All steps succeeded?}
    Check -- Yes --> Commit[Commit Transaction]
    Check -- No --> Rollback[Rollback All Changes]
```

### Indexing for Performance

**Key Points**

- **Purpose**: An index is an auxiliary data structure (commonly a B-tree) that allows the database to locate rows matching a query condition without scanning every row in a table — critical for query performance on large ERP transactional tables (sales order history, GL entries) that can contain millions of rows.
- **Trade-off**: Indexes accelerate read queries but impose overhead on write operations (every insert/update must also update relevant indexes), meaning excessive indexing can degrade the write-heavy performance of high-volume transactional tables — a direct manifestation of the OLTP-vs-OLAP tension discussed in Enterprise Systems Landscape and In Memory Databases and Columnar Storage.
- [Inference] ERP database administrators typically tune indexing strategy specifically around known query patterns (e.g., indexing on customer ID and order date for common order-lookup queries) rather than indexing every column, precisely because of this read/write trade-off.

### Relevance to Prior Architectural Topics

| Concept | Connects To |
| --- | --- |
| Primary/foreign keys | Integrated Database and Single Source of Truth — the literal mechanism of "reference, don't duplicate" |
| Referential integrity | Presentation, Application, and Database Layers — what the database layer structurally enforces |
| Normalization/denormalization | Trade-offs between data consistency and query performance |
| ACID transactions | Data consistency guarantees underlying multi-step ERP business transactions |
| Aggregate SQL queries | The underlying mechanism for MRP netting, capacity summaries, and financial roll-ups |
| Indexing | The OLTP/OLAP performance trade-off discussed in In Memory Databases and Columnar Storage |

**Conclusion**

Relational database fundamentals — tables, keys, referential integrity, normalization, and ACID transactions — are not abstract theory but the direct technical substrate that makes ERP's higher-level architectural promises (single source of truth, data integrity, real-time process integration) actually work in practice. Every architectural concept discussed in earlier topics in this chapter — from the layered application model to in-memory columnar storage to microservices' distributed data ownership — is ultimately built on, or a deliberate departure from, these same relational foundations.

**Related Topics**

- SQL Query Optimization and Execution Plan Analysis
- Database Normalization vs. Deliberate Denormalization for Performance
- Concurrency Control: Locking, Isolation Levels, and Deadlock Prevention
- NoSQL and Non-Relational Data Stores in Modern Composable ERP
- Database Administration: Backup, Recovery, and High-Availability Design