## Internal Data Sources and Systems

### Definition and Purpose

Internal data sources and systems are the organization's own transactional, financial, and operational records that serve as the primary evidence base for populating a Total Cost of Ownership (TCO) model's cost elements. Where data requirements planning specifies *what* data is needed and *who* owns retrieving it, this stage addresses *where within the organization* that data actually resides and *how* to extract it reliably. Internal sources are generally the preferred starting point for cost estimation because they reflect the organization's own actual, lived cost experience rather than external benchmarks or vendor-provided figures, which carry their own biases and comparability limitations.

Effective use of internal data sources requires understanding not just which system holds a given data point, but the data's granularity, reliability, and known limitations — since internal systems, despite being "in-house," are frequently imperfect, incomplete, or structured in ways that do not map cleanly onto the cost element taxonomy used in the TCO model.

### Categories of Internal Systems

| System Category | Typical Data Provided | Common Examples of System Type |
| --- | --- | --- |
| Enterprise Resource Planning (ERP) | General ledger cost postings, purchase orders, invoices, asset depreciation schedules | SAP, Oracle, Microsoft Dynamics, NetSuite |
| Computerized Maintenance Management System (CMMS) | Scheduled and unscheduled maintenance labor, parts costs, downtime records | IBM Maximo, SAP PM, Fiix, UpKeep |
| Human Resources Information System (HRIS) / Payroll | Labor rates, headcount, overtime, benefits loading factors | Workday, SAP SuccessFactors, ADP |
| Procurement/Sourcing systems | Historical purchase prices, contract terms, supplier performance data | Coupa, SAP Ariba, Jaggaer |
| Facilities/Utility management systems | Energy consumption, utility billing, space allocation | Building management systems, utility billing portals |
| IT Asset Management (ITAM) / Configuration Management Database (CMDB) | Hardware/software inventory, license counts, asset lifecycle status | ServiceNow, Lansweeper |
| Time-tracking/Project accounting systems | Labor hours allocated to specific activities or cost centers | Clarity PPM, Jira with time tracking, internal timesheet systems |
| Contract management systems | Stored contract terms, renewal dates, escalation clauses | Ironclad, DocuSign CLM, internal contract repositories |

**Key Points**

- No single internal system typically contains all the data a TCO model requires; most models require synthesizing data across several systems that were not designed to talk to each other.
- Internal data reflects the organization's actual historical cost experience, which is generally a stronger evidentiary basis than external benchmarks, but only to the extent the data is accurate, complete, and correctly interpreted.
- The existence of a system does not guarantee usable data; data quality, historical consistency, and correct extraction methodology must all be separately verified.

### Data Extraction Considerations

#### Granularity Mismatch

Internal systems are typically built for operational or accounting purposes, not for TCO analysis specifically, so their native data granularity frequently does not align with the granularity specified in data requirements planning.

- **Common issue**: a general ledger may record "maintenance expense" as a single aggregated account without breaking it down by individual asset, while the TCO model requires per-asset maintenance cost
- **Resolution approach**: cross-reference multiple systems (e.g., combining CMMS work order records, which are asset-specific, with ERP cost postings, which are aggregate) to reconstruct the required granularity

#### Historical Consistency

- **Common issue**: a system's chart of accounts, cost center structure, or categorization scheme may have changed over the historical period being reviewed, making trend analysis across years unreliable without adjustment
- **Resolution approach**: confirm with the system owner whether any structural changes occurred during the extraction period, and normalize historical data to a consistent categorization before use

#### Data Completeness

- **Common issue**: a system may only capture certain cost types reliably (e.g., an ERP capturing direct material purchases well but capturing internal labor allocation poorly), leading to systematic underrepresentation of certain cost elements if that system is treated as authoritative for all costs
- **Resolution approach**: validate coverage against the full cost element list rather than assuming any single system is comprehensive

### Internal Data Extraction Workflow

```mermaid
flowchart TD
    A[Data Requirements Matrix] --> B[Identify Candidate Internal System per Data Point]
    B --> C{System Owner/Access Identified?}
    C -->|No| D[Engage IT/System Administrator for Access]
    C -->|Yes| E[Request Extract at Required Granularity]
    D --> E
    E --> F{Data Granularity Matches Requirement?}
    F -->|No| G[Cross-Reference Additional System to Reconstruct Granularity]
    F -->|Yes| H[Assess Historical Consistency]
    G --> H
    H --> I{Consistent Categorization Across Period?}
    I -->|No| J[Normalize/Reclassify Historical Data]
    I -->|Yes| K[Validate Completeness Against Cost Element List]
    J --> K
    K --> L[Populate Assumption Register with Source, Date, Confidence]
    L --> M[Feed into TCO Model]
```

**Example**

For a make-or-buy analysis evaluating in-house equipment maintenance versus a third-party maintenance contract, an analyst working through the internal data landscape might proceed as follows:

1. Pull scheduled maintenance labor hours and parts costs per asset from the CMMS for the trailing 3 years, per the data requirements matrix
2. Discover that the CMMS captures parts costs accurately but records labor hours only at the technician-shift level, not per individual asset — requiring cross-referencing against work order assignment records to allocate labor hours to specific assets
3. Pull fully loaded technician hourly labor rates from the HRIS/payroll system, confirming the loading factor (covering benefits and overhead) used is consistent with the organization's standard costing methodology
4. Discover that the CMMS's asset categorization scheme was restructured 18 months ago following a system upgrade, requiring the analyst to map the older category codes to the current scheme before building a consistent 3-year trend
5. Cross-check the reconstructed per-asset maintenance cost against the ERP's aggregate maintenance expense account to confirm the two sources reconcile within a reasonable tolerance, validating completeness before finalizing the data point

### Assessing Internal Data Reliability

Not all internal data carries equal reliability, and this assessment should feed directly into the confidence level recorded in the assumption register.

| Reliability Factor | High Reliability Indicator | Lower Reliability Indicator |
| --- | --- | --- |
| System maturity | Long-established system with stable processes | Recently implemented or frequently reconfigured system |
| Data entry discipline | Automated capture, minimal manual entry | Heavy reliance on manual data entry with inconsistent compliance |
| Reconciliation history | Data regularly reconciled against financial statements or audits | No routine reconciliation process |
| Categorization stability | Consistent chart of accounts/coding scheme over the review period | Frequent restructuring or ambiguous categorization |
| Known data quality issues | System owner confirms no known systemic issues | System owner flags known gaps or errors |

[Inference] The general reliability ranking implied above (contractual/system-of-record data being more reliable than manually maintained spreadsheets, for instance) reflects common practice in cost estimation, but the actual reliability of any specific internal system is organization-specific and should be confirmed directly with the system owner rather than assumed from the system's category alone.

### Coordinating with System Owners

Because TCO analysts are rarely the primary users of the internal systems they need data from, effective internal data collection depends on structured coordination with system owners:

| Coordination Practice | Purpose |
| --- | --- |
| Identify a named system owner or data steward for each source system | Establishes a clear point of contact and accountability |
| Request extracts in a specified format and granularity, rather than raw system access | Reduces misinterpretation risk from analysts unfamiliar with the system's internal structure |
| Ask the system owner directly about known data quality issues or recent structural changes | Surfaces limitations that may not be apparent from the extracted data alone |
| Document the extraction date and method | Supports the audit trail and reproducibility of the resulting model |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Treating a single system as authoritative for a cost element without checking coverage | Systematically under- or over-states the true cost due to incomplete capture |
| Ignoring historical categorization changes when building multi-year trends | Introduces spurious trend patterns that reflect reclassification rather than real cost change |
| Extracting data without documenting source, date, and method | Breaks the audit trail required for later model validation |
| Assuming internal data requires no confidence assessment because it is "actual" data | Internal data can still be incomplete, miscategorized, or affected by manual entry errors |
| Failing to cross-validate between systems when granularity requires reconstruction | Introduces allocation errors that are not visible without a reconciliation check |
| Requesting raw database access instead of working with a data steward | Increases risk of misinterpreting system-specific fields, codes, or exceptions |

### Relationship to Downstream Stages

Data extracted from internal systems should be documented in the assumption register with its specific source system, extraction date, and assessed confidence level, consistent with the documentation discipline established during assumption documentation. This traceability is what allows a later peer reviewer, during model validation, to assess whether internal data was appropriately sourced and interpreted, and what allows the audit trail to be reconstructed if the model is revisited during a future refresh cycle.

**Related Topics**

- Data Requirements Planning
- Documenting Assumptions
- External Benchmarks and Market Data Sources
- Cost Estimation Techniques
- Model Validation and Peer Review
- Direct vs. Indirect Cost Allocation Methods