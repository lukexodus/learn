## Audit Trails and Change Logs


### Overview

Audit trails and change logs are the systematic, immutable records of system activity — who did what, when, and to what data — that provide the evidentiary foundation for every control and compliance discipline discussed throughout this chapter. Where IT General Controls and Application Controls describes the control mechanisms themselves, audit trails and change logs are the recorded evidence that those controls operated, making this topic the technical infrastructure underlying SOX testing, SoD monitoring, and GRC tool reporting alike.

### Purpose and Foundational Role

**Key Points**

- Provides the factual record enabling reconstruction of any transaction's or data element's history — who created it, who modified it, what values changed, and when — essential for both compliance evidence and operational troubleshooting (directly supporting the root cause analysis techniques discussed in Issue Triage and Stabilization)
- Serves as the primary evidence source for SOX operating effectiveness testing (see Sarbanes Oxley and Internal Controls), since auditors require documented proof that controls actually operated as designed over the testing period, not merely that they were configured to do so
- Underpins forensic investigation capability in cases of suspected fraud, error, or SoD violation, providing the detailed transaction history needed to determine what actually occurred rather than relying on incomplete recollection or informal explanation
- Distinct from, but closely related to, the GRC tooling discussed earlier — GRC tools often consume audit trail and change log data as their primary evidence source for access and SoD monitoring, meaning audit trail quality and completeness directly determines GRC reporting reliability

### Categories of Audit Trail Data

#### Transactional Audit Trails

**Key Points**

- Records of business transaction creation, modification, approval, and deletion — purchase orders, work orders, inventory movements, sales orders — capturing the who/what/when for each transaction lifecycle event
- Typically includes before-and-after values for modified fields, not merely a notation that "a change occurred," since compliance and investigative use both require knowing the specific nature of the change
- MRP-relevant transactional trails include planned order firming/unfirming, exception message disposition (which user acted on an exception and what action was taken), and manual overrides to system-recommended planning parameters — directly supporting the traceability needed for the planning-specific SoD and application control validation discussed earlier in this chapter

#### Master Data Change Logs

- Records of modifications to master data records — item master, BOM, routing, vendor master, customer master — capturing field-level before/after values and the user/timestamp of each change
- Particularly critical for MRP given the planning-critical nature of item master fields (lead time, lot sizing parameters, safety stock levels); an undocumented or unauthorized master data change can silently alter planning behavior across every transaction referencing that record going forward
- Supports the master-data-vs-transaction-processing SoD conflict category discussed earlier by providing the evidence needed to detect whether a user who modified master data also processed related transactions

#### System Configuration Change Logs

**Key Points**

- Records of changes to system-level configuration — workflow approval thresholds, authorization object settings, calculation parameters, interface configuration — distinct from master data in that these govern system behavior broadly rather than representing individual business records
- Directly supports the ITGC change management testing discussed under IT General Controls and Application Controls, providing the evidence trail confirming that configuration changes followed the documented change management approval process
- Should capture not only that a change occurred but link back to the originating change request/approval record where the organization's change management tooling supports that integration, closing the loop between authorization and execution evidence

#### Access and Authentication Logs

**Key Points**

- Records of user login/logout activity, failed authentication attempts, and access provisioning/deprovisioning events, supporting both security monitoring and the access management ITGC domain
- Emergency/firefighter access usage logs (see Governance, Risk, and Compliance Tools) represent a particularly compliance-sensitive subset, since these records provide the specific evidence needed to validate that elevated access was used appropriately and only for its intended emergency purpose
- Session-level activity logs (what a user did during a given login session) provide more granular evidence than login/logout timestamps alone, valuable for investigating specific incidents or SoD concerns tied to elevated access usage

### Audit Trail Architecture Requirements

#### Immutability and Integrity

**Key Points**

- Audit trail records must be protected against modification or deletion, including by administrative users, since a modifiable audit trail undermines its evidentiary value entirely — an auditor or investigator cannot trust a record that could have been altered after the fact
- Technical mechanisms supporting immutability vary by platform but commonly include write-once logging architecture, cryptographic integrity verification, or separation of audit log storage from the primary transactional database with restricted access even for system administrators
- Access to audit trail data itself should be governed by its own SoD consideration — ideally, the individuals with authority to modify production data should not simultaneously hold unrestricted authority to alter the audit trail recording those modifications

#### Completeness and Coverage

- Audit trail configuration must cover all financially and operationally significant transactions and master data elements, not merely a subset selected for convenience — gaps in coverage represent both compliance risk (untested/unauditable processes) and operational risk (untraceable errors or unauthorized changes)
- Coverage scope should be explicitly reviewed against the SOX ICFR scope discussed earlier, ensuring every process and data element determined to be financially material is included in audit trail coverage, since a scoping gap here directly undermines SOX testing capability
- New functionality introduced through release management (see Release and Upgrade Management) or custom development requires explicit audit trail configuration as part of its design, rather than assuming trail coverage automatically extends to new capability without deliberate configuration

#### Retention

**Key Points**

- Retention periods must satisfy the longest applicable requirement across regulatory (SOX typically requires multi-year retention), tax, and organizational policy considerations, with the most stringent applicable requirement governing overall retention design
- Retention strategy must balance compliance requirements against the data archiving and performance considerations discussed under System Optimization and Performance Tuning — audit trail data, like transactional data generally, grows continuously and requires an archiving approach that preserves compliance-required accessibility while managing active system performance impact
- Archived audit trail data must remain retrievable and interpretable throughout its retention period, which has particular relevance following major upgrades or migrations (see Migration Approaches) where historical audit trail data structure may differ from the new platform's format, requiring deliberate migration or continued access to the legacy system for historical trail retrieval

### Audit Trail Review and Monitoring Process

```mermaid
flowchart TD
    A[Transaction/Change Occurs] --> B[Audit Trail Record Captured]
    B --> C[Immutable Storage]
    C --> D{Review Trigger}
    D -->|Scheduled Periodic Review| E[Routine Audit Trail Sampling]
    D -->|SOX Testing Cycle| F[Operating Effectiveness Evidence Collection]
    D -->|Incident Investigation| G[Targeted Forensic Trail Review]
    D -->|GRC Tool Automated Scan| H[Continuous Anomaly Monitoring]
    E --> I[Findings Documented]
    F --> I
    G --> I
    H --> I
    I --> J{Issue Identified?}
    J -->|Yes| K[Route to Appropriate Governance Process]
    J -->|No| L[Close Review Cycle]
    K --> M[Incident/Problem/Change Management, or SoD Remediation]
```

### Integration with Compliance and Governance Functions

**Key Points**

- SOX testing (see Sarbanes Oxley and Internal Controls) relies on audit trail data as primary operating effectiveness evidence — testers sample transactions and trace them through the audit trail to confirm required approvals, segregation, and authorization actually occurred as documented control descriptions claim
- GRC tools (see Governance, Risk, and Compliance Tools) typically ingest audit trail and change log data as their analytical foundation for access monitoring, SoD conflict detection, and emergency access review, making audit trail data quality a direct determinant of GRC tool output reliability
- Problem management root cause analysis (see Incident, Problem, and Change Management Using ITIL) frequently depends on audit trail reconstruction to establish the timeline and sequence of events leading to an incident, particularly for subtle, delayed-symptom issues like those described in the MRP planning parameter examples throughout this curriculum
- Technical debt and custom code retirement decisions (see Technical Debt and Custom Code Retirement) benefit from audit trail/usage data as objective evidence of whether a customization remains genuinely active, extending audit trail utility beyond compliance into operational decision support

### Common Audit Trail Pitfalls

**Key Points**

- **Coverage Gaps in Custom Code or Configuration**: Custom-developed functionality or non-standard configuration lacking the same audit trail instrumentation as native platform functionality, creating blind spots discovered only when an investigation or audit specifically requires trail data that was never captured
- **Retention Misalignment with Compliance Requirements**: Default or convenience-driven retention periods shorter than what regulatory or audit requirements actually mandate, discovered only when historical evidence is needed and no longer available
- **Audit Trail Data Treated as Low Priority for Performance Optimization**: Aggressive archiving or purging of audit trail data purely for performance reasons (see System Optimization and Performance Tuning) without adequate compliance retention review, creating unintended compliance gaps
- **Administrative Access to Modify Audit Logs**: Insufficiently restricted administrative access allowing audit trail modification or deletion, undermining the evidentiary integrity the entire audit trail architecture depends upon

**Example**

During a problem management investigation into a recurring MRP planned order anomaly (see the fishbone analysis example under Incident, Problem, and Change Management Using ITIL), the audit trail reconstruction reveals the precise timestamp and user responsible for the lot-sizing configuration change, cross-referenced against the change management system to confirm the change had, in fact, been through proper approval — narrowing the investigation to a design/testing gap in the approved change itself rather than an unauthorized or improperly governed modification. This distinction, only possible because the configuration change log captured both the technical change and its link to the approving change record, materially changed the appropriate remediation focus from an access/governance fix to a testing process improvement.

**Conclusion**

Audit trails and change logs constitute the evidentiary backbone supporting every control, compliance, and investigative discipline discussed throughout this chapter — SOX testing, GRC monitoring, SoD conflict detection, and problem management root cause analysis all depend fundamentally on complete, immutable, appropriately retained audit trail data. Their effectiveness requires deliberate architectural attention to immutability, coverage completeness (particularly for custom code and configuration), and retention alignment with the most stringent applicable compliance requirement — treating audit trail design as a first-class system requirement rather than an incidental technical byproduct.

**Related Topics**

- Sarbanes Oxley and Internal Controls
- Governance, Risk, and Compliance Tools
- IT General Controls and Application Controls
- Incident, Problem, and Change Management Using ITIL
- Technical Debt and Custom Code Retirement