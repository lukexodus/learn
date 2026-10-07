## Vendor and platform selection criteria


### Purpose and Scope

**Platform selection** chooses the PLC or controller family (hardware, engineering software, communication stack and runtime) for a project or plant. **Vendor selection** chooses the company that supplies, supports and evolves that platform, including local distributors and system integrators. The two decisions are linked, because a technically strong platform from a vendor with weak local support or an unclear lifecycle policy can be a poor choice.

The decision affects:

- **Engineering cost**: programming productivity, reuse of libraries, and training needs.
- **Risk**: obsolescence, supply disruption, cybersecurity exposure, and vendor lock-in.
- **Operating cost**: spare parts, licenses, support contracts, and maintenance skills over 10 to 25 years.
- **Future capability**: integration with SCADA, MES, cloud and analytics, and expansion capacity.

**Key Points**

- Prices, scores, weights and percentages in this reference are illustrative. Real values come from quotations, datasheets, reference checks and the owner's own data.
- Vendor product lines, lifecycle statuses, licensing models and certifications change over time. Verify against current vendor documentation before deciding.
- Client standards, existing plant installed base, and contract requirements often decide the outcome before any scoring begins. Where an owner mandates a platform, the task becomes justification and configuration, not selection.

### Selection Process Overview

```mermaid
flowchart TD
    A["Define requirements and constraints"] --> B["Apply knock-out (must-have) criteria"]
    B --> C["Long list of platforms and vendors"]
    C --> D["Request for information (RFI)"]
    D --> E["Short list of 2 to 3 candidates"]
    E --> F["Weighted scoring and cost comparison"]
    F --> G["Proof of concept and reference checks"]
    G --> H{"Meets requirements and risk appetite?"}
    H -- "No" --> I["Revise weights, scope or short list"]
    I --> F
    H -- "Yes" --> J["Negotiate terms and issue purchase decision"]
    J --> K["Document decision record and standards"]
    K --> L["Periodic lifecycle review"]
```

### Part 1: Requirements and Constraints First

Selection quality depends on how well the need is described. A short **selection brief** typically records:

| Area | Questions to answer |
| --- | --- |
| Process type | Discrete, continuous, batch, motion-heavy, hybrid |
| Scale | I/O count by type, number of controllers, number of sites |
| Performance | Required response time, scan time, motion axes, high-speed counters |
| Availability | Redundancy needs, allowed downtime, hot-swap requirements |
| Safety | Safety integrity requirement, integrated versus separate safety controller |
| Environment | Temperature range, vibration, hazardous area classification, marine or rail approvals |
| Integration | Existing SCADA, historian, MES, ERP, drives, robots, third-party devices |
| Organization | Existing skills, installed base, spare stock, maintenance contracts |
| Regulation | Industry regulations, data integrity rules, client standards |
| Horizon | Expected service life, expansion plans, budget limits |

#### Knock-Out Criteria

**Knock-out (gate) criteria** are pass or fail conditions that exclude a candidate before scoring. Typical examples:

- Required hazardous-area or marine certification is unavailable.
- The platform cannot meet a stated safety integrity level or does not have the required certified safety products.
- A mandatory protocol or interface is unsupported and no gateway is acceptable.
- The vendor cannot provide local support within the contracted response time.
- The client's specification names an approved vendor list that excludes the candidate.

Scoring should only be applied to candidates that pass all gates. Scoring a candidate that fails a must-have hides a fatal flaw behind an average.

### Part 2: Platform Categories

| Category | Typical characteristics | Typical fit |
| --- | --- | --- |
| Compact or micro PLC | Fixed I/O, limited expansion, low cost | Small machines, simple systems |
| Modular PLC | Rack or DIN-rail expandable I/O, wide module range | Machines and mid-size process areas |
| Programmable automation controller (PAC) | Larger memory, multi-discipline (logic, motion, process, data) | Integrated plants, mixed control |
| PC-based or industrial PC (IPC) control | Soft PLC runtime on real-time OS, strong compute and vision or data handling | Motion-heavy, data-heavy, or custom applications |
| Open runtime platforms | Vendor-neutral runtime such as a CODESYS-based controller, deployed on hardware from many vendors | Machine builders and multi-vendor strategies |
| Safety PLC or integrated safety | Certified for safety functions, often dual-channel | Machine safety, process trips |
| Redundant or fault-tolerant controllers | Hot-standby or multi-channel voting | High-availability processes |
| Distributed or DCS-style controllers | Process-oriented, integrated engineering database | Large continuous processes |
| Virtual or containerized controllers | Control logic running on servers or edge devices | Emerging; verify determinism, support and certification claims |

[Inference] Category boundaries are blurred. Many modular PLC families now scale from compact to PAC-class, and IPC-based systems overlap with PAC offerings.

#### Vendor Landscape (Examples, Not a Ranking)

Well-known suppliers include Siemens (SIMATIC), Rockwell Automation (Allen-Bradley), Mitsubishi Electric (MELSEC), Schneider Electric (Modicon), Omron, Beckhoff (PC-based TwinCAT), B&R (ABB), Phoenix Contact (PLCnext), WAGO (CODESYS-based), Delta, Keyence and others. Regional prevalence, distributor strength and price competitiveness differ by country and industry, so local availability must be checked and not assumed.

### Part 3: Selection Criteria in Detail

#### Technical Fit and Performance

| Criterion | What to evaluate |
| --- | --- |
| I/O capacity and density | Maximum I/O per CPU, remote I/O support, module variety (DI, DO, AI, AO, RTD, TC, high-speed, safety) |
| CPU performance | Instruction execution time, program memory, data memory, task structure, scan time on the actual application |
| Real-time behavior | Deterministic cycle, jitter, interrupt and event tasks |
| Motion and drives | Integrated motion, interpolation, supported servo interfaces |
| Process functions | PID and advanced control blocks, autotuning, loop performance features |
| Redundancy | CPU, network, power and I/O redundancy options, switch-over time |
| Expansion headroom | Spare slots, spare memory, licensing tiers for growth |
| Environmental rating | Operating temperature, conformal coating, vibration and shock ratings |
| Diagnostics | Module-level diagnostics, web server, diagnostic buffers, remote access |

**Practical rule**: datasheet execution times are measured under vendor-specific conditions and are not directly comparable across vendors. Benchmark a representative slice of the real program (for example a pump group with alarms and communication) on candidate hardware. [Unverified] Published benchmark figures may not reflect performance under a full application load.

#### Programming and Engineering Environment

| Criterion | What to evaluate |
| --- | --- |
| IEC 61131-3 support | Which of ladder diagram, function block diagram, structured text, sequential function chart and instruction list are supported, and how completely |
| Library and reuse model | Function block libraries, type definitions, templates, version-controlled libraries |
| Multi-user engineering | Team engineering, merge and compare tools, integration with Git or other version control |
| Simulation and testing | Offline simulation, unit-test frameworks, digital twin interfaces |
| Code generation | Import and export (for example PLCopen XML), scripting or API support |
| Diagnostics and commissioning tools | Online monitoring, trace and trending, force and modify tools |
| Licensing model | Per-seat, floating, subscription, or perpetual; cost of additional seats |
| Learning curve | Available training, community, documentation quality, in-house skills |

The engineering tool is often the largest hidden cost driver, because labor is usually the biggest cost item in a PLC project. A platform with cheaper hardware and slower engineering can cost more overall.

#### Communication and Interoperability

| Interface | Typical role | Notes |
| --- | --- | --- |
| PROFINET | Industrial Ethernet, wide device ecosystem | Common in Siemens-centered systems and in Europe |
| EtherNet/IP (CIP) | Industrial Ethernet | Common in Rockwell-centered systems and in North America |
| EtherCAT | High-speed motion and I/O | Popular in motion and PC-based control |
| Modbus TCP and RTU | Simple, widely supported | Common for third-party devices |
| CC-Link IE | Industrial Ethernet | Common in Asian markets and Mitsubishi systems |
| POWERLINK, SERCOS III | Real-time Ethernet variants | Motion and machine control |
| OPC UA | Vendor-neutral data model and communication | Increasingly used for controller-to-SCADA, MES and controller-to-controller data |
| MQTT (often with Sparkplug) | Lightweight publish-subscribe | Edge and cloud integration |
| PROFIBUS, DeviceNet | Legacy fieldbuses | Relevant for brownfield integration |

Questions to ask:

- Does the controller act as an OPC UA server natively, or only through an add-on?
- Which protocols are supported natively versus through gateways, and at what cost and reliability?
- How does the platform handle mixed-vendor networks?
- Are the protocol conformance and interoperability certifications current?

#### Lifecycle and Obsolescence

Industrial systems run for decades, but electronics do not stay in production that long.

| Criterion | What to evaluate |
| --- | --- |
| Published lifecycle policy | Product phases (active, mature, limited, discontinued) and notice periods |
| Spare and repair support | Guaranteed spare availability after discontinuation, repair services |
| Backward compatibility | Migration tools, compatibility of new modules with older racks and programs |
| Firmware and software support | Update cadence, support for older operating systems, security patch policy |
| Roadmap transparency | Vendor's stated direction for the family and its successor |
| Installed base | Number of installed systems, proven track record in the target industry |

Vendors publish lifecycle information in different formats and with different guarantees. [Unverified] Stated support periods are commitments only to the extent the contract or policy says so, so ask for written confirmation for critical products.

#### Support, Ecosystem and Supply Chain

| Criterion | What to evaluate |
| --- | --- |
| Local presence | Local subsidiary or authorized distributor, response times, language |
| Technical support | Hotline hours, escalation path, remote support, site support |
| Training and certification | Availability, cost, and local delivery |
| System integrator network | Number of qualified integrators in the region |
| Community and knowledge base | Forums, application examples, third-party tools |
| Lead times and stock | Typical lead times, buffer stock, allocation behavior in shortages |
| Repair and return | Turnaround time for repair, advance replacement |
| Financial stability | Company size, financial health, ownership changes |

Supply chain shocks show why lead time and dual-source options matter in the decision. Lead times change rapidly, so use current quotes.

#### Cybersecurity

Industrial cybersecurity is an evaluation criterion, not an add-on. Evaluate:

- **Secure development**: whether the vendor follows a documented secure development lifecycle (IEC 62443-4-1 is the reference).
- **Product capabilities**: whether the product meets or is certified against IEC 62443-4-2 component requirements, for example role-based access, secure communication, signed firmware, logging, and secure boot.
- **Vulnerability management**: security advisories, patch cadence, coordinated disclosure, product security incident response team.
- **Network features**: encryption on industrial protocols, certificate handling, segmentation support.
- **Regulatory pressure**: cybersecurity regulation for products and operators is evolving in several regions, so check current obligations and the vendor's compliance statements.

Certification claims must be checked for their scope. A certified development process is not the same as a certified product.

#### Functional Safety and Compliance

| Requirement | Evidence to request |
| --- | --- |
| Safety integrity (IEC 61508, IEC 61511, ISO 13849-1, IEC 62061) | Certificates from an accredited body, safety manual, proof-test intervals, failure rate data |
| Electrical and machine standards | CE marking, UL or cUL listing, IEC 61131-2 conformity |
| Hazardous areas | ATEX, IECEx, or regional equivalents for the specific product |
| Marine, rail, nuclear or other sector approvals | Approval certificates for the specific product and firmware version |
| Environmental compliance | RoHS, REACH or regional equivalents |
| Data integrity (regulated industries) | Audit trail, electronic record features, validation support |

Safety certificates apply to specific product versions, firmware versions and configurations, so verify that the certificate covers the exact items to be purchased.

#### Commercial and Contractual Factors

- **Hardware price and volume discounts**: request itemized quotes including software and options.
- **Software licensing**: seat costs, runtime licenses, feature licenses, subscription terms, and what happens if a subscription lapses.
- **Support contract cost**: per year, with clear service levels.
- **Price protection and validity**: how long quoted prices hold, and escalation clauses.
- **Intellectual property and source access**: who owns the PLC source code, whether the code can be opened without a vendor license, and whether libraries are locked.
- **Escrow and continuity clauses**: for critical or unusual software.
- **Warranty**: length and terms, including firmware defects.
- **Currency and payment terms**: exposure for imported equipment.

#### Strategic Factors

- **Standardization**: a single-vendor strategy reduces spare stock, training, and engineering variety, but increases dependence on one supplier.
- **Best-of-breed**: choosing the best platform per application improves fit but multiplies skills, spares and integration effort.
- **Openness and portability**: vendor-neutral runtimes, OPC UA, PLCopen XML export, and IEC 61499 support reduce lock-in. [Inference] Portability is rarely complete, because hardware-specific functions, libraries and diagnostics still tie the program to the platform.
- **Digital and analytics readiness**: edge computing, native data access and integration with historians and cloud services.
- **Sustainability**: energy consumption, repairability, and the vendor's environmental reporting.

### Part 4: Scoring Methods

#### Weighted Decision Matrix

A **weighted decision matrix** rates each candidate platform against weighted criteria. The weighted score of platform $j$ is:

$$S_j = \sum_{i} w_i\, s_{ij}$$

where $w_i$ is the weight of criterion $i$ (weights sum to 1) and $s_{ij}$ is the score of platform $j$ on criterion $i$ (commonly 1 to 5). Every score should be backed by evidence, such as a datasheet, a quote, a test result or a reference call.

**Example**

Three candidate platforms A, B and C have passed all knock-out criteria. The scores and weights are illustrative.

| Criterion | Weight | Platform A | Platform B | Platform C |
| --- | --- | --- | --- | --- |
| Functional fit and performance | 0.20 | 4 | 5 | 3 |
| Lifecycle and obsolescence | 0.15 | 5 | 4 | 3 |
| Integration and interoperability | 0.15 | 4 | 3 | 5 |
| Support and local ecosystem | 0.15 | 5 | 3 | 2 |
| Total cost of ownership | 0.15 | 3 | 4 | 5 |
| Cybersecurity and compliance | 0.10 | 4 | 4 | 3 |
| Engineering tools and productivity | 0.10 | 4 | 5 | 3 |
| **Weighted score** | 1.00 | **4.15** | **4.00** | **3.45** |

The arithmetic for Platform A is $0.20(4) + 0.15(5) + 0.15(4) + 0.15(5) + 0.15(3) + 0.10(4) + 0.10(4) = 4.15$.

**Output**

Platform A leads by 0.15 points over B, and C trails clearly. The gap between A and B is small, so a sensitivity check is needed before the ranking is trusted.

#### Sensitivity Analysis

Weights are judgments, and stakeholders often disagree about them. A **sensitivity analysis** re-scores the candidates under different plausible weight sets.

**Example**

A cost-driven scenario shifts weight toward total cost of ownership: functional fit 0.20, lifecycle 0.10, integration 0.15, support 0.10, total cost of ownership 0.25, cybersecurity 0.10, tools 0.10.

| Platform | Base weights | Cost-driven weights |
| --- | --- | --- |
| A | 4.15 | 3.95 |
| B | 4.00 | 4.05 |
| C | 3.45 | 3.70 |

**Output**

The ranking of A and B flips when cost gains weight, so the decision between them is not robust to the weighting. Platform C remains third in both scenarios. In such cases, the decision should rest on additional evidence (proof of concept, reference checks, negotiated prices), not on the score difference alone.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12" stroke="currentColor" fill="none" stroke-width="1.2">
<title>Weighted Scores under Two Weighting Scenarios (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="24" font-size="14" font-weight="bold">Weighted Scores under Two Weighting Scenarios (svg_diagram)</text>
<text x="20" y="52" font-weight="bold">Base weights</text>
<text x="20" y="76">Platform A</text>
<text x="20" y="104">Platform B</text>
<text x="20" y="132">Platform C</text>
<text x="20" y="162" font-weight="bold">Cost-driven weights</text>
<text x="20" y="186">Platform A</text>
<text x="20" y="214">Platform B</text>
<text x="20" y="242">Platform C</text>
<text x="454" y="76">4.15</text>
<text x="445" y="104">4.00</text>
<text x="412" y="132">3.45</text>
<text x="442" y="186">3.95</text>
<text x="448" y="214">4.05</text>
<text x="427" y="242">3.70</text>
<text x="200" y="262" font-size="10" text-anchor="middle">0</text>
<text x="500" y="262" font-size="10" text-anchor="middle">5</text>
<text x="20" y="286" font-size="11">Score scale 0 to 5. Scores are illustrative.</text>
</g>
<line x1="200" y1="58" x2="200" y2="250" />
<line x1="500" y1="58" x2="500" y2="250" stroke-dasharray="4 4" />
<rect x="200" y="62" width="249" height="18" fill="currentColor" fill-opacity="0.7" />
<rect x="200" y="90" width="240" height="18" fill="currentColor" fill-opacity="0.45" />
<rect x="200" y="118" width="207" height="18" fill="currentColor" fill-opacity="0.2" />
<rect x="200" y="172" width="237" height="18" fill="currentColor" fill-opacity="0.7" />
<rect x="200" y="200" width="243" height="18" fill="currentColor" fill-opacity="0.45" />
<rect x="200" y="228" width="222" height="18" fill="currentColor" fill-opacity="0.2" />
</svg>

#### Deriving Weights Systematically

Setting weights by group discussion can be dominated by the most vocal participant. Alternatives:

- **Pairwise comparison (the analytic hierarchy process, AHP)**: stakeholders compare criteria two at a time, and the resulting matrix yields weights plus a consistency ratio that flags contradictory judgments.
- **Ranking and point allocation**: each stakeholder distributes 100 points across criteria, and the results are averaged, with the spread reported.
- **Separate stakeholder views**: engineering, operations, maintenance, procurement and IT security each weight the criteria, and large differences are discussed openly.

#### Scoring Rubrics

Scores are more defensible when each level has a written definition. For example, for the support criterion:

| Score | Definition |
| --- | --- |
| 5 | Local vendor office, 24/7 support, response within 4 hours, at least 5 qualified integrators nearby |
| 4 | Local distributor with vendor-trained staff, next-business-day response |
| 3 | Regional support only, response within 2 to 3 days |
| 2 | Remote support only, limited local expertise |
| 1 | No support commitments |

#### Price Scoring in Tenders

When quotes are compared, a common normalization gives full marks to the lowest price:

$$S_{price,i} = 5 \cdot \frac{P_{min}}{P_i}$$

A quote 25 % above the lowest gets $5 \times 1/1.25 = 4.0$. This linear form can reward extremely low, unrealistic bids, so abnormal-low-price checks and scope-equivalence checks are used alongside it.

#### A Scoring Script

The following sketch computes weighted scores and tests how often each platform wins when the weights are randomly perturbed. It uses the illustrative data above.

```python
import random

weights = [0.20, 0.15, 0.15, 0.15, 0.15, 0.10, 0.10]
scores = {
    "A": [4, 5, 4, 5, 3, 4, 4],
    "B": [5, 4, 3, 3, 4, 4, 5],
    "C": [3, 3, 5, 2, 5, 3, 3],
}

def weighted(w, s):
    return sum(wi * si for wi, si in zip(w, s))

def perturb(w, spread=0.5):
    p = [max(1e-6, wi * random.uniform(1 - spread, 1 + spread)) for wi in w]
    total = sum(p)
    return [x / total for x in p]

random.seed(1)
N = 10_000
wins = {k: 0 for k in scores}
for _ in range(N):
    w = perturb(weights)
    best = max(scores, key=lambda k: weighted(w, scores[k]))
    wins[best] += 1

print({k: round(v / N, 3) for k, v in wins.items()})
```

**Output**

[Inference] With these inputs, Platforms A and B are expected to split most trials, since their base scores differ by only 0.15, and C is expected to win rarely. The exact fractions depend on the perturbation spread and random seed. A win share that is far from 100 % for the top-ranked platform signals that the choice depends on the weighting.

### Part 5: Total Cost of Ownership

**Total cost of ownership (TCO)** is the present value of all costs across the service life. With purchase and engineering costs at time zero, constant annual operating cost $C_{opex}$ over $T$ years, a discount rate $r$, and a one-time refresh cost $C_{ref}$ at year $t_{ref}$:

$$TCO = C_{capex} + C_{opex}\,\frac{1-(1+r)^{-T}}{r} + \frac{C_{ref}}{(1+r)^{t_{ref}}}$$

**Example**

Illustrative comparison over $T=10$ years at $r=0.08$. The annuity factor is $\frac{1-1.08^{-10}}{0.08} \approx 6.710$.

| Cost item | Platform A | Platform B |
| --- | --- | --- |
| Hardware | $38,000 | $30,000 |
| Software licenses | $6,000 | $3,000 |
| Engineering labor | $52,000 | $60,000 |
| Training | $4,000 | $9,000 |
| **Up-front subtotal** | **$100,000** | **$102,000** |
| Annual support, licenses, spares | $3,500 | $2,200 |
| PV of annual costs | $23,485 | $14,762 |
| Refresh (A: $20,000 at year 8; B: $18,000 at year 7) | PV $10,806 | PV $10,503 |
| **Ten-year TCO** | **$134,291** | **$127,265** |

The refresh present values are $20{,}000/1.08^{8} \approx 10{,}806$ and $18{,}000/1.08^{7} \approx 10{,}503$.

**Output**

Platform B is about $7,000 cheaper over ten years, even though its engineering and training costs are higher, because its running costs are lower. The up-front difference is only $2,000, so the up-front price alone would have hidden most of the difference. The result is sensitive to the assumptions about annual cost and refresh timing, and these should be tested with low and high cases.

**Key Points**

- Engineering labor often exceeds hardware cost, so productivity and skill availability belong in TCO.
- Include costs that are easy to forget: spare stock, spare licenses, downtime cost, migration cost, and internal maintenance training.
- Report the up-front cost and the TCO separately, so decision makers can see both.

### Part 6: Availability and Redundancy Considerations

If the process demands high availability, compare platform redundancy options quantitatively. Availability of a single unit is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent units in a parallel (hot-standby) arrangement, and assuming perfect switch-over:

$$A_{sys} = 1 - (1 - A)^2$$

**Example**

A controller with $A = 0.999$ (about 8.8 hours of downtime per year) gives $A_{sys} = 1 - 0.001^2 = 0.999999$ for a redundant pair, or roughly 32 seconds of downtime per year.

**Output**

The figure is an upper bound. Real systems have common-cause failures (shared power, software faults, network design), imperfect switch-over, and human error, so the achieved availability is lower. Ask vendors for the switch-over time, the failure modes covered, and evidence from installed systems. [Unverified] Datasheet MTBF values are usually calculated from component data and may not match field experience.

### Part 7: Evaluation Techniques

#### Request for Information (RFI) and Request for Quotation (RFQ)

An **RFI** collects capability and roadmap information to build the short list. An **RFQ** (or tender) requests a priced, binding offer against a defined scope. Good practice is to send the same requirements document and the same response template to every vendor, so answers can be compared line by line.

An RFI or RFQ typically asks about:

1. Product family fit against the requirements, with compliance marked as compliant, partially compliant, or not compliant with comments.
2. Lifecycle policy and the status of each proposed product.
3. Certificates for safety, hazardous areas and cybersecurity, with certificate numbers.
4. Local support organization and service levels.
5. Itemized pricing including software, licenses, and support.
6. Lead times and delivery terms.
7. References from comparable projects.
8. Migration and expansion path.

#### Proof of Concept (PoC)

A PoC reduces the risk of relying on brochures. A typical PoC plan:

1. Choose a representative slice, including the hardest requirement (for example a redundant pair, a fast motion axis, or a complex protocol integration).
2. Define pass and fail criteria before starting.
3. Build the slice on each short-listed platform, preferably with the same engineer and a time-box.
4. Record engineering hours, defects, and diagnostic effort as well as functional results.
5. Test failure behavior, such as network loss, power cycling, and download and restart behavior.
6. Compare results using the same scoring rubric.

The hours recorded in a PoC are also direct input for estimating engineering cost.

#### Reference Checks

Ask two or three comparable customers about:

- Real availability and defect experience.
- Quality and speed of vendor support during problems.
- Firmware and software update behavior, including any unexpected breaking changes.
- Actual lead times and spare availability.
- Total effort to integrate with third-party equipment.

Pick references from the same industry, size and region where possible, and do not rely only on vendor-nominated references.

#### Decision Record

The final decision should be documented in a short record that includes the requirements, candidates, criteria and weights, scores with evidence, cost comparison, sensitivity results, risks, mitigations, decision makers, and date. This record allows the decision to be reviewed later, for example during an expansion, and shows that the process was fair.

### Part 8: Risks and Mitigations

| Risk | Example | Mitigation |
| --- | --- | --- |
| Vendor lock-in | Proprietary libraries, closed protocols, license dependence | Use open standards (IEC 61131-3, OPC UA, PLCopen XML), keep application logic modular, negotiate source-code rights |
| Obsolescence | Product family reaches end of sale during the plant's life | Written lifecycle commitment, spare stock, planned refresh budget, migration study |
| Supply disruption | Long lead times or allocation | Buffer stock of critical modules, approved alternatives, framework agreements |
| Skills gap | No in-house experience with the platform | Training budget, vendor or integrator support contract, phased introduction |
| Cybersecurity exposure | Unpatched firmware or default credentials | Patch process, network segmentation, security requirements in contract, product advisory monitoring |
| Vendor financial or ownership change | Product line sold or discontinued | Financial checks, contract continuity clauses, monitoring of company news |
| Integration failure | Undocumented protocol quirks | PoC on real devices, interoperability test in FAT |
| Over-specification | Buying capability that will never be used | Requirements review, scalable platform with licensing options |
| Under-specification | No headroom for growth | Spare capacity requirements, upgrade path check |
| Bias in evaluation | Preference for a familiar brand | Written rubric, blind scoring by multiple evaluators, disclosed conflicts of interest |

### Part 9: Brownfield Versus Greenfield Decisions

**Greenfield (new plant)** allows a fresh choice, but the plant's expected life, the maintenance organization and corporate standards still constrain it.

**Brownfield (existing plant)** is typically dominated by the installed base:

- Staying with the existing platform saves training, spares and integration effort.
- Migration to a new platform can be justified by obsolescence, security requirements or missing capabilities.
- Migration options include phased replacement, use of vendor migration tools, gateway-based coexistence, and full replacement during a shutdown.
- A migration business case should include program conversion effort, re-testing, downtime, parallel operation risk and retraining, not only hardware prices.

**Key Points**

- Program conversion between platforms is rarely automatic. Vendor conversion tools often need manual correction and complete re-testing. [Unverified] Conversion quality varies by source and target platform and by program style.
- A staged approach that keeps stable areas unchanged and replaces the most obsolete parts first often has lower risk than a single large cut-over.

### Common Pitfalls and Quality Checklist

**Key Points**

- Comparing hardware prices only and ignoring engineering labor, licenses, training and lifecycle costs.
- Scoring without evidence, so the matrix records opinions and not facts.
- Choosing weights after seeing which platform they favor.
- Treating datasheet numbers as comparable across vendors without benchmarking.
- Ignoring local support quality and lead times until problems occur.
- Not checking that certificates cover the exact product and firmware versions to be delivered.
- Skipping a proof of concept for the hardest requirement.
- Accepting a license model without understanding what happens to the software if a subscription or support contract ends.
- Assuming that open standards remove all lock-in.
- Not documenting the decision, so the rationale is lost when the team changes.

A quick checklist before finalizing:

1. Requirements and knock-out criteria are written and agreed.
2. All candidates passed the gates, and evidence is attached to each score.
3. Weights are agreed by stakeholders, and a sensitivity analysis has been run.
4. TCO covers hardware, software, engineering, training, support, spares and refresh, with low and high cases.
5. Lifecycle status of each proposed product is confirmed in writing.
6. Safety, hazardous-area and cybersecurity certificates match the exact products and versions.
7. A proof of concept covers the highest-risk requirement.
8. Reference checks are completed with comparable customers.
9. Contract terms (license portability, warranty, price validity, support levels, source-code rights) are reviewed.
10. The decision record is stored with the project documentation.

### Career and Certification Relevance

Platform and vendor evaluation is a core skill for controls engineers, system integrators, technical sales engineers and automation project leads. Interviews and practical assessments often ask a candidate to justify a platform choice for a described plant, to build a weighted comparison, or to explain how obsolescence and lifecycle risk are managed. Vendor-specific training and certifications (offered by individual PLC manufacturers) prove platform competence, and vendor-neutral credentials such as ISA's Certified Automation Professional (CAP) and project-management credentials cover selection, specification and lifecycle topics. [Unverified] Exam content, eligibility rules and body-of-knowledge versions change, so check the certifying body's current outline.

For a portfolio, a short evaluation report is persuasive. It would contain requirements, knock-out criteria, a weighted matrix with sensitivity analysis, a TCO comparison with stated assumptions, and a risk table with mitigations.

**Conclusion**

Vendor and platform selection is a structured, evidence-based decision that balances technical fit, engineering productivity, integration, lifecycle, support, cybersecurity, compliance and cost. Strong practice starts with written requirements and pass or fail gates, scores candidates against weighted criteria with an evidence trail, tests the ranking with sensitivity analysis, and compares total cost of ownership over the service life instead of purchase price alone. A proof of concept, reference checks and careful contract terms then reduce the risks that datasheets and brochures cannot reveal. Product lines, lifecycle statuses, certifications, regional support and licensing terms change over time and differ by region, so current vendor documentation, written commitments and quotations must confirm every input.

**Related Topics**

- Requirements engineering and system specification writing
- Total cost of ownership, net present value and payback analysis
- Lifecycle management, obsolescence planning and migration strategies
- IEC 61131-3 programming standards and PLCopen portability
- Industrial protocols: PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, OPC UA and MQTT
- Industrial cybersecurity with IEC 62443 and vendor security assessments
- Functional safety platform selection (IEC 61508, IEC 61511, ISO 13849-1)
- Tender preparation, RFI and RFQ evaluation, and contract negotiation
- Standardization strategy: single-vendor versus multi-vendor architectures
- Proof-of-concept design and factory acceptance testing