## Unit and Configuration Testing


### Overview

Unit and configuration testing represent the foundational, earliest layer of the test pyramid in an MRP/ERP implementation. Unlike traditional software unit testing (validating isolated code functions), ERP unit testing predominantly validates **configuration-driven business rules** — pricing calculations, MRP planning parameters, approval workflows, tax logic — alongside any custom code extensions, before these components are exercised in broader integrated scenarios.

### Unit Testing vs Configuration Testing

**Key Points**

- **Unit testing** in the traditional sense validates discrete units of custom code (extensions, scripts, custom reports, integration transformation logic) in isolation from the broader system
- **Configuration testing** validates that system configuration — parameters, business rules set up through the application's configuration tools rather than custom code — produces correct behavior; this is often the larger share of testing effort in ERP implementations, since most ERP behavior is driven by configuration rather than custom code
- Both share the same core principle: validate the smallest meaningful unit of functionality in isolation, before combining components into integrated end-to-end scenarios where failures become harder to isolate and diagnose

### Configuration Testing in MRP/ERP Context

#### What Gets Configuration Tested

```mermaid
flowchart TB
    A[Configuration Testing Scope] --> B[MRP Planning Parameters<br/>Lot Sizing, Safety Stock, Lead Times]
    A --> C[Pricing & Costing Rules<br/>Standard Cost, Pricing Conditions]
    A --> D[Approval Workflows<br/>PO Approval Limits, Routing Rules]
    A --> E[Tax Configuration<br/>Jurisdiction Rules, Rate Tables]
    A --> F[Document Numbering<br/>& Sequencing Rules]
    A --> G[User Roles &<br/>Authorization Profiles]
```

**Key Points**

- **MRP planning parameters**: lot-sizing rules (lot-for-lot, fixed order quantity, period order quantity), safety stock calculations, lead time offsets, and reorder point logic must be individually validated against known expected outcomes before relying on them in integrated planning runs
- **Pricing and costing configuration**: standard cost roll-ups, pricing condition tables, discount hierarchies, and currency conversion logic are common sources of configuration defects due to their combinatorial complexity (many condition types interacting)
- **Workflow/approval configuration**: approval limits, routing rules, and escalation logic must be tested against boundary conditions (exact threshold amounts, multi-level approval chains) where configuration errors are most likely to surface
- **Tax configuration**: jurisdiction-specific tax rules, exemption handling, and rate tables carry significant compliance risk if misconfigured, warranting particularly rigorous validation

#### Configuration Test Case Design

**Key Points**

- Test cases should be derived directly from the **configuration specification/design document**, verifying that implemented configuration matches the documented intended behavior — not simply verifying the system "does something reasonable"
- **Boundary value testing** is particularly important for configuration involving thresholds (e.g., an approval limit set at exactly $10,000 — does a $10,000.00 request trigger the next approval level or not?)
- **Combinatorial testing**: where multiple configuration parameters interact (e.g., a pricing condition combining customer group, product category, and order quantity break), test cases should cover realistic combinations rather than only testing each parameter in isolation, since interaction effects are a common source of defects

### Typical Configuration Test Flow

```mermaid
flowchart LR
    A[Define Expected Outcome<br/>from Configuration Spec] --> B[Execute Transaction<br/>with Known Test Inputs]
    B --> C[Capture Actual<br/>System Output]
    C --> D{Actual Matches<br/>Expected?}
    D -->|Yes| E[Test Passed]
    D -->|No| F[Log Defect:<br/>Configuration Error or<br/>Spec Misunderstanding]
```

### MRP-Specific Configuration Testing Example

**Example**

Testing a lot-sizing rule configuration:

- **Test setup**: Item configured with Fixed Order Quantity (FOQ) lot sizing at 500 units, lead time of 5 days, safety stock of 100 units
- **Test input**: Net requirement of 320 units due in 10 days, current on-hand of 50 units
- **Expected outcome**: MRP should generate a single planned order for 500 units (the fixed lot size, even though net requirement is only 320+100-50=370), with a suggested start date 5 days before the due date
- **Validation**: Execute the MRP run in the test environment, inspect the generated planned order, and confirm quantity, timing, and lot-sizing logic match the expected outcome exactly

This isolated validation, performed before broader integration testing, ensures the fundamental planning logic is correct before it is exercised across dozens of interacting items and BOM levels in a full MRP regeneration.

### Unit Testing Custom Code Extensions

**Key Points**

- Custom code (user exits, custom reports, integration transformation scripts, workflow extensions) should follow standard software unit testing practices: isolated test cases with mocked dependencies, covering both expected inputs and edge cases (nulls, boundary values, malformed data)
- **Test coverage** for custom code should prioritize business-critical logic (e.g., a custom pricing calculation, a custom validation rule blocking invalid transactions) over lower-risk cosmetic customizations
- Where the ERP platform supports it, automated unit test frameworks integrated into the development/deployment pipeline (CI) allow custom code changes to be automatically validated before promotion to test/production environments, catching regressions early

### Data Used in Unit and Configuration Testing

**Key Points**

- Configuration testing typically uses **small, controlled, purpose-built test data** rather than large production-like datasets — the goal is precise, predictable validation of a specific rule, not volume or realism
- Test data should be designed to specifically exercise boundary conditions and known edge cases relevant to the configuration being tested (e.g., an order exactly at a discount threshold, a date exactly at a fiscal period boundary)
- Unlike integration or performance testing (which benefit from production-realistic data volume and variety), configuration testing benefits from **minimal, deliberately-constructed** data that isolates the specific rule under test

### Documentation and Traceability

```mermaid
flowchart LR
    A[Business Requirement] --> B[Configuration Specification]
    B --> C[Configuration Implemented]
    C --> D[Unit/Configuration Test Case]
    D --> E[Test Execution & Result]
    E -.->|Traceability Link| A
```

**Key Points**

- **Requirements traceability**: each configuration test case should trace back to a specific business requirement or configuration specification, ensuring coverage completeness can be objectively assessed rather than relying on subjective judgment of "enough" testing
- This traceability also supports **impact analysis** for future changes: when a configuration parameter changes, traceability links identify which test cases must be re-executed to confirm no regression

### Relationship to Broader Test Levels

**Key Points**

- Unit and configuration testing form the **foundation** of the test pyramid: defects caught here are substantially cheaper and faster to diagnose than the same defects surfacing during integration testing or UAT, where the increased complexity of interacting components obscures root cause
- Passing configuration testing is typically an **entry criterion** for progression to integration testing (see Test Strategy and Test Planning), preventing foundational configuration errors from propagating into and confusing broader integrated test cycles
- Configuration testing does not replace integration or end-to-end testing — a correctly configured individual rule can still produce incorrect results when combined with other configuration in a real business process, which is precisely what subsequent test levels are designed to catch

### Common Pitfalls

- **Skipping configuration testing in favor of jumping straight to integration testing**: this often surfaces basic configuration defects late, during integration or UAT cycles, where they are more expensive to diagnose amid the complexity of interacting systems and processes
- **Testing only "typical" values, not boundary conditions**: threshold-based configuration (approval limits, discount breakpoints, safety stock triggers) is disproportionately prone to off-by-one and boundary errors that typical-value testing does not catch
- **Insufficient combinatorial coverage**: testing each configuration parameter individually while neglecting realistic combinations misses interaction-effect defects, which are common in pricing and tax configuration specifically
- **No traceability to requirements**: without clear linkage between test cases and requirements/specifications, it becomes difficult to objectively assess whether configuration testing coverage is actually complete
- **Using production-scale data for what should be small, targeted tests**: obscures the specific rule being validated and slows test execution and defect isolation unnecessarily at this test level

**Related Topics**

- Test Strategy and Test Planning
- Boundary Value Analysis and Equivalence Partitioning
- MRP Lot-Sizing Rules and Planning Parameters
- Combinatorial/Pairwise Test Design Techniques
- Requirements Traceability Matrix (RTM) Design
- Continuous Integration for ERP Custom Code
- Integration Testing (System Integration Testing)