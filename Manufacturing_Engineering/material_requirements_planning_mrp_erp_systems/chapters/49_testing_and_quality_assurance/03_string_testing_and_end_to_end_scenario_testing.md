## String Testing and End to End Scenario Testing


### Overview

String testing (also called scenario testing or thread testing) and end-to-end scenario testing validate that a connected sequence of transactions — spanning multiple functions, modules, or systems — behaves correctly as a whole business process, not just as isolated individual transactions. This test level sits between unit/configuration testing and full System Integration Testing (SIT), specifically targeting the correctness of **process flow and data handoffs** across a realistic business sequence.

### Definition and Positioning in the Test Pyramid

**Key Points**

- **String testing**: validates a "string" or thread of connected transactions within a single functional area or module — e.g., the sequence create sales order → allocate inventory → pick → pack → ship → invoice, all within order-to-cash
- **End-to-end (E2E) scenario testing**: extends this concept further, validating a complete business process that may span multiple modules and connected systems — e.g., customer order placed in e-commerce → demand signal reaches MRP → production planned → materials procured → manufactured → shipped → invoiced → payment received
- Sits logically after unit/configuration testing (which validates individual rules in isolation) and typically overlaps with or leads directly into System Integration Testing (SIT), since realistic end-to-end scenarios inherently cross system boundaries

```mermaid
flowchart LR
    A[Unit/Configuration<br/>Testing] --> B[String Testing<br/>Connected Transaction Sequences]
    B --> C[End-to-End<br/>Scenario Testing]
    C --> D[System Integration<br/>Testing - SIT]
    D --> E[User Acceptance<br/>Testing - UAT]
```

### Why String/E2E Testing Matters in MRP/ERP

**Key Points**

- Individual transactions can each pass their own configuration testing while still producing an **incorrect combined outcome** when chained together — e.g., a correctly configured MRP lot-sizing rule combined with a correctly configured lead time offset might still produce an infeasible plan when both interact within a multi-level BOM
- MRP/ERP business processes are inherently sequential and interdependent: a defect early in a chain (e.g., incorrect BOM component consumption) can silently propagate and manifest as an unrelated-seeming error much later (e.g., incorrect finished goods costing)
- String/E2E testing is specifically designed to catch these **propagation and handoff defects** that unit-level testing structurally cannot detect

### Core MRP/ERP Process Strings

| Process String | Typical Sequence |
| --- | --- |
| Order-to-Cash | Order entry → credit check → inventory allocation → pick/pack → ship → invoice → cash application |
| Procure-to-Pay | Requisition → PO creation → approval → goods receipt → invoice matching → payment |
| Plan-to-Produce | Demand forecast/order → MRP planning → work order release → material issue → production → completion → inventory receipt |
| Record-to-Report | Transaction posting → period-end close → financial consolidation → reporting |

### Designing String Test Scenarios

#### Scenario Selection

**Key Points**

- Scenarios should be derived from **realistic, high-frequency, or high-risk business situations** rather than arbitrary technical paths — prioritizing coverage based on actual business process volume and criticality
- Should include both **standard paths** (the typical, expected flow) and **variant paths** (exception handling: partial shipments, order cancellations mid-process, backorders, returns, rework)
- **Cross-functional scenarios** deserve particular attention, since they are most likely to expose handoff defects between functional teams/modules that individually tested their own area but did not validate the connection point

#### String Test Design Flow

```mermaid
flowchart TD
    A[Identify Core Business<br/>Process Strings] --> B[Map Each Step &<br/>System/Module Involved]
    B --> C[Define Expected Data State<br/>at Each Step]
    C --> D[Design Standard Path<br/>+ Variant/Exception Paths]
    D --> E[Execute Sequentially,<br/>Validating State at Each Step]
    E --> F[Confirm Final Outcome<br/>Matches Business Expectation]
```

### Example: Plan-to-Produce String Test

**Example**

Scenario: A sales order triggers make-to-order production requiring purchased raw material.

1. **Sales order created** for 100 units of a finished good with insufficient on-hand inventory — validate the order is correctly accepted and flagged for production
2. **MRP planning run executed** — validate a planned production order is generated for the finished good, and a dependent planned purchase order is generated for the raw material shortage, with correct quantities and dates per the BOM and lead times
3. **Purchase order released and goods received** — validate raw material inventory increases correctly and the dependent production order's material availability status updates accordingly
4. **Production order released and completed** — validate component consumption (backflush or manual issue) correctly relieves raw material inventory and finished goods inventory increases by the completed quantity
5. **Finished goods shipped against the original sales order** — validate inventory is relieved, the sales order status updates to shipped, and an invoice is generated
6. **Final validation** — confirm the complete audit trail (sales order → planned orders → purchase order → production order → shipment → invoice) is correctly linked and traceable, and that all intermediate inventory and financial postings are accurate at each step

Each step's output becomes the next step's input — a defect at any point (e.g., an incorrect BOM quantity) would only become visible when the downstream steps produce unexpected results, which is precisely why this sequential, connected validation is necessary beyond isolated unit tests of each individual transaction type.

### Validating State at Each Step

**Key Points**

- Unlike isolated transaction testing, string testing requires validating **system state** (inventory levels, order statuses, financial postings) at each intermediate step, not just the final outcome — this allows defects to be isolated to the specific step that introduced them rather than only being detected at the end of a long chain
- **Checkpoints** should be defined for each major step in the scenario, with expected values documented in advance (similar to configuration testing, but applied at the process-flow level)
- Automated data validation queries (comparing actual system state against expected values at each checkpoint) can significantly accelerate string test execution and improve defect isolation precision compared to purely manual end-of-scenario review

### Exception and Variant Path Testing

**Key Points**

- Real business processes frequently deviate from the ideal happy path: partial deliveries, order changes mid-process, cancellations, returns, and rework are common and must be explicitly tested, not assumed to "probably work" if the happy path works
- **Exception scenarios of particular importance in MRP contexts**: a production order partially completed with scrap, a purchase order received in multiple partial shipments, an engineering change mid-production requiring inventory disposition of obsolete components
- Variant path testing often reveals defects the happy path masks, since exception handling logic is frequently less thoroughly configured/coded than the primary flow

### Cross-System End-to-End Scenarios

```mermaid
flowchart LR
    A[E-Commerce:<br/>Order Placed] --> B[ERP:<br/>Sales Order Created]
    B --> C[MRP:<br/>Planning Run]
    C --> D[MES:<br/>Production Executed]
    D --> E[WMS:<br/>Pick/Pack/Ship]
    E --> F[TMS:<br/>Carrier Booking]
    F --> G[ERP:<br/>Invoice Generated]
    G --> H[Bank Integration:<br/>Payment Received]
```

**Key Points**

- When a scenario spans multiple connected systems (as in the diagram above), string/E2E testing overlaps substantially with System Integration Testing — the distinction is often one of emphasis (business process correctness vs technical integration mechanics) rather than a strictly separate test phase
- Cross-system scenarios require **coordinated test environments**: all connected systems must be available, correctly configured, and populated with consistent, compatible test data simultaneously — a common logistical challenge in large ERP programs with many connected systems
- Timing dependencies (e.g., waiting for a batch interface to run before the next step can be validated — see Batch vs Real Time Integration) must be accounted for in test scheduling, particularly for scenarios spanning batch-integrated systems

### Documentation and Test Evidence

**Key Points**

- String/E2E test execution should capture evidence at each checkpoint (screenshots, data extracts, transaction IDs) sufficient to demonstrate the scenario executed as expected and to support defect diagnosis if a later step fails
- **Scenario scripts** (step-by-step execution instructions with expected outcomes at each point) should be detailed enough that a tester unfamiliar with the underlying configuration can execute the scenario consistently and reproducibly
- Given the length and complexity of many E2E scenarios, maintaining clear **defect-to-step traceability** (which specific step within a long scenario failed) is important for efficient triage and resolution

### Common Pitfalls

- **Testing only the happy path**: exception and variant scenarios (partial shipments, cancellations, returns) are frequently under-tested despite being common in real operations, leading to production issues when these paths are first exercised by actual users
- **Validating only final outcomes, not intermediate state**: skipping checkpoint validation at each step makes it difficult to isolate which specific step introduced a defect when the final outcome is incorrect
- **Underestimating cross-system environment coordination**: scenarios spanning multiple systems require all connected environments to be simultaneously available and correctly configured — a frequently underestimated logistical and scheduling challenge
- **Scenario scripts too vague to execute consistently**: insufficiently detailed test scripts lead to inconsistent execution between testers or test cycles, undermining the reliability and repeatability of results
- **Treating string testing as redundant with unit testing**: individually correct components can still combine incorrectly; skipping this test level based on the assumption that unit-level success implies end-to-end correctness is a common and costly oversight

**Related Topics**

- System Integration Testing (SIT) Design
- Test Strategy and Test Planning
- Batch vs Real Time Integration Timing Dependencies
- Exception and Variant Path Test Design
- Test Data Coordination Across Connected Environments
- Traceability from Business Process to Test Evidence
- Unit and Configuration Testing