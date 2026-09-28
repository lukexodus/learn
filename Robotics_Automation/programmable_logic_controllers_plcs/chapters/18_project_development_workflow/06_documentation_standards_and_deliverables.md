## Documentation Standards and Deliverables


### Overview

Documentation standards define the structure, content, and format requirements for records produced during a PLC project's lifecycle. These deliverables serve as the technical and legal record of how a control system is designed, built, tested, and maintained. In regulated or safety-relevant industries (pharmaceutical, food/beverage, oil and gas, automotive), documentation is not optional paperwork — it is often a contractual and regulatory requirement enforced by standards bodies such as IEC, ISA, and NFPA.

Poor documentation is one of the leading causes of extended downtime, since technicians without accurate records must reverse-engineer logic during a plant outage instead of consulting a reference.

### Core Documentation Deliverables

#### Functional Design Specification (FDS)

Also called a Functional Design Description (FDD) or Control Narrative, this document describes **what** the system must do in plain, unambiguous language before any code is written.

- **Key Points**
  - Written in natural language, not ladder logic or code
  - Describes process sequences, interlocks, alarm conditions, and operator interactions
  - Serves as the contractual agreement between the automation vendor and the end customer on scope
  - Forms the basis for writing test cases during Factory Acceptance Testing (FAT)

**Example** (excerpt from a Control Narrative for a tank fill station):

> "When the operator presses START and the tank Low-Low Level switch (LSLL-101) is OFF, the fill valve (XV-101) shall open. The valve shall close automatically when the High Level switch (LSH-101) activates, or if the operator presses STOP, or if an Emergency Stop condition is active."

#### Hardware Design Documentation

- **I/O List**: A master spreadsheet mapping every physical signal to a PLC address, module slot, terminal number, field device tag, signal type (AI, AO, DI, DO), and engineering units/range.
- **Electrical Schematics**: Wiring diagrams following a standard such as IEC 61082 or NFPA 79, showing power distribution, field wiring, and panel layout.
- **Panel Layout Drawings**: Physical arrangement of PLC racks, terminal blocks, circuit breakers, and relays within the enclosure.
- **Network Architecture Diagram**: Topology of Ethernet/IP, PROFINET, Modbus, or other industrial network segments, including switches, IP address ranges, and redundancy paths.

#### Software Design Documentation

- **Program Architecture Document**: Describes the organization of program organization units (POUs) — programs, function blocks, functions — and how they call one another, per the IEC 61131-3 software model.
- **Tag/Symbol Database**: Naming conventions and cross-reference of all PLC tags, often exported directly from the programming software.
- **Logic Documentation (in-code)**: Rung comments, function block descriptions, and header blocks embedded directly in the PLC project file.

**In-code documentation example (structured text with header block):**

```plaintext
(* ============================================================
   FUNCTION BLOCK: FB_TankFillControl
   PURPOSE: Manages fill valve based on level switches and operator commands
   AUTHOR: J. Smith          DATE: 2026-03-14
   INPUTS:
     xStart        : BOOL - Operator start pushbutton
     xLevelLowLow  : BOOL - LSLL-101, TRUE = level below low-low setpoint
     xLevelHigh    : BOOL - LSH-101, TRUE = level at/above high setpoint
   OUTPUTS:
     xFillValveOpen: BOOL - Command to open XV-101
   REVISION HISTORY:
     Rev 1.0 - 2026-03-14 - Initial release
     Rev 1.1 - 2026-04-02 - Added E-Stop interlock per FDS section 4.2
   ============================================================ *)
```

#### Test Documentation

- **Factory Acceptance Test (FAT) Protocol**: Step-by-step test cases executed at the integrator's facility, with expected results and sign-off fields, tracing back to the FDS.
- **Site Acceptance Test (SAT) Protocol**: Equivalent tests re-executed after installation at the customer site to confirm nothing was damaged or altered in transit/installation.
- **Validation/Qualification Documentation** (IQ/OQ/PQ): Required in pharmaceutical and medical device manufacturing under frameworks like GAMP 5, documenting Installation Qualification, Operational Qualification, and Performance Qualification.

#### Operations and Maintenance Documentation

- **Operator Manual**: HMI screen descriptions, alarm response procedures, and normal startup/shutdown sequences, written for plant operators rather than engineers.
- **Maintenance Manual**: Troubleshooting guides, spare parts lists, and preventive maintenance schedules.
- **As-Built Drawings**: Final drawings reflecting the system exactly as installed, including all field change orders — distinct from the original design drawings, which may no longer match reality after commissioning changes.

### Documentation Lifecycle

```mermaid
flowchart LR
    A[Functional Design<br/>Specification] --> B[Hardware &<br/>Software Design Docs]
    B --> C[Development &<br/>In-Code Documentation]
    C --> D[FAT Protocol<br/>& Results]
    D --> E[SAT Protocol<br/>& Results]
    E --> F[As-Built<br/>Documentation]
    F --> G[O&M Manuals]
    G -.Change Request.-> B
```

### Version Control and Revision Management

- **Key Points**
  - Every document requires a revision block: revision number, date, author, description of change, and approval signature
  - PLC program files should be stored in a version control system (Git, or vendor-specific tools like Rockwell's Logix Services, or a PLM system) with meaningful commit messages tied to change requests
  - A **Document Control Matrix** or index ties every deliverable to a unique document number, current revision, and approval status
  - Redline markups (manual field corrections) must be formally incorporated into as-built drawings, not left as loose paper in a panel door pocket

[Inference] Many facilities still rely on manual redline processes rather than digital version control for electrical drawings, though this is shifting as CAD/EDA tools gain better revision-tracking integration; adoption varies significantly by industry and company size.

### Naming Conventions and Tag Structure

Consistent tag naming is a documentation standard in itself. A common structure follows the ISA-5.1 instrumentation identification convention:

$$\text{Tag} = \underbrace{\text{Area}}_{\text{e.g., 100}} - \underbrace{\text{Loop}}_{\text{e.g., 101}} - \underbrace{\text{Function}}_{\text{e.g., LSH}}$$

For example, `LSH-101` decodes as: Level Switch High, loop number 101. This convention allows any engineer familiar with ISA-5.1, regardless of which plant they work at, to interpret a tag's function without a lookup table.

### Compliance and Standards References

| Standard | Scope |
| --- | --- |
| IEC 61131-3 | Programming languages and software organization for PLCs |
| IEC 61082 | Preparation of electrical/electronic documentation |
| ISA-5.1 | Instrumentation symbols and identification |
| ISA-88 / IEC 61512 | Batch control models and terminology (used in FDS structuring) |
| ISA-101 | HMI design (used in operator manual and screen documentation) |
| GAMP 5 | Computerized system validation guidance (pharma/life sciences) |
| NFPA 79 | Electrical standard for industrial machinery |

Compliance requirements vary by industry, jurisdiction, and customer specification, so the applicable subset of these standards should be confirmed against the specific project's contractual and regulatory requirements. [Unverified] whether a specific customer mandates one standard over another without reviewing the project's own specification documents.

### Common Pitfalls

- **Documentation drift**: As-built reality diverging from the "as-built" drawings because field changes were never formally documented
- **Orphaned documentation**: Referencing a document by informal name ("the wiring binder") rather than a controlled document number, making it impossible to confirm the current revision is in use
- **Missing traceability**: Test cases in a FAT protocol that don't map back to a specific FDS requirement, making it unclear what was actually validated
- **Inconsistent tag naming**: Multiple engineers using ad hoc naming schemes across different phases of the same project

### Next Steps

- ISA-88 Batch Control Standards and Terminology
- IEC 61131-3 Programming Languages and Software Model
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT) Procedures
- Change Management and Configuration Control for Industrial Control Systems
- GAMP 5 Computerized System Validation
- HMI Design Standards (ISA-101)
- Version Control Systems for PLC Program Files