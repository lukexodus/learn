## Time and Attendance

### Overview

Time and Attendance (T&A) is the HCM subsystem responsible for capturing, validating, and processing employee work hours, absences, and schedule adherence. In an integrated ERP landscape, T&A serves as the upstream data source for Payroll, Labor Cost Accounting, and Production/Capacity Planning modules, making its data integrity a prerequisite for downstream financial and operational accuracy.

### Core Functional Components

**Time Capture Methods**

- Physical terminals: badge/RFID readers, biometric (fingerprint, facial recognition) clocks
- Software-based: web clock-in via ESS (Employee Self-Service) portals, mobile GPS-stamped punches
- Manual entry: supervisor-entered timesheets for exception-based workforces (salaried/exempt)
- System-integrated: automatic capture from MES (Manufacturing Execution Systems) for shop-floor labor tracking, tying direct labor hours to work orders

**Absence and Leave Management**

- Accrual engines calculating PTO/vacation/sick balances based on tenure, employment type, or jurisdiction-specific rules
- Leave request workflows with approval routing
- Integration with statutory leave requirements (FMLA in the US, working time directives in the EU)

**Rule Engines**

- Overtime calculation (daily OT, weekly OT, double-time thresholds)
- Shift differentials (night, weekend, holiday premiums)
- Rounding rules (e.g., punches rounded to nearest 6/15 minutes per grace-period policy)
- Break/meal compliance validation (detecting missed or short breaks against labor law thresholds)

### Data Flow Architecture

```mermaid
flowchart LR
    A[Time Capture Devices] --> B[T&A Raw Transaction Log]
    B --> C{Exception Engine}
    C -->|Clean| D[Approved Time Pool]
    C -->|Flagged| E[Supervisor Exception Queue]
    E -->|Resolved| D
    D --> F[Rule Engine: OT / Shift Diff / Rounding]
    F --> G[Payroll Interface Staging Table]
    G --> H[Payroll Run]
    D --> I[Labor Cost Accounting / GL]
    D --> J[Production Order Labor Confirmation]
```

### Key Points

- **Exception-based processing**: Most mature T&A systems only surface anomalies (missed punches, late arrivals, unapproved overtime) to supervisors rather than requiring line-by-line review of every transaction, which is essential for scaling to large workforces
- **Pay period locking**: Once a pay period is closed and transmitted to Payroll, time records are typically locked to prevent retroactive edits without a formal adjustment/correction workflow
- **Union and jurisdictional complexity**: Collective bargaining agreements and multi-country operations often require configurable rule sets per labor group or legal entity, since overtime thresholds (e.g., California daily OT vs. federal weekly OT in the US) vary significantly [Inference: exact thresholds are jurisdiction- and CBA-specific and require validation against current local labor law]

### Integration with Payroll

The T&A-to-Payroll interface is typically a scheduled batch process (though real-time APIs are increasingly common in cloud HCM suites) that transmits approved, rule-processed hours as pay-category-coded records (regular, OT, sick, vacation) into the payroll input staging area. A **critical control point** is the reconciliation step: total submitted hours per employee must tie out against the approved time pool before payroll calculation begins, and most systems enforce a hard stop if unresolved exceptions exist for an employee in the period being processed.

### Integration with MRP/Production Planning

In manufacturing contexts, T&A intersects with MRP through **labor confirmation** against production orders or operations:

- Direct labor hours clocked against a specific work order feed back into actual cost calculations (variance analysis vs. standard cost)
- Labor capacity utilization data informs finite/infinite capacity scheduling in MRP II systems
- Machine-paired labor tracking (operator clocked to a work center) supports OEE (Overall Equipment Effectiveness) calculations

### Example

A manufacturing employee clocks in at a shop-floor terminal and is prompted to select the active work order (WO-48291). The system captures:

$$T_{actual} = T_{clockout} - T_{clockin} - T_{unpaid\_break}$$

This $T_{actual}$ value is confirmed against the work order's labor operation, feeding both the payroll staging table (as regular/OT hours) and the production order's actual labor cost, which is compared against standard cost for variance reporting.

### Common Configuration Considerations

- **Rounding tables**: Defining grace periods (e.g., punches within 7 minutes of scheduled start round to scheduled start)
- **Holiday calendars**: Per-legal-entity holiday schedules affecting premium pay eligibility
- **Multi-assignment employees**: Handling workers with concurrent assignments across cost centers, requiring hour allocation/splitting logic
- **Retroactive corrections**: Workflow for adjusting already-transmitted time records, typically generating an off-cycle payroll adjustment rather than reopening a closed period

### Related Topics

- Payroll Processing and Gross-to-Net Calculation
- Labor Cost Accounting and Variance Analysis
- Absence Management and Accrual Rule Configuration
- Workforce Scheduling and Shift Planning
- Compliance Reporting (FLSA, Working Time Directive)
- MES Integration and Shop-Floor Data Collection