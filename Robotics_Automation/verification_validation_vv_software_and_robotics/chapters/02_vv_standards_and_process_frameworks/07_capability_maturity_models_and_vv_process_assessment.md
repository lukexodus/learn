## Capability Maturity Models and V&V Process Assessment


### Definition and Purpose

Capability maturity models assess the maturity of an organization's *processes* — including V&V processes — rather than assessing a specific product's verification status. The distinction is fundamental: a V&V activity (e.g., a test campaign) evaluates whether a given system meets its requirements; a maturity model evaluates whether the *organization performing* that V&V activity does so in a repeatable, managed, and continuously improving way. High process maturity is a leading indicator correlated with consistent V&V quality across projects, but it does not itself certify any individual product.

### CMMI: Structure and Levels

**Capability Maturity Model Integration (CMMI)**, maintained by the CMMI Institute (now part of ISACA), is the dominant maturity model referenced in software and systems engineering V&V contexts, including defense and NASA supplier assessments.

CMMI defines five maturity levels under its **staged representation**:

```mermaid
flowchart TD
    L1["Level 1: Initial — ad hoc, unpredictable"]
    L2["Level 2: Managed — project-level process discipline"]
    L3["Level 3: Defined — organization-standard processes"]
    L4["Level 4: Quantitatively Managed — statistically controlled"]
    L5["Level 5: Optimizing — continuous process improvement"]
    L1 --> L2 --> L3 --> L4 --> L5
```

**Level 1 (Initial)**: Processes are unpredictable, poorly controlled, and reactive. V&V, if performed, is ad hoc and person-dependent rather than institutionalized — success depends on individual competence rather than organizational process.

**Level 2 (Managed)**: Basic project management discipline exists. V&V activities are planned and tracked at the project level (e.g., a documented test plan exists and is followed), but practices are not standardized across projects — one project's V&V rigor may differ substantially from another's within the same organization.

**Level 3 (Defined)**: The organization has a standard, tailorable process set, and V&V practices are defined at the organizational level and tailored per project according to documented tailoring guidelines. This is the level at which V&V process consistency across an organization typically becomes reliable.

**Level 4 (Quantitatively Managed)**: V&V process performance is measured and statistically controlled — for example, defect detection rates per review type are tracked against control limits, and deviations trigger investigation.

**Level 5 (Optimizing)**: The organization systematically identifies and deploys process improvements, including to V&V techniques themselves, based on quantitative root-cause analysis of defect trends.

### CMMI Process Areas Relevant to V&V

CMMI does not have a single "V&V" process area; verification and validation activities are addressed through two distinct, related process areas:

- **Verification (VER)**: Ensures selected work products meet specified requirements, covering peer reviews and verification methods (analysis, demonstration, inspection, test).
- **Validation (VAL)**: Ensures a product or product component fulfills its intended use in its intended environment, addressing the same V-vs-V distinction found in IEEE 1012 but framed as organizational process capability rather than product-specific activity.

Both process areas define specific practices (e.g., "select work products for verification," "establish verification procedures," "analyze verification results") that an assessor evaluates for institutionalization — meaning the practice must be consistently performed, planned, resourced, and tied to organizational policy, not merely performed once by a diligent individual.

### CMMI Appraisal Process (SCAMPI)

Organizations achieve a CMMI maturity level rating through a **Standard CMMI Appraisal Method for Process Improvement (SCAMPI)**, conducted by a certified Lead Appraiser:

- **SCAMPI A**: Full benchmark appraisal; the only SCAMPI type that can result in an official maturity level rating. Involves document review, interviews, and objective evidence collection against process area practices.
- **SCAMPI B**: Informal, lower-rigor assessment used for progress checks between formal appraisals; does not yield a certifiable rating.
- **SCAMPI C**: Quick, targeted assessment of specific practices or a single process area, often used early in an improvement initiative to identify gaps before investing in a full SCAMPI A.

Defense and government contracts frequently specify a minimum required CMMI maturity level (commonly Level 3) as a source-selection criterion, making the appraisal itself a contractually consequential V&V-process credential rather than a purely internal improvement tool.

### CMMI's Two Representations

CMMI offers two representations of the same underlying process areas, relevant to how V&V maturity specifically can be assessed:

- **Staged representation**: Assigns a single overall maturity level (1–5) to the organization, based on satisfying a predefined set of process areas at each stage. This is the representation that produces the commonly cited "CMMI Level 3" rating.
- **Continuous representation**: Assigns independent **capability levels** (0–3) per individual process area. An organization could, under this representation, have Verification (VER) at Capability Level 3 while other process areas remain lower — useful when an organization wants to specifically mature its V&V discipline without pursuing an organization-wide staged rating.

### Related and Alternative Maturity Frameworks

**Key Points**

- **ISO/IEC 15504 (SPICE — Software Process Improvement and Capability Determination)**, superseded in large part by **ISO/IEC 33001 series**, provides a process assessment model conceptually parallel to CMMI's continuous representation, widely used in European and automotive supply-chain contexts (notably **Automotive SPICE**, which has its own dedicated assessment of the automotive V&V-relevant process areas including verification, validation, and problem resolution management).
- **Test Maturity Model integration (TMMi)**, maintained by the TMMi Foundation, is a maturity model specifically scoped to *testing* process maturity (a subset of V&V), structured analogously to CMMI's five levels but with test-specific process areas (Test Policy and Strategy, Test Planning, Test Monitoring and Control, Test Design and Execution, Test Environment, and higher-level areas like Test Organization, Advanced Peer Reviews). TMMi is frequently used alongside CMMI rather than as a competitor, since CMMI's VER/VAL process areas are relatively high-level and TMMi provides more granular test-process detail.
- **NASA and defense supplier assessments** frequently reference CMMI maturity level as a proxy indicator of V&V process reliability during source selection, though this is a procurement-risk-management use of CMMI rather than a requirement embedded within NPR 7150.2 or IEEE 1012 themselves.

### Why Maturity Models Matter for V&V Specifically

**Key Points**

- **Process consistency across projects**: A Level 3+ organization applies the same defined V&V tailoring logic across projects, reducing the risk that V&V rigor depends on which team or program manager happens to be assigned.
- **Defect data feedback loops**: Level 4/5 organizations statistically track which V&V techniques (code review, unit test, static analysis) catch which defect classes, enabling evidence-based rather than intuition-based allocation of V&V effort — directly informing integrity-level rigor allocation decisions with empirical defect-detection-efficiency data rather than standard-mandated technique lists alone.
- **Supplier risk assessment**: A prime contractor or agency selecting a software supplier for a safety- or mission-critical subsystem uses CMMI/TMMi ratings as an objective, third-party-verified signal of V&V process reliability, supplementing (not replacing) product-level V&V evidence.
- **Audit and certification support**: Process maturity evidence (documented, institutionalized VER/VAL practices) is frequently requested as supporting material during DO-178C Stage of Involvement (SOI) audits or NASA IV&V program reviews, even though neither standard mandates a specific CMMI level.

### Example: Interpreting a Maturity Rating in a V&V Context

**Scenario**: A software supplier reports "CMMI Level 3" during proposal evaluation for a safety-critical subsystem contract.

**Output** (representative evaluation reasoning):

- Level 3 indicates the supplier has organization-standard, tailorable VER and VAL processes — a meaningfully stronger signal than Level 2, where V&V rigor may vary project-to-project within the same supplier.
- Level 3 does **not** indicate the supplier's V&V processes are statistically measured or subject to continuous improvement (that begins at Level 4) — evaluators should not infer quantitative process control from a Level 3 rating alone.
- The rating should be checked for **scope and recency**: CMMI appraisals apply to a specific organizational unit and have a defined validity period (typically three years); a Level 3 rating for a different business unit or an expired appraisal does not necessarily apply to the proposing team.
- [Inference] Whether a given contract's source-selection criteria treat CMMI Level 3 as sufficient or require Level 4/5 depends on the specific solicitation's stated risk tolerance and is not a universal threshold; this reasoning illustrates the evaluation pattern rather than a fixed rule.

### Related Topics

- Integrity Levels and Rigor Allocation
- NASA and Defense V&V Guidance
- Static Analysis and Defect-Detection Efficiency Metrics
- Test Maturity Model integration (TMMi) Process Areas in Depth
- Automotive SPICE and ISO/IEC 33001 Process Assessment
- Peer Review and Inspection Techniques as CMMI VER Practices
- Independent Verification and Validation (IV&V) Principles