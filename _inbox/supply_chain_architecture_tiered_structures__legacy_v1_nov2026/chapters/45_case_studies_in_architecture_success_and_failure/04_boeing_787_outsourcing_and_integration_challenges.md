## Boeing 787 Outsourcing and Integration Challenges


### Overview

The Boeing 787 Dreamliner program, launched in 2004, was Boeing's attempt to change how a commercial airliner is developed and built. Boeing acted as architect and final integrator and gave a global network of Tier-1 "risk-sharing partners" responsibility for detailed design, tooling investment, and manufacture of large airframe sections. The reported outsourced share of the airframe by value was about 70%, against roughly 30% to 35% on earlier Boeing programs. [Unverified]

The program's first flight came about two and a half years after the original target, and first delivery to the launch customer, ANA, came in late September 2011, about three years late. [Unverified] Reported cost overruns ran to tens of billions of dollars. [Unverified] Boeing eventually bought out or took over work from several partners, including the Vought fuselage operations in South Carolina.

The case is a standard reference for one point: **outsourcing deeply coupled, technically novel work to many partners moves the integration problem rather than removing it**. The integrator must keep the capability to specify interfaces, verify progress at sub-tier sites, and absorb late or incomplete deliveries.

**Key Points**

- Boeing combined three changes at once: a new composite-intensive airframe, a new electrical-systems architecture, and a new, highly distributed supply and design structure. Attributing delays to outsourcing alone overstates the case. [Inference]
- Tier-1 partners were asked to take on design as well as build-to-print work, while Boeing retained architecture, integration, and final assembly.
- Large sections reached final assembly late or incomplete ("traveled work"), with temporary fasteners and missing systems installation, which negated the planned short final-assembly flow.
- Visibility into sub-tier capacity was limited. A fastener shortage and partner financial and engineering strain emerged late.
- Boeing's remedies were to send engineers to supplier sites, acquire or take over critical partner work, and add a second final assembly line.
- Figures in published accounts vary by source. Numbers here are approximate and flagged where uncertain.

---

### Concepts and Terminology

| Term | Definition |
| --- | --- |
| Systems integrator | The firm that defines product architecture and interfaces, coordinates suppliers, and performs final assembly and certification |
| Risk-sharing partner | A Tier-1 supplier that funds part of its own development and tooling and is paid over the program's life, so it carries development risk |
| Build-to-print | A supplier manufactures to the buyer's complete design, with little design responsibility |
| Design-and-build | A supplier is responsible for detailed design and for manufacturing to the buyer's requirements |
| Product architecture | How functions map to components and how components interface. Modular architectures have standardized, loosely coupled interfaces, and integral architectures have tightly coupled ones |
| Design structure matrix (DSM) | A square matrix showing which components depend on which, used to see coupling and organizational boundaries |
| Conway's law (mirroring hypothesis) | The tendency of a product's structure to mirror the communication structure of the organizations that build it |
| Traveled work | Work that should have been done at the supplier's site but is left incomplete and finished downstream, typically at higher cost and disruption |
| Configuration control | Managing which version of each design and part is current, and keeping all partners synchronized |
| Product lifecycle management (PLM) | Software and processes that manage product data, design collaboration, and change across the lifecycle |
| Sub-tier visibility | Knowledge of Tier-2 and deeper suppliers, their capacity, and their status |
| Asset specificity | Investment (tooling, know-how) usable only for one customer's relationship, which creates dependence |

---

### Program Background and Strategy

#### Strategic Objectives

Reported goals of the "Global Collaboration" strategy were as follows. [Unverified]

1. **Lower and share development cost.** Partners funded part of their own design and tooling.
2. **Shorten development time.** Parallel development by many partners was meant to compress the schedule.
3. **Shorten final assembly.** Large pre-integrated sections were meant to cut final assembly to a few days.
4. **Tap global engineering and manufacturing capability.** Partners in Japan, Italy, the United States, and elsewhere held specialized composite and structures expertise.
5. **Strengthen market access.** Industrial participation tied supplier countries and customers to the program. [Inference]

#### Comparison With Earlier Boeing Practice

| Dimension | Earlier practice (for example, the 777) | 787 strategy |
| --- | --- | --- |
| Outsourced share by value | Roughly 30% to 35% [Unverified] | Roughly 70% [Unverified] |
| Partner role | Mostly build-to-print with Boeing-led design, plus some Japanese partner participation | Tier-1 partners with detailed design, tooling investment, and sub-tier management |
| Design environment | Shared digital design, co-located design-build teams | Global shared digital environment across many remote sites |
| Section size | Smaller assemblies, more integration at Boeing | Large, more complete modules intended for rapid joining |
| Final assembly plan | Weeks | A few days (planned) [Unverified] |
| Technology novelty | Evolutionary | Composite barrel fuselage, more-electric systems, new supplier structure |

#### Product Architecture Context

The 787 uses composite materials for roughly half the airframe by weight, including one-piece fuselage barrel sections. [Unverified] It also moved many functions from pneumatic and hydraulic power to electrical power, which raised the importance of electrical-system integration and lithium-ion battery use. Novel materials and systems added engineering uncertainty that interacted with the distributed supply structure.

---

### Supply Chain Architecture

#### Tiered Structure

| Tier | Role | Example entities |
| --- | --- | --- |
| OEM and integrator | Architecture, requirements, interface control, final assembly, certification, customer delivery | Boeing Commercial Airplanes |
| Tier-1 risk-sharing partners | Major structural sections and systems, with design and tooling responsibility | Mitsubishi Heavy Industries, Kawasaki Heavy Industries, Fuji Heavy Industries, Alenia Aeronautica, Vought Aircraft Industries, Spirit AeroSystems |
| Tier-1 systems suppliers | Engines, landing gear, brakes, power, nacelles, doors, avionics | GE, Rolls-Royce, Messier-Bugatti, Hamilton Sundstrand, Goodrich, others |
| Tier-2 | Subassemblies, machined parts, composites, wiring | Hundreds of firms across several regions |
| Tier-3 and below | Raw materials, fasteners, castings, electronics | Specialized suppliers with limited capacity |

#### Approximate Work Packages

Assignments differ across sources and changed over time, so treat the table as approximate. [Unverified]

| Region | Partner | Reported scope |
| --- | --- | --- |
| Japan | Mitsubishi Heavy Industries | Wing box and wing structure |
| Japan | Fuji Heavy Industries | Center wing box |
| Japan | Kawasaki Heavy Industries | Portions of forward fuselage, main-gear wheel well, fixed trailing edge |
| Italy | Alenia Aeronautica | Center fuselage sections, horizontal stabilizer |
| United States | Vought Aircraft Industries, with Alenia via the Global Aeronautica joint venture | Aft fuselage sections, section integration in Charleston, SC |
| United States | Spirit AeroSystems | Forward fuselage and nose section |
| United States and others | Boeing sites | Vertical fin, movable surfaces, final assembly |
| Multiple | Systems partners | Engines, landing gear, brakes, electrical power, nacelles, doors |

#### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 490" width="800" height="490" role="img" aria-label="Boeing 787 global supply structure and integration flow (svg_diagram)">
<title>Boeing 787 Global Supply Structure (svg_diagram)</title>
<rect width="800" height="490" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Boeing 787 Global Supply Structure (svg_diagram)</text>
<rect x="280" y="44" width="240" height="80" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="400" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Japan (MHI, KHI, Fuji)</text>
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Wing box, center wing box,</text>
<text x="400" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fixed trailing edge, gear well,</text>
<text x="400" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">forward fuselage portions</text>
<rect x="20" y="186" width="230" height="104" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="135" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">United States</text>
<text x="135" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Spirit: forward fuselage</text>
<text x="135" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vought, Global Aeronautica:</text>
<text x="135" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">aft fuselage sections</text>
<text x="135" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Boeing: vertical fin, others</text>
<rect x="550" y="186" width="230" height="104" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="665" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Italy (Alenia)</text>
<text x="665" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Center fuselage sections</text>
<text x="665" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Horizontal stabilizer</text>
<text x="665" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Also other European</text>
<text x="665" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and Asian partners</text>
<rect x="300" y="196" width="200" height="84" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="400" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Boeing integrator</text>
<text x="400" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Architecture, interfaces,</text>
<text x="400" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">final assembly: Everett, WA;</text>
<text x="400" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Charleston, SC (opened 2011)</text>
<rect x="40" y="350" width="270" height="84" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="175" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Systems and propulsion partners</text>
<text x="175" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engines (GE, Rolls-Royce)</text>
<text x="175" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Electrical power, brakes, nacelles,</text>
<text x="175" y="422" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">landing gear, doors, avionics</text>
<rect x="490" y="350" width="270" height="84" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="625" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Logistics</text>
<text x="625" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dreamlifter (modified 747-400)</text>
<text x="625" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">carries large sections to</text>
<text x="625" y="422" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">final assembly sites</text>
<line x1="400" y1="124" x2="400" y2="194" stroke="#333333" marker-end="url(#arr787)" />
<line x1="250" y1="238" x2="298" y2="238" stroke="#333333" marker-end="url(#arr787)" />
<line x1="550" y1="238" x2="502" y2="238" stroke="#333333" marker-end="url(#arr787)" />
<line x1="175" y1="350" x2="340" y2="282" stroke="#333333" marker-end="url(#arr787)" />
<line x1="625" y1="350" x2="460" y2="282" stroke="#333333" marker-end="url(#arr787)" />
<text x="400" y="468" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Work assignments are approximate and vary by source and by date</text>
</svg>

#### Physical and Digital Integration Flow

```mermaid
flowchart LR
    A["Tier-1 sections built at partner sites worldwide"] --> B["Regional integration of sections (for example, Charleston, SC)"]
    A --> C["Dreamlifter transport (modified 747-400)"]
    B --> C
    C --> D["Final assembly (Everett, WA or Charleston, SC)"]
    D --> E["Systems installation and checkout"]
    E --> F["Flight test, certification, and delivery"]
    G["Traveled work and nonconformances"] -.-> D
    H["Late or missing sections and parts"] -.-> D
    I["Shared digital design environment and configuration control"] -.-> A
    I -.-> D
```

#### Digital Collaboration and Contracting

- **Shared digital environment.** Boeing used a common product-data environment, built on commercial PLM and CAD tools, to share designs with partners. [Unverified] Its effectiveness depends on every partner using compatible tool versions, data standards, and change processes.
- **Contract structure.** Risk-sharing partners reportedly funded much of their own development and were paid over the program's life, so delays and design change fell on partner balance sheets as well as Boeing's. [Unverified] This can strain a partner's finances and its willingness to absorb rework. [Inference]
- **Governance.** Boeing's role as integrator depended on oversight of partners' design maturity, tooling, and production readiness at sites it did not control.

---

### Timeline

Dates and durations differ across published accounts, so treat them as approximate. [Unverified]

| Date | Event |
| --- | --- |
| April 2004 | Program launched (as the 7E7) with an order for 50 aircraft from ANA |
| 2005 | Aircraft designated 787. Partners selected and work packages awarded. Boeing sells its Wichita operations, which become Spirit AeroSystems |
| July 8, 2007 | Rollout at Everett of an incomplete aircraft, with temporary fasteners in place |
| 2007 | A fastener shortage, incomplete software, and incomplete sections ("traveled work") contribute to the first slips of the first-flight and delivery dates |
| September to November 2008 | Machinists' strike of roughly eight weeks halts Everett production |
| June 2009 | A structural issue at the wing-to-body join requires reinforcement, and first flight is postponed again |
| July 2009 | Boeing agrees to buy Vought's 787 operations in South Carolina (reported at about $580 million) and later takes over Alenia's stake in the Global Aeronautica joint venture |
| December 15, 2009 | First flight |
| 2011 | Second final assembly line opens in Charleston. First delivery to ANA in late September |
| January to April 2013 | Fleet grounded after lithium-ion battery incidents; return to service follows a redesigned battery system and enclosure |
| 2013 to 2018 | 787-9 and 787-10 variants enter service |
| 2020 to 2022 | Quality escapes in fuselage-section joining and conformance, found at several facilities, lead to production and delivery disruptions. Deliveries resume in 2022 after regulatory review |

Boeing also announced in 2024 an agreement to reacquire Spirit AeroSystems, the former Boeing Wichita operation. This is widely seen as part of a broader reintegration trend, and the current status should be checked. [Unverified]

---

### Failure Analysis

#### Causal Chain

```mermaid
flowchart TD
    S["Strategy: cut development cost and time, share risk, tap global base"] --> O["Outsource roughly 70 percent of airframe value (reported)"]
    O --> D["Tier-1 partners given design plus build responsibility"]
    D --> I["Many cross-firm interfaces across roughly 50 partners (inference)"]
    I --> V["Limited sub-tier visibility and oversight"]
    N["Novel composites and more-electric systems"] --> E["Design immaturity and late change"]
    I --> C["Configuration and interface control strain"]
    V --> F["Fastener and sub-tier capacity shortages"]
    E --> C
    C --> T["Incomplete sections arrive late (traveled work)"]
    F --> T
    T --> R["Rework at final assembly, planned 3-day flow not achieved"]
    R --> L["Repeated schedule slips and cost growth"]
    L --> X["Remediation: engineers at supplier sites, acquisitions, second line"]
```

#### Failure Modes

| Failure mode | Mechanism | Consequence |
| --- | --- | --- |
| Integrator capability gap | Design and build were transferred to partners faster than Boeing built oversight capacity to verify them | Problems surfaced late, at final assembly |
| Interface and configuration control | Many partners, tools, and time zones, with change propagating across firm boundaries | Misfits, rework, and delayed design maturity |
| Sub-tier visibility | Little knowledge of Tier-2 and Tier-3 capacity and health | Shortages, notably specialty fasteners, discovered late |
| Traveled work | Sections shipped incomplete to keep schedule milestones | Disrupted the intended fast final assembly, and shifted cost downstream |
| Partner financial and engineering strain | Partners bore development risk and capital needs [Unverified] | Slowed recovery, and eventual buyouts of some work |
| Technology novelty | First large composite barrel fuselage, new electrical architecture | Structural, systems, and certification uncertainty that interacts with, but is separate from, outsourcing |
| Concurrent labor disruption | 2008 strike | Compounded schedule delay |
| Incentive misalignment | Milestones rewarded delivery of sections, not integration-readiness | Quantity over conformance [Inference] |

#### Why Outsourcing Interacted With Integral Architecture

An aircraft is an integral architecture. Structure, systems routing, tolerances, and loads are tightly coupled across section boundaries. Under a mirroring (Conway-style) view, a product built by many independent organizations tends to expose weaknesses at the organizational boundaries. Distributing design across firms before interfaces were stable meant that unresolved coupling became cross-firm coordination, with all the delay that implies. [Inference]

**Key Points**

- **Outsourcing is not the sole cause.** The program also carried major technology risk, a strike, and its own design problems. Separating the effects is difficult, and published analyses disagree on the weights. [Inference]
- **The strategic lesson is conditional.** Outsourcing performs best when interfaces are stable, designs are mature, and the integrator can verify progress. It performs worst when all three are weak.
- **Remediation involved insourcing.** Boeing later took control of key sections and sites, which reflects the view that integration-critical capability had been ceded too far. [Inference]

---

### Quantitative Models

The following models are illustrative simplifications. Real behavior varies with correlation among delays, contract terms, and technical coupling.

#### Interfaces and Cross-Boundary Dependency

With $N$ partners, the number of possible pairwise interfaces is

$$\binom{N}{2} = \frac{N(N-1)}{2}$$

Only coupled pairs need active management. For a design structure matrix $D$ (where $D_{ij}=1$ if component $i$ depends on $j$), the **cross-boundary dependency ratio** is

$$\kappa = \frac{\sum_{i \ne j} D_{ij}\,\mathbb{1}\left[firm(i) \ne firm(j)\right]}{\sum_{i \ne j} D_{ij}}$$

A high $\kappa$ means many dependencies cross organizational boundaries and require coordination. Modularization lowers $\kappa$ by confining dependencies within firms or behind stable interfaces.

#### On-Time Probability and Expected Delay

If each of $N$ critical partners independently meets its milestone with probability $p$, the probability that all do is

$$P_{all} = p^{N}$$

**Example**

With $p = 0.98$ and $N = 50$:

$$P_{all} = 0.98^{50} \approx 0.364$$

Even with every partner 98% reliable, the program meets all milestones barely a third of the time under independence.

If instead each partner's delay is independent and exponentially distributed with mean $\mu$, the integration date waits for the slowest partner, and the expected maximum is

$$E[\max_i X_i] = \mu \sum_{k=1}^{N}\frac{1}{k} = \mu H_N$$

where $H_N$ is the $N$th harmonic number. The expected integration delay therefore grows roughly with $\ln N$ even if each partner's delay is modest. Real delays are correlated (shared tools, shared design changes) and heavy-tailed, so actual outcomes can be worse. [Inference]

```python
from math import comb

def harmonic(n: int) -> float:
    return sum(1.0 / k for k in range(1, n + 1))

p_on_time = 0.98    # probability each partner meets its milestone
mean_delay = 10.0   # mean delay (days) per partner, exponential model

print(f"{'N':>3} {'Pairs':>6} {'P(all on time)':>15} {'E[max delay] (days)':>20}")
for n in (5, 10, 20, 50):
    print(f"{n:>3} {comb(n, 2):>6} {p_on_time ** n:>15.4f} {mean_delay * harmonic(n):>20.1f}")
```

**Output**

```text
  N  Pairs  P(all on time)  E[max delay] (days)
  5     10          0.9039                 22.8
 10     45          0.8171                 29.3
 20    190          0.6676                 36.0
 50   1225          0.3642                 45.0
```

The model assumes independence and identical distributions. It shows the direction of the effect, not a forecast of the 787.

#### Make-Versus-Buy With Coordination Cost

Let in-house production cost be an index of 100. Outsourcing lowers production cost to $C_{out}$ but adds coordination cost for each coupled interface:

$$TC_{out} = C_{out} + c_{int}\,\gamma \binom{N}{2}$$

where $c_{int}$ is the coordination cost per coupled interface and $\gamma$ the fraction of pairs that are coupled. Outsourcing pays off only while $TC_{out} < 100$. The break-even number of coupled interfaces is

$$n^{*} = \frac{100 - C_{out}}{c_{int}}$$

**Example**

Take $C_{out}=90$, $c_{int}=0.05$, and $N=50$ (1,225 possible pairs). Then $n^{*} = 10/0.05 = 200$ coupled interfaces, or $\gamma^{*} \approx 0.163$. With $\gamma = 0.20$ (integral architecture) there are 245 coupled interfaces and $TC_{out}=90+12.25=102.25$, so outsourcing loses. With $\gamma = 0.05$ (modular architecture) there are about 61 coupled interfaces and $TC_{out}\approx 93.06$, so outsourcing wins. The parameters are illustrative, not historical, and omit delay cost.

#### Cost of Traveled Work

If a section reaches final assembly with $h_j$ hours of unfinished work, finishing it downstream costs $k$ times the supplier-site rate $c_s$ (because of access constraints, disruption, and line time):

$$\Delta C = \sum_j h_j\,(k-1)\,c_s$$

```python
from math import comb

def outsourced_total(prod_index, coord_per_interface, n_partners, coupling_fraction):
    coupled = comb(n_partners, 2) * coupling_fraction
    return prod_index + coord_per_interface * coupled, coupled

in_house = 100.0
for label, gamma in (("integral architecture", 0.20), ("modular architecture", 0.05)):
    total, coupled = outsourced_total(90.0, 0.05, 50, gamma)
    print(f"{label}: coupled={coupled:.0f} total={total:.2f} vs in-house={in_house:.2f}")

traveled_hours = {"center_fuselage": 1500, "aft_fuselage": 2200, "forward_fuselage": 800}
c_supplier, k = 60.0, 4.0   # dollars per hour at supplier; downstream multiplier
hours = sum(traveled_hours.values())
extra = hours * (k - 1) * c_supplier
print(f"traveled hours per aircraft: {hours}")
print(f"extra cost per aircraft: ${extra:,.0f}")
print(f"extra cost for 100 aircraft: ${extra * 100:,.0f}")
```

**Output**

```text
integral architecture: coupled=245 total=102.25 vs in-house=100.00
modular architecture: coupled=61 total=93.06 vs in-house=100.00
traveled hours per aircraft: 4500
extra cost per aircraft: $810,000
extra cost for 100 aircraft: $81,000,000
```

The hours, rates, and multiplier are illustrative and not drawn from Boeing data. Actual behavior varies.

---

### Aftermath and Structural Changes

Reported responses and consequences include the following. Specifics vary by source. [Unverified]

- **Engineers at supplier sites.** Boeing sent large numbers of its own staff to partner facilities to audit, troubleshoot, and finish work.
- **Insourcing of critical work.** Boeing acquired Vought's 787 operations in South Carolina and took over the partner stake in the Global Aeronautica joint venture, bringing section integration under its own control.
- **Second final assembly line.** The Charleston line added capacity and brought part of the integration chain under direct management.
- **Revised partner roles.** Subsequent variants and later programs reportedly shifted toward more Boeing control of design authority and of composite wing and structure work. For example, Boeing built a Composite Wing Center in Everett for the 777X wing.
- **Reintegration trend.** The 2024 agreement to reacquire Spirit AeroSystems fits a pattern of bringing integration-critical structures back under the integrator's control. [Inference]
- **Regulatory and quality scrutiny.** Later fuselage-joining and conformance problems, along with allegations about manufacturing practices that Boeing disputed, drew regulatory attention. Their root causes and resolution are outside the scope of this reference. [Unverified]

---

### Comparative Context

| Program | Approach | Reported outcome |
| --- | --- | --- |
| Boeing 777 (1990s) | All-digital design with design-build teams, partners including Japanese firms at a modest share of the work | Delivered close to schedule [Unverified] |
| Airbus A380 | Distributed design and production across several European sites | Roughly two-year delay linked to wiring-harness incompatibility from mismatched design-tool versions between sites [Unverified] |
| Boeing 787 | Deep outsourcing of design and build to many Tier-1 partners with novel technology | Roughly three-year delay and large cost overrun |

The A380 and 787 cases both show that **digital collaboration and configuration discipline are preconditions for distributing integral designs**. The 777 case shows that distribution can work when the integrator keeps strong co-located engineering control and the technology is evolutionary. [Inference]

---

### Architectural Lessons

| Principle | Implication |
| --- | --- |
| Outsource what the interfaces can bear | Distribute design only where interfaces are stable and well specified, and keep integration-critical work in-house |
| Build integrator capacity before transferring design | The integrator needs engineers who can verify partner designs and production, not only manage contracts |
| Gate progress on readiness, not on delivery | Use stage gates for design maturity, tooling, and process capability, and refuse to ship incomplete sections as milestones |
| Map sub-tier risk early | Identify sole-source and capacity-limited Tier-2 and Tier-3 parts (fasteners, composites, castings) before they become critical |
| Align incentives | Pay for conformance and integration-readiness, and avoid rewarding raw milestone completion |
| Test partner financial resilience | Risk-sharing contracts can fail through partner balance-sheet stress, so monitor it |
| Enforce configuration discipline | Require shared tool versions, data standards, and change-control rules across partners |
| Separate technology risk from supply-chain risk | Do not introduce a new product technology and a new supply structure simultaneously without added buffers |
| Plan for insourcing options | Contract for step-in rights, tooling ownership, and data access so work can be moved if a partner falters |

#### Practitioner Checklist

1. Build a design structure matrix and compute $\kappa$ to see how many dependencies cross organizational boundaries.
2. Estimate coupled interfaces against the break-even $n^{*}$ before choosing a make-or-buy split.
3. Define interface specifications and freeze criteria before transferring design responsibility.
4. Set readiness gates for design maturity, tooling, process capability, and sub-tier supply.
5. Place resident integrator engineers at critical partner sites.
6. Map Tier-2 and Tier-3 sources for sole-source or capacity-limited parts.
7. Monitor partner financial health and schedule performance, with escalation triggers.
8. Reserve step-in and insourcing options in contracts.
9. Measure and cap traveled work at handoff, with cost visibility.

#### Example: Supplier Readiness Gate Specification

An illustrative configuration for stage-gating a partner's work package. Names and thresholds are examples, not recommendations.

```yaml
work_package:
  id: WP-FUSELAGE-AFT
  partner: tier1_partner_a
  gates:
    - id: G1_design_maturity
      criteria:
        interface_control_documents_signed: true
        design_release_percent: ">= 90"
        open_critical_change_requests: 0
    - id: G2_tooling_and_process
      criteria:
        tooling_qualified: true
        first_article_conformance_percent: ">= 98"
        sub_tier_capacity_verified: true
    - id: G3_ready_to_ship
      criteria:
        traveled_work_hours_max: 0
        nonconformances_open: 0
        configuration_audit_passed: true
  escalation:
    on_gate_slip_days: 14
    notify: ["integrator_program_director", "supplier_executive_sponsor"]
  step_in_rights:
    tooling_data_escrow: true
    alternate_site_candidate: integrator_site_b
```

---

### Data Caveats

- Quantities such as the outsourced share, partner counts, cost overruns, program dates, and acquisition prices differ among published accounts and are marked [Unverified] where uncertain.
- Work-package assignments changed over time and differ across sources.
- Causal attribution among outsourcing, technology novelty, labor disruption, and design issues is contested, and the weights given here are interpretive. [Inference]
- Descriptions of internal Boeing and partner decisions rest on press reports, company disclosures, and academic case studies, so details may be incomplete.
- Model results use illustrative parameters and should not be read as historical estimates.

**Conclusion**

The 787 case shows that outsourcing changes where integration work happens, not whether it is needed. A deeply distributed supply structure can reduce an integrator's own capital and engineering load, but it raises the number of interfaces, weakens visibility into sub-tier capacity, and exposes the program to the weakest partner. Boeing's later insourcing of critical sections, resident engineering at partner sites, and added capacity reflect the lesson that integration capability must precede, or at least accompany, the transfer of design responsibility. The durable architectural guidance is to match the outsourcing boundary to interface stability and verification capacity.

**Related Topics**

- Modular versus integral product architecture
- Design structure matrices and cross-boundary dependency analysis
- Make-versus-buy and transaction cost economics
- Risk-sharing partnerships and supplier financial resilience
- Sub-tier visibility and fastener and materials supply risk
- Configuration management and PLM in multi-firm programs
- Stage-gate readiness reviews for supplier work packages
- Airbus A380 wiring harness integration failure
- Lithium-ion battery integration and certification risk
- Vertical reintegration and supplier acquisition strategies