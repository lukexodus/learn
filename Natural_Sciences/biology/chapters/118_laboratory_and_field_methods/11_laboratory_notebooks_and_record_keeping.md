## Laboratory Notebooks and Record Keeping


### Definition and Scope

Laboratory notebooks and record keeping encompass the practices and standards for documenting experimental procedures, observations, raw data, and reasoning in a manner that supports reproducibility, scientific integrity, intellectual property protection, and regulatory compliance. Proper record keeping is a foundational research skill spanning academic, industrial, and clinical biological research settings.

**Key Points**

- A laboratory notebook serves multiple simultaneous functions: a contemporaneous scientific record, evidence for intellectual property claims (e.g., patent priority), a compliance document for regulated research, and a practical reference for the researcher's own future use
- Good record-keeping practice directly supports reproducibility — the ability of the same or another researcher to repeat an experiment and obtain consistent results based on the documented procedure
- Record-keeping standards vary by context (academic lab notebook, Good Laboratory Practice (GLP) regulated environment, electronic lab notebook systems) but share common core principles

### Core Principles of Proper Documentation

**Contemporaneous Recording**

Entries should be made at the time an experiment is performed or observation is made, not reconstructed from memory afterward. [Inference] Contemporaneous recording is generally emphasized because delayed or reconstructed entries are more susceptible to memory error, selective recall, and — in contexts where notebooks serve as legal evidence — reduced credibility as a reliable record of what actually occurred.

**Completeness**

A complete entry should include enough detail that another competent researcher could repeat the procedure without needing to consult the original experimenter, including: date, objective/hypothesis, detailed methods (reagents, quantities, equipment settings, incubation times/temperatures), raw observations/data, and any deviations from a standard or planned protocol.

**Permanence and Traceability**

- Entries in paper notebooks should be made in permanent ink (not pencil), with corrections made by a single strikethrough line (preserving legibility of the original entry) rather than erasure or obliteration
- Blank spaces should be avoided or crossed out to prevent later unauthorized insertion of content, particularly important where notebooks serve as legal/patent evidence
- Pages are typically numbered sequentially, and in regulated or IP-sensitive contexts, entries are often signed and dated by the experimenter and countersigned/witnessed by a second person who can attest to reading and understanding the entry

**Key Points**

- These practices (ink, no erasure, witnessing) originated substantially from intellectual property and patent-priority documentation needs, where establishing the date of conception and reduction to practice of an invention can be legally significant
- [Inference] Even in academic settings without immediate patent implications, following these conventions is generally recommended as good practice, since research direction and potential intellectual property value are not always apparent at the time an experiment is first recorded

### Illustration: Anatomy of a Complete Notebook Entry

```mermaid
flowchart TD
    A[Date and page number] --> B[Objective/hypothesis for the day's work]
    B --> C[Detailed materials and methods]
    C --> D[Raw data and direct observations]
    D --> E[Calculations and immediate interpretation]
    E --> F[Deviations from planned protocol, noted explicitly]
    F --> G[Conclusion or next steps]
    G --> H[Signature/initials and date]
    H --> I[Witness signature, where required]
```

### Electronic Laboratory Notebooks (ELNs)

**Overview**

Electronic Laboratory Notebooks are software systems that replace or supplement paper notebooks, providing structured digital documentation with features such as timestamped entries, audit trails, searchable databases, direct integration with laboratory instruments, and controlled access permissions.

**Advantages Over Paper Notebooks**

| Feature | Paper Notebook | Electronic Lab Notebook |
| --- | --- | --- |
| Searchability | Manual, index-dependent | Full-text search across all entries |
| Backup/redundancy | Single physical copy (unless duplicated) | Automated backup, often cloud-based |
| Audit trail | Manual witnessing/signing | Automatic timestamped edit history |
| Data integration | Manual transcription from instruments | Direct import from connected instruments/software |
| Collaboration | Physical access required | Remote, simultaneous multi-user access with permissions |

[Inference] ELN adoption has become increasingly common in industrial and larger academic research settings due to these efficiency and compliance-tracking advantages, though paper notebooks remain in use in many smaller academic labs and in some field research contexts where digital infrastructure is impractical.

**ELN Compliance Considerations**

For ELNs used in regulated environments, systems generally must provide tamper-evident audit trails (recording who made each entry/edit and when, without permitting silent alteration of prior entries), analogous to the strikethrough-correction principle in paper notebooks, along with validated data integrity and appropriate access control.

### Illustration: Paper vs. Electronic Notebook Workflow Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="28" text-anchor="middle" font-size="18" font-weight="bold">Paper vs. Electronic Record Keeping (svg_diagram)</text>
<rect x="60" y="60" width="260" height="200" rx="8" fill="#eef6ff" stroke="#4a90d9" stroke-width="2" />
<text x="190" y="85" text-anchor="middle" font-size="13" font-weight="bold">Paper Notebook</text>
<text x="190" y="115" text-anchor="middle" font-size="11">Ink entry, dated</text>
<text x="190" y="140" text-anchor="middle" font-size="11">Strikethrough corrections</text>
<text x="190" y="165" text-anchor="middle" font-size="11">Manual signature/witness</text>
<text x="190" y="190" text-anchor="middle" font-size="11">Physical storage</text>
<text x="190" y="215" text-anchor="middle" font-size="11">Manual indexing for retrieval</text>
<rect x="380" y="60" width="260" height="200" rx="8" fill="#dcefdc" stroke="#4caf7d" stroke-width="2" />
<text x="510" y="85" text-anchor="middle" font-size="13" font-weight="bold">Electronic Notebook</text>
<text x="510" y="115" text-anchor="middle" font-size="11">Timestamped digital entry</text>
<text x="510" y="140" text-anchor="middle" font-size="11">Automatic audit trail</text>
<text x="510" y="165" text-anchor="middle" font-size="11">Role-based access control</text>
<text x="510" y="190" text-anchor="middle" font-size="11">Cloud/networked backup</text>
<text x="510" y="215" text-anchor="middle" font-size="11">Full-text search</text>
</svg>

### Good Laboratory Practice (GLP) and Regulated Documentation

In regulated research contexts (e.g., preclinical safety studies submitted to regulatory agencies), documentation must comply with Good Laboratory Practice standards, which impose stricter requirements than typical academic notebook practice:

- **Standard Operating Procedures (SOPs)**: written, approved procedures that must be followed precisely, with any deviation explicitly documented and justified
- **Raw data definition and retention**: GLP frameworks specify what constitutes "raw data" (the first recorded observation) and require its retention, generally prohibiting recording data first on scratch paper and later transcribing only a summary into the official record
- **Quality Assurance (QA) unit oversight**: an independent QA function audits study conduct and documentation for compliance, separate from the study personnel themselves

### Worked Example

**Example**

A researcher runs a Western blot experiment and needs to document it properly:

- **Date and objective**: entry dated at time of experiment; objective stated (e.g., "Confirm knockdown efficiency of siRNA target X in cell line Y")
- **Materials and methods**: specific antibody catalog numbers and dilutions, gel percentage, transfer conditions, blocking buffer composition, exact incubation times/temperatures — sufficient detail for exact replication
- **Raw data**: the original blot image (or a clear reference to where the digital image file is stored/named, with the physical or electronic notebook cross-referencing that file location) rather than only a verbal description of the result
- **Deviations noted**: if, for example, transfer time was extended beyond the standard protocol due to a specific issue, this deviation and its rationale should be explicitly recorded, since it could explain unexpected band intensity differences from prior comparable experiments
- **Interpretation section, clearly distinguished from raw data**: the researcher's preliminary interpretation of the result should be recorded separately from and clearly distinguishable as interpretation, not merged indistinguishably with the objective raw observation

### Record Retention and Data Management

- Institutional and funding agency policies typically specify minimum data retention periods (commonly several years post-publication or post-award closure) during which original records must remain accessible for verification or misconduct investigation purposes
- [Inference] Retained raw data and notebook records generally serve as the primary evidentiary basis if a research integrity question or misconduct allegation later arises regarding a specific finding, which is a key underlying rationale for rigorous contemporaneous documentation beyond its immediate practical research value
- Data management plans, increasingly required by funding agencies, typically specify where raw data, notebooks, and derived datasets will be stored, backed up, and made accessible (including practices such as electronic notebook version control and periodic backup verification)

### Related Topics

- Research misconduct investigation processes and the evidentiary role of raw records
- Good Laboratory Practice (GLP) regulatory frameworks
- Data management plans and funding agency data-sharing requirements
- Reproducibility standards in experimental methods reporting
- Intellectual property and patent priority documentation requirements
- Standard Operating Procedure (SOP) development and version control
- Electronic Laboratory Notebook system selection and validation