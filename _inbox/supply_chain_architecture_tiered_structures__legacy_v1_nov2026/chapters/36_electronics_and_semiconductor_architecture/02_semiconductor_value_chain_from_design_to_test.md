## Semiconductor Value Chain from Design to Test


### Overview

The semiconductor value chain is the end-to-end sequence of activities, organizations, and material and information flows that turns a product concept into a tested, shippable integrated circuit (IC). It is among the most specialized and geographically concentrated supply chains in industry. A single chip may pass through dozens of firms across several countries over 3 to 6 months of manufacturing flow, after 1 to 3 years of design work.

This reference covers the segment from **design** through **test**: product definition, electronic design automation (EDA) and intellectual property (IP), front-end and physical design, tapeout, mask making, wafer fabrication, wafer probe, assembly and packaging, final test, and hand-off to distribution. It frames each stage as a node in a tiered supply network, with its own lead times, yield dynamics, data hand-offs, and risks.

**Key Points**

- The chain is **vertically disaggregated**. Specialized firms (fabless designers, foundries, outsourced semiconductor assembly and test providers (OSATs), EDA vendors, equipment makers) each own a slice. Integrated device manufacturers (IDMs) own several slices internally.
- Value is created by both **physical transformation** (wafer to die to package) and **information transformation** (specification to RTL to GDSII to test program to traceability record).
- Yield at each stage multiplies, so small losses at several stages compound into large cost differences.
- Many stages are served by a small number of qualified suppliers, which creates structural chokepoints.

### Value Chain Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="100%" role="img" aria-labelledby="svgTitleVC">
<title id="svgTitleVC">Semiconductor Value Chain Flow from Design to Test (svg_diagram)</title>
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Semiconductor Value Chain Flow from Design to Test (svg_diagram)</text>
<text x="20" y="52" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">DESIGN PHASE (fabless company, IDM design team, design services)</text>
<rect x="20" y="62" width="150" height="62" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Architecture</text>
<text x="95" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Spec, IP selection, EDA</text>
<rect x="210" y="62" width="150" height="62" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="285" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">RTL Design</text>
<text x="285" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Logic, synthesis, DFT</text>
<rect x="400" y="62" width="150" height="62" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="475" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Verification</text>
<text x="475" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Simulation, emulation</text>
<rect x="590" y="62" width="150" height="62" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="665" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Physical Design</text>
<text x="665" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">P&amp;R, timing signoff</text>
<rect x="780" y="62" width="150" height="62" rx="8" fill="#bfdbfe" stroke="#1e40af" stroke-width="2" />
<text x="855" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Tapeout</text>
<text x="855" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">GDSII/OASIS release</text>
<line x1="170" y1="93" x2="208" y2="93" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="360" y1="93" x2="398" y2="93" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="550" y1="93" x2="588" y2="93" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="740" y1="93" x2="778" y2="93" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<path d="M 855 124 L 855 158 L 95 158 L 95 190" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<text x="20" y="178" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7c2d12">MANUFACTURING AND BACK-END (mask shop, foundry/IDM fab, OSAT)</text>
<rect x="20" y="190" width="150" height="62" rx="8" fill="#ffedd5" stroke="#9a3412" />
<text x="95" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Mask Making</text>
<text x="95" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Reticle set, inspection</text>
<rect x="210" y="190" width="150" height="62" rx="8" fill="#ffedd5" stroke="#9a3412" />
<text x="285" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Wafer Fabrication</text>
<text x="285" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">FEOL, MEOL, BEOL</text>
<rect x="400" y="190" width="150" height="62" rx="8" fill="#ffedd5" stroke="#9a3412" />
<text x="475" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Wafer Probe (CP)</text>
<text x="475" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Sort, bin, known-good die</text>
<rect x="590" y="190" width="150" height="62" rx="8" fill="#ffedd5" stroke="#9a3412" />
<text x="665" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Assembly / Packaging</text>
<text x="665" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Dicing, bonding, molding</text>
<rect x="780" y="190" width="150" height="62" rx="8" fill="#fed7aa" stroke="#9a3412" stroke-width="2" />
<text x="855" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Final Test</text>
<text x="855" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Burn-in, ATE, SLT</text>
<line x1="170" y1="221" x2="208" y2="221" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="360" y1="221" x2="398" y2="221" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="550" y1="221" x2="588" y2="221" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<line x1="740" y1="221" x2="778" y2="221" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowVC)" />
<text x="20" y="290" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">UPSTREAM ENABLERS (continuous support to every stage)</text>
<rect x="20" y="300" width="300" height="70" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="170" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">EDA Tools and Licensable IP</text>
<text x="170" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">PDKs, standard cells, memory compilers, interface IP</text>
<rect x="330" y="300" width="300" height="70" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="480" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Materials</text>
<text x="480" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Wafers, photoresist, gases, chemicals, substrates</text>
<rect x="640" y="300" width="300" height="70" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="790" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Equipment and Metrology</text>
<text x="790" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Lithography, etch, deposition, probers, ATE</text>
</svg>

### Tiered Structure of the Semiconductor Supply Network

Tier numbering depends on the focal firm. This reference uses the **chip company** (fabless firm or IDM) as the focal firm, and counts suppliers upstream from it and customers downstream.

| Tier | Role | Typical Participants (illustrative, not exhaustive) | Primary Output |
| --- | --- | --- | --- |
| Tier 3 | Raw and basic inputs | Polysilicon producers, high-purity quartz, specialty and noble gas suppliers, metals, chemical producers | Basic materials |
| Tier 2 | Specialized materials, tools, design enablers | Wafer makers, photoresist and chemical formulators, mask blank makers, substrate makers, lithography and process tool makers, EDA vendors, IP licensors | Qualified wafers, chemicals, tools, design software, IP blocks |
| Tier 1 | Contract manufacturing and services | Foundries, mask shops, OSATs, test houses, design services firms | Processed wafers, masks, packaged and tested chips |
| Focal firm | Product owner | Fabless companies, IDMs | Product definition, design, quality ownership, sales |
| Downstream | Channel and customers | Distributors, module makers, electronics manufacturing services (EMS) providers, OEMs | Modules, boards, end products |

An IDM collapses several of these tiers inside one legal entity. It may run its own fab, assembly, and test, and still buy from Tier 2 (equipment, EDA) and outsource a share of its manufacturing. Many IDMs now use a **fab-lite** or **hybrid** model that mixes internal and outsourced capacity.

```mermaid
flowchart LR
    subgraph T3["Tier 3: Raw and Basic Inputs"]
        RM["Polysilicon, quartz, specialty gases, chemicals, metals"]
    end
    subgraph T2["Tier 2: Specialized Materials, Tools, Design Enablers"]
        WF["Silicon wafers"]
        PR["Photoresist and process chemicals"]
        EQ["Fab and test equipment"]
        EDA["EDA tools"]
        IPV["Licensable IP"]
        SUB["Package substrates and leadframes"]
    end
    subgraph T1["Tier 1: Contract Manufacturing and Services"]
        MSK["Mask shop"]
        FAB["Foundry"]
        OSAT["OSAT: assembly and test"]
    end
    FOC["Focal firm: fabless company or IDM"]
    subgraph DS["Downstream"]
        DIST["Distributor"]
        EMS["EMS or module maker"]
        OEM["OEM"]
    end
    RM --> WF
    RM --> PR
    RM --> SUB
    WF --> FAB
    PR --> FAB
    EQ --> FAB
    EQ --> OSAT
    SUB --> OSAT
    EDA --> FOC
    IPV --> FOC
    FOC -->|"GDSII, specs"| MSK
    MSK -->|"Reticles"| FAB
    FOC -->|"Wafer orders"| FAB
    FAB -->|"Wafers"| OSAT
    FOC -->|"Test programs"| OSAT
    OSAT -->|"Tested units"| FOC
    FOC --> DIST
    FOC --> EMS
    DIST --> EMS
    EMS --> OEM
```

### Business Models Along the Chain

| Model | Owns | Outsources | Strength | Exposure |
| --- | --- | --- | --- | --- |
| IDM | Design, fab, often assembly and test | Selected capacity, EDA, tools | Process and product co-optimization, supply control | High capital intensity, utilization risk |
| Fabless | Design, product definition, marketing | Fabrication, assembly, test | Capital-light, design focus | Dependence on foundry allocation and OSAT capacity |
| Foundry | Fabrication process and capacity | Design (customer-owned) | Scale, process leadership, many customers | Heavy capex, customer concentration |
| OSAT | Assembly, packaging, test | Wafers (from customers) | Flexible, specialized back-end | Thin margins, dependence on substrate and equipment supply |
| IP/EDA vendor | Design tools and reusable blocks | n/a | Recurring licensing revenue | Dependence on foundry PDK access and customer design starts |
| Fab-lite / hybrid | Selected fabs | Leading-edge or surplus capacity | Balance of control and flexibility | Complex planning across internal and external capacity |

### Stage-by-Stage Architecture

#### Stage 1: Product Definition and Architecture

The chip company converts market requirements into a **product specification**: performance targets, power budget, interfaces, process node, package type, target cost, qualification grade, and volume forecast. Key decisions here lock in supply chain structure for the product's life:

- **Process node and foundry choice** determine which fabs can build the part and which PDKs are available.
- **Package choice** (wire-bond QFN, flip-chip BGA, 2.5D interposer, fan-out) determines which OSATs and substrate suppliers are eligible.
- **IP sourcing** (internal vs licensed CPU cores, SerDes, memory compilers) determines licensing dependencies and royalty flows.
- **Qualification grade** (consumer, industrial, automotive) determines test flow, burn-in needs, and documentation obligations.

#### Stage 2: EDA and IP

EDA software spans architecture exploration, logic simulation, synthesis, place and route, static timing analysis, power analysis, physical verification, and design for manufacturing (DFM). A small number of vendors supply the dominant full-flow toolchains. The foundry supplies the **process design kit (PDK)**, which encodes design rules, device models, parasitic extraction data, and standard cell libraries. The PDK is the contract between designer and fab: if a design is clean against the PDK rules, the foundry commits to being able to manufacture it.

#### Stage 3: Front-End (Logic) Design

Engineers describe behavior in a hardware description language (RTL, written in Verilog, SystemVerilog, or VHDL), integrate IP blocks, and run **logic synthesis** to map RTL onto a gate-level netlist built from the PDK's standard cells. **Design for test (DFT)** structures are inserted at this point (see the DFT section).

#### Stage 4: Verification

Verification typically consumes the largest share of design effort. Methods include constrained-random simulation, formal property checking, hardware emulation and FPGA prototyping, power-aware simulation, and gate-level simulation with timing. Escapes found after tapeout may require a new mask set (a "respin"), which costs both money and calendar time.

#### Stage 5: Physical Design and Signoff

The netlist is floorplanned, placed, clock-tree synthesized, and routed. **Signoff checks** must all pass before release:

- Static timing analysis across process, voltage, and temperature (PVT) corners
- Design rule check (DRC) and layout versus schematic (LVS)
- Power integrity and IR drop analysis
- Electromigration and reliability checks
- Antenna and density rules, plus DFM scoring

#### Stage 6: Tapeout and Mask Making

**Tapeout** is the formal release of the final layout database (GDSII or OASIS format) to the foundry and mask shop. The name is historical, from magnetic tape. The foundry runs mask data preparation, including optical proximity correction (OPC) and resolution enhancement, then the mask shop writes **photomasks (reticles)**. Each layer of the chip needs its own mask, and a complex advanced-node design can require a large number of masks. A full mask set is a major non-recurring engineering (NRE) cost. Costs rise steeply at advanced nodes, and exact figures vary by node, vendor, and contract. Multi-project wafer (MPW) shuttles let several customers share one mask set for prototyping.

#### Stage 7: Wafer Fabrication

Wafers (typically 300 mm for leading-edge and most high-volume logic and memory, with 200 mm and smaller still used for analog, power, and specialty parts) pass through repeated cycles of:

1. Film deposition (CVD, PVD, ALD, epitaxy)
2. Photoresist coating and lithography (DUV or EUV)
3. Etch
4. Ion implantation and anneal
5. Planarization (CMP)
6. Inspection and metrology

The process is grouped into **FEOL** (transistors), **MEOL** (local contacts), and **BEOL** (metal interconnect stack). A wafer can pass through several hundred to well over a thousand individual process steps, depending on the node, and revisit the same tools many times (re-entrant flow). This makes wafer cycle time, WIP management, and tool availability central to lead time. Extreme ultraviolet (EUV) lithography tools come from a single supplier, which makes EUV capacity a structural constraint for leading-edge logic.

#### Stage 8: Wafer Probe (Wafer Sort, CP)

Before dicing, each die is electrically tested on the wafer using a **prober** and **probe card** connected to automated test equipment (ATE). Outputs:

- **Wafer map**: pass/fail and bin result for every die
- **Parametric data**: leakage, threshold voltage, ring-oscillator speed, and similar measures that feed fab process control
- **Repair and trimming**: memory redundancy repair, fuse or e-fuse programming, analog trim

Only dies passing probe become **known-good die (KGD)**. KGD quality is critical for multi-die packages, where one bad die can scrap an expensive assembly.

#### Stage 9: Assembly and Packaging

Wafers are thinned, diced, and each good die is attached and connected to a package. Main technology families:

| Technology | Interconnect | Typical Use |
| --- | --- | --- |
| Wire-bond (QFN, QFP, BGA) | Fine gold, copper, or silver wires | Mature, cost-sensitive microcontrollers, analog, power management |
| Flip-chip (FCBGA, FCCSP) | Solder or copper-pillar bumps | CPUs, GPUs, SoCs, high pin count |
| Wafer-level / fan-out | Redistribution layers on reconstituted wafer | Mobile, compact RF and power parts |
| 2.5D (silicon interposer) | Interposer with fine-pitch wiring | AI accelerators with high-bandwidth memory |
| 3D stacking / hybrid bonding | Through-silicon vias, direct bonding | Stacked memory, logic-on-logic, chiplets |

Package substrates, leadframes, bonding wire, molding compound, and underfill are separate supply chains with their own capacity and lead-time risks. Advanced packaging increasingly blurs the boundary between foundry and OSAT, because some foundries now offer in-house interposer and 3D integration services.

#### Stage 10: Final Test, Burn-In, and System-Level Test

After packaging, units run through:

- **Final test (FT)** on ATE at hot, ambient, and cold temperatures, as required by the datasheet
- **Burn-in** (for example high-temperature operating life, HTOL) to screen infant-mortality failures, mainly for high-reliability grades
- **System-level test (SLT)** in an application-like environment for complex SoCs
- **Speed and power binning**, which sorts units into sellable grades (for example different frequency or power SKUs from the same die)
- **Marking, packing, and lot traceability record creation**

Automotive parts usually follow qualification standards such as AEC-Q100 and require tight defect-rate targets, often expressed in defective parts per million (DPPM). Specific limits are set by customer agreements.

#### Stage 11: Distribution and Hand-Off

Tested units ship to the focal firm's inventory, directly to customers, or to distributors, often through regional hubs. From here the chain continues into module making, EMS board assembly, and OEM integration.

### Design for Test and Design for Manufacturing

Testability must be designed in, since a chip with billions of transistors cannot be tested through its pins alone.

| Technique | Purpose |
| --- | --- |
| Scan chains and automatic test pattern generation (ATPG) | Structural test of logic using stuck-at, transition, and other fault models |
| Built-in self-test (BIST), including memory BIST | On-chip generators and checkers for memories and some analog or high-speed blocks |
| JTAG / boundary scan (IEEE 1149.1) | Board-level interconnect test and debug access |
| Test compression | Reduces pattern volume and tester time |
| Redundancy and repair | Spare rows and columns in memories improve effective yield |
| IDDQ and parametric monitors | Detect leakage defects and process variation |
| In-chip sensors and monitors | Support yield learning and in-field health monitoring |

**Example:** A design team adds scan compression and memory BIST. This may add a small amount of die area but can cut tester time per unit substantially. Because ATE time is billed per second, test cost reduction can outweigh the area cost at volume. The actual trade-off varies by design and test cost structure.

### Yield and Cost Mathematics

#### Gross Die per Wafer

A widely used approximation for the number of candidate dies on a round wafer of diameter $d$ (in mm) with die area $S$ (in mm²):

$$DPW \approx \frac{\pi (d/2)^2}{S} - \frac{\pi d}{\sqrt{2S}}$$

The second term accounts for partial dies lost at the wafer edge. Actual counts depend on die aspect ratio, scribe-lane width, and reticle stepping.

#### Die Yield Models

With $A$ as die area in cm² and $D_0$ as defect density per cm², three common models are:

$$Y_{Poisson} = e^{-A D_0}$$



$$Y_{Murphy} = \left(\frac{1 - e^{-A D_0}}{A D_0}\right)^2$$



$$Y_{NB} = \left(1 + \frac{A D_0}{\alpha}\right)^{-\alpha}$$

Here $\alpha$ is a clustering parameter. Real defects cluster, so the Poisson model is usually pessimistic for large dies. These are empirical approximations, and fabs calibrate them against measured data.

| $A D_0$ | Poisson | Murphy | Negative Binomial ($\alpha = 3$) |
| --- | --- | --- | --- |
| 0.1 (about 100 mm² at 0.1/cm²) | 0.9048 | 0.9056 | 0.9063 |
| 0.6 (about 600 mm² at 0.1/cm²) | 0.5488 | 0.5655 | 0.5787 |

#### Cost Roll-Up

Cost per known-good die, with $C_{wafer}$ as wafer cost and $C_{probe}$ as probe cost per die tested:

$$C_{KGD} = \frac{C_{wafer}}{DPW \cdot Y_{die}} + \frac{C_{probe}}{Y_{die}}$$

Cost per shipped unit, with package cost $C_{pkg}$, assembly yield $Y_{asm}$, final-test cost $C_{ft}$, and final-test yield $Y_{ft}$:

$$C_{unit} = \frac{\dfrac{C_{KGD} + C_{pkg}}{Y_{asm}} + C_{ft}}{Y_{ft}}$$

Overall yield from die to shipped unit is the product of stage yields:

$$Y_{total} = Y_{die} \cdot Y_{asm} \cdot Y_{ft}$$

**Example**

A 300 mm wafer costs an illustrative $10,000. The die is 100 mm² with $D_0 = 0.1$ defects/cm² (Poisson model). Probe costs $0.30 per die tested, the package costs $3.00 per unit, assembly yield is 99\%, final test costs $0.50 per unit, and final-test yield is 98%. All values are illustrative.

```python
import math

def gross_die_per_wafer(wafer_mm, die_area_mm2):
    return (math.pi * (wafer_mm / 2) ** 2) / die_area_mm2 \
        - (math.pi * wafer_mm) / math.sqrt(2 * die_area_mm2)

def poisson_yield(die_area_mm2, d0_per_cm2):
    return math.exp(-(die_area_mm2 / 100.0) * d0_per_cm2)

def cost_rollup(wafer_cost, wafer_mm, die_mm2, d0,
                probe_cost, pkg_cost, y_asm, ft_cost, y_ft):
    dpw = gross_die_per_wafer(wafer_mm, die_mm2)
    y_die = poisson_yield(die_mm2, d0)
    good = dpw * y_die
    wafer_per_good = wafer_cost / good
    kgd = wafer_per_good + probe_cost / y_die
    assembled = (kgd + pkg_cost) / y_asm
    shipped = (assembled + ft_cost) / y_ft
    return dpw, y_die, good, wafer_per_good, kgd, assembled, shipped, y_die * y_asm * y_ft

dpw, yd, good, wpg, kgd, asm, ship, ytot = cost_rollup(
    10000, 300, 100, 0.1, 0.30, 3.00, 0.99, 0.50, 0.98)

print(f"Gross die per wafer      : {dpw:.1f}")
print(f"Die yield (Poisson)      : {yd:.4f}")
print(f"Good dies per wafer      : {good:.1f}")
print(f"Wafer cost per good die  : ${wpg:.2f}")
print(f"Cost per known-good die  : ${kgd:.2f}")
print(f"Cost per assembled unit  : ${asm:.2f}")
print(f"Cost per shipped unit    : ${ship:.2f}")
print(f"Overall yield            : {ytot:.4f}")

# Large-die comparison (wafer cost unchanged)
for area in (100, 600):
    d = gross_die_per_wafer(300, area)
    y = poisson_yield(area, 0.1)
    print(f"{area:>4} mm2 | DPW={d:.1f} | yield={y:.4f} | good={d*y:.1f} | cost/good die=${10000/(d*y):.2f}")
```

**Output**

```plaintext
Gross die per wafer      : 640.2
Die yield (Poisson)      : 0.9048
Good dies per wafer      : 579.3
Wafer cost per good die  : $17.26
Cost per known-good die  : $17.59
Cost per assembled unit  : $20.80
Cost per shipped unit    : $21.74
Overall yield            : 0.8778
 100 mm2 | DPW=640.2 | yield=0.9048 | good=579.3 | cost/good die=$17.26
 600 mm2 | DPW=90.6 | yield=0.5488 | good=49.7 | cost/good die=$201.11
```

Die area grew 6 times, but cost per good die grew about 11.7 times, because area reduces both the number of candidate dies and the yield of each. This is the economic logic behind **chiplet** architectures. Splitting a 600 mm² design into four 150 mm² dies raises the Poisson per-die yield to $e^{-0.15} \approx 0.8607$, and KGD screening before assembly avoids scrapping good dies. The trade-off is added packaging complexity, die-to-die interface area, and assembly yield risk.

### Typical Lead Times

| Stage | Typical Duration (varies widely) | Main Drivers |
| --- | --- | --- |
| Architecture through tapeout | About 12 to 36 months for complex SoCs; shorter for derivative or simple parts | Design complexity, verification closure, IP readiness |
| Mask making | Days to a few weeks | Mask complexity, shop capacity, EUV vs DUV layers |
| Wafer fabrication cycle time | Roughly 2 to 5 months, longer for advanced nodes or low-priority lots | Number of layers, tool availability, WIP, priority ("hot lots") |
| Wafer probe | Days to 2 weeks | Probe capacity, test time per die |
| Assembly and packaging | About 1 to 4 weeks | Package type, substrate availability, OSAT loading |
| Final test and burn-in | About 1 to 3 weeks | Test time, burn-in duration, handler and ATE capacity |
| Order-to-ship from the focal firm's view | Often quoted in the range of a few months to a year during tight markets | Allocation, backlog, inventory buffers |

These figures are indicative ranges and differ by node, product, supplier, and market conditions.

### Information and Data Flows

Physical lots move along the chain, but **information hand-offs** govern whether a lot can move at all.

| Hand-Off | From | To | Artifact |
| --- | --- | --- | --- |
| Design enablement | Foundry | Designer | PDK, design rules, libraries, reference flows |
| Tapeout | Designer | Foundry / mask shop | GDSII or OASIS, tapeout checklist, signoff reports |
| Reticle release | Mask shop | Fab | Physical reticles, inspection reports |
| Wafer shipment | Fab | Probe / OSAT | Wafers, lot traveler, process data, inline results |
| Probe results | Probe house | Assembly / fab | Wafer maps (for example inkless maps), bin data |
| Test program release | Focal firm | OSAT / test house | Validated ATE program, test limits, load-board design |
| Shipment record | OSAT | Focal firm / customer | Lot genealogy, date codes, certificates of conformance |

```mermaid
sequenceDiagram
    participant FL as Focal Firm
    participant EDA as EDA and IP Vendors
    participant FD as Foundry
    participant MK as Mask Shop
    participant OS as OSAT
    participant CU as Customer
    FD->>FL: PDK and design rules
    EDA->>FL: Tools and IP blocks
    FL->>FD: Tapeout database
    FD->>MK: Mask data after OPC
    MK->>FD: Reticle set
    FL->>FD: Wafer start orders
    FD->>OS: Processed wafers with maps
    FL->>OS: Test program and assembly BOM
    OS->>FL: Tested units and lot records
    FL->>CU: Shipments with traceability
    CU-->>FL: Field returns and failure analysis requests
```

**Traceability** is the ability to link a finished unit back to its wafer lot, wafer, die coordinates, assembly lot, and test records. It supports failure analysis, targeted recalls, and quality escapes containment. Automotive and aerospace customers typically contractually require it.

### Commercial and Contractual Architecture

- **Wafer supply agreements and capacity reservations:** Fabless firms commit to wafer volumes or prepay for capacity at foundries, often with take-or-pay terms. Terms vary widely by supplier and market cycle.
- **Allocation:** In tight markets, foundries and OSATs prioritize customers by strategic importance, commitments, and product mix.
- **Consignment and inventory models:** Wafers or substrates may be consigned at the OSAT, while finished goods may be held in vendor-managed inventory (VMI) hubs near customers.
- **Die bank (wafer bank):** Probed wafers or singulated good dies are held as a buffer between front-end and back-end, shortening response time to demand changes at the cost of inventory risk.
- **Pricing structures:** Foundry pricing is typically per wafer by process and layer count. OSAT pricing is per unit by package type and test time. EDA is licensed per seat or via subscription.
- **Quality agreements:** Specify change notification (PCN) rules, qualification requirements, defect-rate targets, and failure analysis response times.

### Concentration Risk and Chokepoints

Several stages show high supplier concentration. Specific market shares change over time, so verify current data before using them in analysis.

| Chokepoint | Why It Matters | Mitigation Strategies |
| --- | --- | --- |
| Leading-edge foundry capacity | Few fabs can produce the most advanced nodes | Multi-year commitments, dual-sourcing at mature nodes, geographic diversification of fab sites |
| EUV lithography tools | Single-source equipment supplier | Long-range capacity planning, design choices that limit EUV layer count |
| EDA toolchains | Few dominant full-flow vendors, PDK dependencies | License continuity planning, design-flow portability where feasible |
| Advanced packaging capacity | 2.5D and 3D integration capacity can lag demand for AI accelerators | Early reservation, qualification of second sources |
| Package substrates | Specialized suppliers, long expansion lead times | Supplier diversification, buffer stocks |
| Specialty materials and gases | Concentrated production and exposure to geopolitical or single-site disruption | Multi-sourcing, strategic stock, qualification of alternates |
| ATE and probe cards | Few ATE vendors, long lead times for custom load boards | Standardize test platforms, early procurement |

[Inference] Geographic concentration of leading-edge fabrication and advanced packaging in a small number of regions raises exposure to natural hazards, power and water constraints, and geopolitical events. The actual probability and impact of such events are uncertain.

### Resilience and Planning Practices

- **Dual qualification:** Qualify a second fab, OSAT, or substrate source before demand requires it. Qualification can take months because of reliability testing and customer approvals.
- **Buffer strategy:** Hold strategic inventory at the stage with the longest lead time and lowest SKU proliferation (often probed wafers or die bank) rather than at finished-goods level.
- **Design for supply:** Choose packages, process options, and IP that have multiple viable sources, and avoid unnecessary single-source features.
- **Demand signal sharing:** Share rolling forecasts and capacity plans with fabs and OSATs to reduce bullwhip effects, which are amplified by long, re-entrant cycle times.
- **Visibility:** Track WIP by stage, wafer start to final test, and monitor probe and final-test yield trends for early warning of process excursions.
- **Change management:** Process or material changes at any tier can force requalification. Maintain a PCN review process with suppliers.

### Key Performance Indicators

| KPI | Definition | Stage |
| --- | --- | --- |
| Wafer cycle time | Days from wafer start to wafer out | Fab |
| Line yield | Share of wafers surviving the process flow | Fab |
| Die (probe) yield | Good dies divided by gross dies | Probe |
| Assembly yield | Units passing assembly divided by dies started | OSAT |
| Final-test yield | Units passing final test divided by units tested | Test |
| DPPM | Defective parts per million shipped | Quality |
| On-time delivery and lead-time adherence | Share of orders shipped as committed | Supply |
| ATE utilization and test cost per unit | Tester time and cost allocation | Test |
| Time to yield maturity | Time for a new product to reach target yield | Ramp |

### Worked Scenario: Automotive Microcontroller

Consider a hypothetical automotive microcontroller:

1. **Design:** A fabless company defines a 32-bit MCU on a mature 28 nm-class process. It licenses a CPU core and flash or embedded non-volatile memory IP, and designs with commercial EDA tools. The design reaches tapeout after verification and AEC-Q100-oriented reliability planning.
2. **Mask and fab:** A mask shop writes the reticle set, and a foundry with an automotive-qualified process runs the wafers. Wafer cycle time and allocation dominate the schedule.
3. **Probe:** Wafers are probed at the foundry's or a partner's facility. Memory repair and trimming are performed, and wafer maps are generated.
4. **Assembly and test:** An OSAT assembles good dies into an automotive-grade QFP or BGA package using qualified substrates and molding compound, then runs final test across hot, cold, and ambient conditions, with burn-in as required by the customer.
5. **Downstream:** The units ship through a distributor or directly to a Tier 1 automotive supplier, which builds electronic control units (ECUs) for a vehicle OEM.

The vehicle OEM sees the chip company as a distant sub-tier supplier. A disruption at the foundry, substrate supplier, or OSAT, several tiers away, can still halt vehicle production. This is why multi-tier visibility and mapping matter.

**Key Points**

- Design decisions (node, package, IP, qualification grade) fix the supply structure for the product's lifetime.
- Yield compounds across die, assembly, and final-test stages. Die area has a super-linear effect on cost.
- DFT, test strategy, and KGD quality directly control back-end cost and multi-die package economics.
- Data hand-offs (PDK, GDSII, wafer maps, test programs, traceability records) are as critical as physical hand-offs.
- Long, re-entrant fabrication cycles and concentrated suppliers make buffers, dual qualification, and early capacity reservation essential.

**Conclusion**

The semiconductor value chain from design to test is a tiered, disaggregated network in which each stage adds value, consumes scarce specialized capacity, and passes critical information forward. Effective supply chain architecture here depends on understanding where lead times concentrate, how yield compounds, which tiers have few alternative suppliers, and how design choices lock in manufacturing and packaging dependencies. Planning that links product architecture, capacity commitments, test strategy, and multi-tier risk visibility is the basis for resilient and cost-effective supply.

**Related Topics**

- Foundry process technology roadmaps and node economics
- Advanced packaging and chiplet ecosystems (2.5D, 3D, hybrid bonding, UCIe-style die-to-die standards)
- Wafer fabrication process flow: lithography, etch, deposition, CMP
- Semiconductor equipment and materials supply chains
- Automated test equipment architecture and test cost optimization
- Yield engineering and statistical process control
- Capacity planning, allocation, and the bullwhip effect in semiconductor demand cycles
- Multi-tier supply chain mapping and risk scoring
- Automotive semiconductor qualification (AEC-Q100, PPAP) and traceability
- Geopolitics, export controls, and regional fab investment programs