## Bill of Materials Structure and Depth


### Overview and Definitions

A **bill of materials** (BOM) is a structured, hierarchical list of every item (raw material, purchased part, sub-assembly, module, and finished product) required to make a product, together with the quantity of each item per parent. The BOM is the data backbone connecting product design, procurement, planning, manufacturing, costing, quality, and service. It states what a product is made of, how those items are grouped into assemblies, and in what quantity each is consumed.

**BOM structure** is the way items are organized into parent-child relationships: which items are grouped under which assemblies, how many levels of grouping exist, and how options and variants are represented. **BOM depth** is the number of hierarchical levels between the finished product and its lowest-level purchased or raw items. Both properties are design decisions. They determine how planners see demand, how suppliers are tiered, where inventory is held, where lead times accumulate, and how change propagates.

| Term | Definition |
| --- | --- |
| Parent item | An assembly or product that consumes one or more child items |
| Child (component) item | An item consumed by a parent in a defined quantity |
| Level | Position in the hierarchy, with level 0 (or 1, depending on convention) at the finished product |
| Leaf item | A lowest-level item with no children in the BOM (a purchased part or raw material) |
| Phantom (transient) assembly | A logical sub-assembly that is never stocked, so its components are passed through to the parent for planning |
| Quantity per (usage quantity) | Number of units of a child required per one unit of its parent |
| Single-level BOM | A parent with its immediate children only |
| Indented (multi-level) BOM | The full hierarchy of a product shown with indentation by level |
| Where-used | The reverse view of a BOM, showing every parent that consumes a given component |
| Engineering BOM (EBOM) | BOM structured by design function, owned by engineering |
| Manufacturing BOM (MBOM) | BOM structured by how the product is built, owned by manufacturing |
| Service BOM (SBOM) | BOM structured by serviceable and replaceable units |
| Configurable (super or 150%) BOM | A single BOM containing all options and rules for selecting among them |
| Effectivity | The date, serial number, or lot range over which a BOM line is valid |
| Low-level code (LLC) | The lowest level at which an item appears in any BOM, used to sequence MRP netting |
| Critical path (lead time) | The longest cumulative lead time through the BOM from raw item to finished product |

### Anatomy of a BOM

#### Single-Level and Multi-Level Representation

A single-level BOM lists only the direct children of one parent. A multi-level BOM chains single-level BOMs together to show the whole product. Each item can appear in many places, so the BOM is a directed acyclic graph rather than a strict tree, although it is usually displayed as an indented tree.

Consider a simplified cordless drill. The indented BOM below uses level 0 for the finished product.

| Level | Item | Description | Qty per parent | Make/Buy |
| --- | --- | --- | --- | --- |
| 0 | DRILL-100 | Cordless drill | 1 | Make |
| 1 | MOTOR-ASM | Motor assembly | 1 | Make |
| 2 | ROTOR | Rotor | 1 | Buy |
| 2 | STATOR | Stator | 1 | Buy |
| 2 | BRG-6 | Bearing | 2 | Buy |
| 1 | GEARBOX-ASM | Gearbox assembly | 1 | Buy (module) |
| 1 | CTRL-PCBA | Controller board assembly | 1 | Buy (module) |
| 1 | HOUSING-ASM | Housing assembly | 1 | Make |
| 2 | HSG-L | Housing left half | 1 | Buy |
| 2 | HSG-R | Housing right half | 1 | Buy |
| 2 | SCREW-M3 | Fastener | 8 | Buy |
| 1 | BATT-IF | Battery interface | 1 | Buy |
| 1 | CHUCK-10 | Chuck | 1 | Buy |
| 1 | PKG-KIT | Packaging kit | 1 | Buy |

Here the BOM has a depth of 2 levels below the finished product, and the module-level items (gearbox, controller) are bought as complete units, so their internal structure is not visible in this BOM.

#### BOM Types by Purpose

| BOM type | Structure principle | Primary owner | Primary use |
| --- | --- | --- | --- |
| EBOM | Functional or design grouping | Engineering | Design release, configuration, requirements traceability |
| MBOM | Manufacturing and assembly sequence grouping | Manufacturing engineering | Production planning, routing, shop-floor kitting |
| Planning BOM | Grouping that supports forecast and option planning | Planning | Master scheduling of families and options |
| Costing BOM | Grouping aligned to cost roll-up | Finance | Standard cost calculation |
| Service BOM | Grouping by field-replaceable units | Service | Spare parts and repair |
| Sales (configurable) BOM | Options and rules | Sales and product management | Order configuration |
| As-built BOM | Actual serial-specific record | Quality and operations | Traceability and warranty |

The EBOM and MBOM often differ because the way engineers think about a product (by function) differs from how it is built (by sequence and sub-assembly). A function-based EBOM might group all wiring under "Electrical", while the MBOM groups wires into several harnesses installed at different stations. Maintaining consistent links between EBOM and MBOM is a common integration challenge in product lifecycle management (PLM) and enterprise resource planning (ERP) systems.

### BOM Depth and Breadth

#### Definitions of Depth, Breadth, and Complexity

| Dimension | Definition | Typical effect |
| --- | --- | --- |
| Depth | Number of levels from finished product to leaf items | More levels mean more intermediate items, more transactions, longer cumulative lead time, more stock points |
| Breadth (width) | Number of children per parent (average or maximum) | Wider parents mean more components to coordinate at one assembly |
| Part count | Number of distinct leaf items | Drives supplier count and procurement workload |
| Total usage | Total number of component instances per finished unit (quantities summed) | Drives assembly labor and handling |
| Commonality | Share of items used by multiple parents | Drives pooling and standardization |
| Fan-out and fan-in | Number of children per parent, and number of parents per child | Fan-in indicates reuse and change-impact reach |

A simple measure of the total number of parts in a hierarchy with a uniform branching factor $b$ and depth $d$ is:

$$N_{items}=\sum_{i=0}^{d} b^{i}=\frac{b^{d+1}-1}{b-1}\qquad (b>1)$$

Real BOMs are not uniform, so this expression is only a stylized guide to how quickly the item count grows with depth and breadth. For $b=5$ and $d=3$, $N_{items} = (5^4 - 1)/4 = 156$ item records. Increasing the depth to $d=4$ gives $(5^5 - 1)/4 = 781$.

#### Where Depth Comes From

Depth arises from four sources:

1. **Physical sub-assembly.** Parts are assembled into sub-assemblies, which are assembled into assemblies, and so on.
2. **Sourcing decisions.** Each point at which an item changes hands between organizations is usually an item with its own record, receipt, and price.
3. **Process stages.** Items that pass through distinct processing stages (cut, coat, machine) may be represented as separate items for each stage when they are stocked or outsourced between stages.
4. **Planning and control choices.** Phantom assemblies, kits, and stock points are added or removed to support planning.

#### Effects of Depth on Supply Chain Performance

| Aspect | Deeper BOM | Flatter BOM |
| --- | --- | --- |
| Cumulative lead time | Can increase, because lead times are cumulated along the longest path | Can decrease if intermediate stages are merged |
| Stock points | More potential stock points, more inventory buffering | Fewer stock points |
| Planning transactions | More item records, orders, and transactions | Fewer records and orders |
| Flexibility | More intermediate items that can be pooled across products | Less intermediate pooling |
| Visibility and control | Finer control over sub-assembly status | Less granular visibility |
| Outsourcing granularity | Easier to outsource individual stages | Outsourcing at product or module level |
| Change impact | Changes may be isolated within a sub-assembly | Changes may touch the product directly |
| Costing detail | More detailed cost roll-up | Simpler cost roll-up |

A deeper BOM is not inherently worse. Intermediate items create places where inventory can be held generically and differentiated later, which supports postponement. A flatter BOM reduces overhead but removes intermediate decoupling points. The right depth depends on what each level contributes in control, flexibility, and sourcing structure.

### Cumulative Lead Time Along the BOM

The **cumulative lead time** of a finished product is the length of the longest path through the BOM, summing lead times of each level, when no inventory is held at intermediate levels. For a path of items $i = 1, \dots, k$ with individual lead times $\ell_i$:

$$L_{cum}=\max_{\text{paths}} \sum_{i \in \text{path}} \ell_i$$

When some intermediate items are stocked, the effective lead time seen from a given point is the longest path *from the nearest stocked items downward*, which is the principle behind decoupling-point placement.

**Example**

The drill's controller module has the following structure and lead times.

| Item | Level | Lead time (weeks) |
| --- | --- | --- |
| DRILL-100 (final assembly) | 0 | 1 |
| CTRL-PCBA (controller assembly) | 1 | 2 |
| PCB-BARE (bare circuit board) | 2 | 3 |
| MCU (microcontroller) | 2 | 14 |
| CONN (connector) | 2 | 4 |
| Silicon wafer supply to MCU maker | 3 | 10 (inside the MCU lead time of 14) |

The longest path to the finished drill runs through the microcontroller: $1 + 2 + 14 = 17$ weeks. The bare board path gives $1 + 2 + 3 = 6$ weeks and the connector path $1 + 2 + 4 = 7$ weeks. The microcontroller is the critical path item, so it drives cumulative lead time and is the natural candidate for stocking, for alternate sourcing, or for design changes that allow substitution. If the microcontroller is stocked with a 4-week safety coverage and replenishment is handled separately, the lead time customers experience from the final assembly point drops to the next longest path, which is 7 weeks via the connector. The values are illustrative.

### Structure Types

#### Hierarchical (Tree) Structure by Function

Items grouped by function (power, motion, control, enclosure). This suits design, requirements traceability, and modular sourcing.

#### Structure by Build Sequence

Items grouped by sub-assembly built at each station or cell. This suits kitting, line-side delivery, and routing.

#### Modular BOM

A modular BOM organizes the product into **modules** (options and sub-assemblies) with defined interfaces, plus a small number of **common** items. It is the BOM expression of a modular product architecture, and it enables planning at the module level instead of at the level of every finished configuration.

#### Planning BOM (Pseudo-BOM) and Super BOM

A planning BOM expresses a product family in percentages of option usage, for master scheduling. A **super BOM** (or 150 percent BOM) includes all options with selection rules, so a specific order can be configured by picking valid options.

**Example**

A family has 3 motor options, 2 battery interfaces, 4 chuck sizes, and 2 housing colors. The configuration count and part count are:

$$N_{config}=3\times 2\times 4\times 2=48\qquad N_{option\ parts}=3+2+4+2=11$$

A BOM for each of the 48 configurations would hold 48 separate structures, each repeating the common items. A modular or super BOM holds one structure with 11 option items plus the common items, and a rule set. Forecasting in a planning BOM is done at the option level. For example, if 40 percent of orders take motor option A, the planner forecasts option A demand as 40 percent of the family forecast, with forecast error that is lower than at the level of individual end configurations. The figures are illustrative.

```mermaid
flowchart TD
    A[Finished product family] --> B[Common core: housing, controller, battery interface]
    A --> C{Option group: motor}
    A --> D{Option group: chuck}
    A --> E{Option group: housing color}
    C --> C1[Motor S]
    C --> C2[Motor M]
    C --> C3[Motor L]
    D --> D1[Chuck 8]
    D --> D2[Chuck 10]
    D --> D3[Chuck 13]
    D --> D4[Chuck 16]
    E --> E1[Color black]
    E --> E2[Color yellow]
    B --> F[Planned at module level]
    C --> F
    D --> F
    E --> F
```

#### Phantom Assemblies

A phantom assembly exists in the BOM for logical grouping or engineering convenience but is never stocked or ordered as a unit. During planning, the system treats the phantom's components as direct children of the phantom's parent. Phantoms reduce transaction overhead and keep the planning depth shallow while preserving a logical engineering structure.

#### Kit BOMs

A kit is a set of items sold, shipped, or issued together. It may be a stocked kit with its own record or a virtual kit exploded at order time. Kits are common in service parts, packaging, and line-side delivery.

### Tier Structure and the BOM

The BOM and the supplier tier structure describe the same product from two angles. The BOM shows which items are inside which assemblies. The tier structure shows which organization makes each item and who buys from whom.

| BOM position | Typical tier relationship |
| --- | --- |
| Level 0 (finished product) | OEM final assembly |
| Level 1 module items (bought as modules) | Tier-1 module or system supplier |
| Level 2 components inside bought modules | Tier-2 component suppliers (invisible in the OEM's own BOM if the module is a black box) |
| Level 3 materials and sub-components | Tier-3 and below |

**Key insight:** a BOM that lists a module as a single purchased item hides the module's internal structure from the OEM. This makes planning and purchasing simple and removes sub-tier visibility. A BOM that lists all components inside the module (a *transparent* or *exploded* BOM) gives visibility into sub-tier parts and risks but increases the OEM's coordination load and the size of its item master.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" height="460" role="img">
<rect width="780" height="460" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">BOM Levels Mapped to Supplier Tiers (svg_diagram)</text>
<text x="20" y="84" font-family="Arial, sans-serif" font-size="12" fill="#333333">Level 0</text>
<text x="20" y="184" font-family="Arial, sans-serif" font-size="12" fill="#333333">Level 1</text>
<text x="20" y="284" font-family="Arial, sans-serif" font-size="12" fill="#333333">Level 2</text>
<text x="20" y="374" font-family="Arial, sans-serif" font-size="12" fill="#333333">Level 3</text>
<text x="700" y="84" font-family="Arial, sans-serif" font-size="11" fill="#333333">OEM</text>
<text x="700" y="184" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tier-1</text>
<text x="700" y="284" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tier-2</text>
<text x="700" y="374" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tier-3</text>
<rect x="260" y="56" width="200" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="360" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DRILL-100 (finished)</text>
<rect x="90" y="150" width="150" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="165" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CTRL-PCBA</text>
<text x="165" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">bought module</text>
<rect x="285" y="150" width="150" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">GEARBOX-ASM</text>
<text x="360" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">bought module</text>
<rect x="480" y="150" width="150" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="555" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MOTOR-ASM</text>
<text x="555" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">made in-house</text>
<rect x="60" y="250" width="100" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="110" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MCU</text>
<rect x="170" y="250" width="100" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="220" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PCB-BARE</text>
<rect x="310" y="250" width="100" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Gear set</text>
<rect x="480" y="250" width="100" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="530" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rotor</text>
<rect x="590" y="250" width="100" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="640" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stator</text>
<rect x="60" y="340" width="210" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="165" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Wafers, laminate, copper foil</text>
<rect x="310" y="340" width="100" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="360" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Steel, resin</text>
<rect x="480" y="340" width="210" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="585" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Magnets, copper wire, steel</text>
<line x1="165" y1="147" x2="320" y2="109" stroke="#444444" stroke-width="1.4" marker-end="url(#arrbom)" />
<line x1="360" y1="147" x2="360" y2="109" stroke="#444444" stroke-width="1.4" marker-end="url(#arrbom)" />
<line x1="555" y1="147" x2="400" y2="109" stroke="#444444" stroke-width="1.4" marker-end="url(#arrbom)" />
<line x1="110" y1="247" x2="145" y2="209" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="220" y1="247" x2="185" y2="209" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="360" y1="247" x2="360" y2="209" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="530" y1="247" x2="545" y2="209" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="640" y1="247" x2="575" y2="209" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="165" y1="337" x2="140" y2="303" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="360" y1="337" x2="360" y2="303" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<line x1="585" y1="337" x2="560" y2="303" stroke="#444444" stroke-width="1.3" marker-end="url(#arrbom)" />
<text x="390" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Level-1 modules are bought, so the OEM's BOM may not list the Tier-2 and Tier-3 items beneath them.</text>
<text x="390" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arrows show the flow of parts and modules toward the finished product.</text>
</svg>

#### Depth as a Sourcing Design Variable

| Sourcing choice | BOM effect |
| --- | --- |
| Buy a module instead of its parts | BOM becomes shallower and narrower for the OEM, and depth moves to the supplier |
| Buy parts and assemble in-house | BOM becomes deeper at the OEM, with more purchased leaf items |
| Directed buy of a sub-tier part | OEM BOM may carry the Tier-2 part (and resell it to the Tier-1) for price or supply control |
| Outsource individual process stages | Each stage may require its own item and BOM level (for example, bare casting, machined casting, finished casting) |

### Planning Mechanics: Explosion, Netting, and Low-Level Codes

Material requirements planning (MRP) uses the BOM to convert demand for finished products into time-phased requirements for components. The process, called **BOM explosion**, runs level by level:

1. Compute gross requirements for the parent from the master schedule.
2. Net against on-hand inventory and scheduled receipts to obtain net requirements.
3. Offset by the lead time to find the order release date.
4. Multiply by the usage quantity to get gross requirements for each child.
5. Repeat for the next level.

For an item $j$ with parents $p \in P(j)$, usage quantity $q_{pj}$, and planned order releases $R_p(t)$ at the parent, the gross requirement at time $t$ is:

$$G_j(t)=\sum_{p\in P(j)} q_{pj}\,R_p(t)+D_j^{ind}(t)$$

where $D_j^{ind}(t)$ is independent demand (for example, spare parts sales). The net requirement is:

$$N_j(t)=\max\!\big(0,\;G_j(t)-OH_j(t)-SR_j(t)\big)$$

with $OH_j$ projected on-hand inventory and $SR_j$ scheduled receipts.

The **low-level code** of an item is the deepest level at which it appears in any BOM. MRP processes items in order of increasing low-level code so that all parent requirements are known before a child is netted. An item used at level 1 in one product and level 3 in another has low-level code 3.

**Example**

Plan the requirements for BATT-IF and SCREW-M3 for a week with a planned release of 500 drills. The housing assembly uses 8 screws, and screws are also used directly in the finished drill at 4 per unit. On hand is 2,000 screws, with scheduled receipts of 1,500. The screw appears at level 1 (in DRILL-100) and level 2 (in HOUSING-ASM), so its low-level code is 2.

$$G_{screw}=8\times 500+4\times 500=6000$$



$$N_{screw}=\max(0,\,6000-2000-1500)=2500$$

The planner must order 2,500 screws, offset by the supplier lead time. Because the screw appears at two levels with different timing (housing is built before final assembly), a real MRP run phases these two requirements at different dates. The simplified calculation above treats them as simultaneous and is illustrative only.

#### Effect of Phantoms on Planning

If HOUSING-ASM is defined as a phantom, MRP passes its components directly to DRILL-100's requirements, with no separate order for the housing assembly. This removes one level of planned orders and one stock point. It is appropriate when the sub-assembly is built and consumed in the same flow and never held.

### Quantifying BOM Structure

#### Structural Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Maximum depth | Highest number of levels in any path | Overall structural depth |
| Average depth of leaf items | Mean level of leaf items | Typical depth |
| Number of unique items | Count of distinct item numbers | Item master size and complexity |
| Total usage count | Sum of quantities of all leaf items per finished unit | Assembly effort |
| Average fan-out | Mean children per parent | Breadth |
| Average fan-in (reuse) | Mean parents per item | Commonality and change impact |
| Share of purchased modules | Value share bought as complete modules | Outsourcing depth |
| Cumulative lead time | Longest path lead time | Responsiveness |
| Number of stock points | Count of levels or items held in inventory | Inventory structure |
| Phantom share | Share of assemblies defined as phantom | Planning overhead |

#### Structural Complexity Index

A simple index combines the number of unique items $N$, the number of parent-child links $E$, and the maximum depth $d$:

$$SCI=\frac{E}{N}\cdot d$$

This index is not a standard from a specific source, and the choice of formula is a design decision for the organization. It is useful only for comparing alternative structures of similar products on a consistent basis.

#### Degree of Commonality Index

Using Collier's definition, for $d_c$ distinct components and $\phi_i$ parents using component $i$:

$$DCI=\frac{\sum_{i=1}^{d_c}\phi_i}{d_c}$$

A value of 1 means no sharing, and higher values mean more reuse. Definitions of commonality indices vary in the literature.

### Worked Computation

**Example**

The script builds a small multi-level BOM as a dictionary, then computes the maximum depth, unique item count, low-level codes, cumulative lead time, the DCI, and the MRP net requirement for a screw item.

```python
from collections import defaultdict

# parent -> list of (child, qty)
bom = {
    "DRILL": [("MOTOR", 1), ("CTRL", 1), ("HSG", 1), ("SCREW", 4)],
    "MOTOR": [("ROTOR", 1), ("STATOR", 1), ("BRG", 2)],
    "CTRL":  [("PCB", 1), ("MCU", 1), ("CONN", 1)],
    "HSG":   [("HSG_L", 1), ("HSG_R", 1), ("SCREW", 8)],
}
lead = {"DRILL": 1, "MOTOR": 2, "CTRL": 2, "HSG": 1, "ROTOR": 3, "STATOR": 3,
        "BRG": 2, "PCB": 3, "MCU": 14, "CONN": 4, "HSG_L": 2, "HSG_R": 2, "SCREW": 1}

items = set(bom) | {c for kids in bom.values() for c, _ in kids}

def depth(item):
    if item not in bom:
        return 0
    return 1 + max(depth(c) for c, _ in bom[item])

def cum_lead(item):
    if item not in bom:
        return lead[item]
    return lead[item] + max(cum_lead(c) for c, _ in bom[item])

# Low-level codes: deepest level at which each item appears
llc = defaultdict(int)
def walk(item, level):
    llc[item] = max(llc[item], level)
    for c, _ in bom.get(item, []):
        walk(c, level + 1)
walk("DRILL", 0)

# Degree of commonality
parents_count = defaultdict(int)
for p, kids in bom.items():
    for c, _ in kids:
        parents_count[c] += 1
dci = sum(parents_count.values()) / len(parents_count)

print("Max depth:", depth("DRILL"))
print("Unique items:", len(items))
print("Cumulative lead time (weeks):", cum_lead("DRILL"))
print("Low-level code SCREW:", llc["SCREW"])
print(f"DCI: {dci:.3f}")

# MRP net requirement for SCREW
release = 500
gross = 4 * release + 8 * release
on_hand, receipts = 2000, 1500
net = max(0, gross - on_hand - receipts)
print("SCREW gross:", gross, "net:", net)
```

**Output**



```
Max depth: 2
Unique items: 14
Cumulative lead time (weeks): 17
Low-level code SCREW: 2
DCI: 1.077
SCREW gross: 6000 net: 2500
```

The depth is 2 because the longest chain is DRILL, then a sub-assembly, then a leaf. The cumulative lead time of 17 weeks follows the path DRILL (1), CTRL (2), MCU (14). The DCI of about 1.08 shows that only the screw is shared across parents in this small example. The data are illustrative, and real BOMs contain many more levels, items, and shared parts.

### Engineering Changes and Where-Used

The BOM structure determines how far an engineering change propagates. A change to a component with high fan-in (used in many parents) affects many assemblies, and a where-used analysis identifies them.

| Practice | Purpose |
| --- | --- |
| Where-used analysis before change | Identify every parent and every product affected |
| Effectivity control (date, serial, lot) | Make the change take effect at the right point in production |
| Revision control on items and BOM lines | Keep an auditable record of what was valid when |
| Change classification (form, fit, function affected or not) | Decide approval route and supplier notification |
| Supplier notification and flow-down | Ensure Tier-1 and lower tiers act on changes that touch their items |
| Use-up or scrap decision for existing stock | Control the cost of obsolescence |

High fan-in is valuable for pooling and purchasing leverage, but it increases the number of products touched by one change and by one supply disruption. The same property that creates commonality benefits creates concentrated exposure.

### Structure Design Principles

| Principle | Rationale |
| --- | --- |
| Align BOM levels with real sourcing and stocking boundaries | Each level should correspond to something that is bought, built, stocked, or controlled |
| Avoid levels that exist only for historical reasons | Superfluous levels add transactions and lead-time padding |
| Use phantoms for logical groupings that are not stocked | Keeps planning depth shallow |
| Place stock points at the decoupling levels | Supports postponement and shortens customer lead time |
| Use modular BOMs for products with many options | Reduces BOM count and forecast error |
| Keep the module as a single BOM line when sub-tier visibility is not needed | Reduces item master size and coordination load |
| Expose sub-tier items for critical or single-source parts | Supports risk monitoring and alternate planning |
| Keep EBOM and MBOM linked with controlled transformation rules | Avoids divergence and errors |
| Standardize naming, numbering, and revision rules | Supports data quality and integration |
| Use consistent units of measure and quantity rules | Avoids netting and costing errors |

### Data Quality and Governance

BOM accuracy is a precondition for reliable planning. A commonly cited target in planning practice is very high BOM accuracy (often quoted at 98 percent or higher), but the appropriate threshold depends on the industry and the criticality of items, and should be defined internally.

| Common data defect | Consequence | Control |
| --- | --- | --- |
| Missing component | Shortage at assembly, wrong cost | Design-to-BOM completeness check, first-build verification |
| Wrong quantity per | Over or under purchase | Audit against physical builds, backflush variance analysis |
| Stale revision | Wrong part built or bought | Revision control, effectivity management |
| Duplicate item numbers for the same part | Fragmented demand and inventory | Item master governance, duplicate detection |
| Incorrect make/buy flag | Wrong planning behavior | Sourcing review at design release |
| Wrong lead time | Orders released too late or too early | Supplier lead-time feedback and periodic reviews |
| Mismatch between EBOM and MBOM | Production builds a different product from the design | Controlled EBOM-to-MBOM process and reconciliation reports |
| Phantom misuse | Items held in stock that planning assumes are not | Clear phantom policy and audits |
| Orphan items | Items in the master but in no BOM | Periodic cleanup |

| Governance element | Purpose |
| --- | --- |
| BOM ownership by type | Clear accountability for EBOM, MBOM, SBOM, and costing BOM |
| Change control board | Approves changes and evaluates cross-BOM impact |
| Item master governance | Controls creation, naming, classification, and retirement of items |
| PLM-ERP integration rules | Defines what flows from design to operations and when |
| Periodic BOM audit | Compares recorded BOM with physical product and supplier data |
| Supplier data exchange | Obtains sub-tier and lifecycle information for critical items |

### Risks and Failure Modes

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Excess depth | Redundant levels add lead time padding, orders, and stock points | Review each level against its sourcing, stocking, or control purpose |
| Excess flatness | Removing intermediate items eliminates decoupling and pooling | Keep levels where generic stock supports postponement |
| Hidden sub-tier risk | Modules appear as single lines, so Tier-2 failures surface late | Sub-tier disclosure, supplier mapping, exposure of critical items |
| Over-exposed BOM | Transparent BOM inflates item master and coordination load | Expose sub-tier items selectively for critical parts |
| Configuration explosion | Separate BOM per variant multiplies maintenance | Modular or super BOM with option rules |
| Stale or inconsistent BOMs | Planning and purchasing use wrong data | Governance, audits, revision and effectivity control |
| Cumulative lead time creep | Long-lead leaf items drive total lead time unnoticed | Critical-path analysis, stocking and alternate strategies for long-lead items |
| High fan-in disruption | One shared part shortage stops many products | Second source, buffer stock, design-for-substitution |
| Planning distortion from phantoms | Phantoms hide real stock or timing | Phantom policy and verification |
| Cost roll-up errors | Wrong structure or quantities distort standard cost | Costing BOM review and reconciliation |

Industry-wide component shortages since 2020 are often cited as an example of how a long-lead, high-fan-in leaf item deep in the BOM can disrupt many finished products at once. The experience varied by company, so such cases should be verified against primary sources.

### Practical Guidelines

- Map each BOM level to a real boundary: a purchase, a build, a stock point, or a control point. Remove levels that serve none of these.
- Keep the BOM deep enough to hold generic stock where postponement needs it, and shallow enough to avoid lead-time padding and transaction overhead.
- Use modular or super BOMs where option counts are large, and plan at the module level.
- Use phantoms for non-stocked groupings so that planning sees the true structure.
- Run a critical-path lead-time analysis on the BOM and give special treatment (stock, alternates, early orders) to the longest-lead items.
- Run a where-used analysis before any change to a high fan-in item, and apply effectivity control.
- Decide module opacity deliberately. Show sub-tier items for safety-critical, single-source, or long-lead components, and keep other modules as single lines.
- Maintain linked EBOM and MBOM with clear transformation rules, and reconcile them regularly.
- Set a BOM accuracy target, measure it, and audit against physical builds.
- Review the structure when sourcing strategy, product architecture, or supplier base changes.

**Key Points**

- A BOM is a directed, hierarchical structure of parent-child relationships with quantities, and depth is the number of levels from finished product to leaf items.
- Structure and depth are design and sourcing decisions. Buying a module flattens the OEM's BOM and moves depth to the supplier, while buying parts deepens it.
- Different BOM types (EBOM, MBOM, planning, service, configurable) serve different functions and need controlled links.
- Cumulative lead time is the longest path through the BOM, so a single long-lead leaf item can set the lead time of the whole product.
- Modular and super BOMs control variant explosion and allow planning at the option level, which reduces forecast error.
- Phantoms and kits reduce planning overhead without removing logical structure.
- MRP explosion and low-level codes translate BOM structure into time-phased component requirements.
- High fan-in gives pooling and leverage, and it also concentrates change impact and supply risk.
- BOM accuracy and governance are preconditions for reliable planning, costing, and supplier coordination.

**Conclusion**

Bill of materials structure and depth translate product architecture and sourcing strategy into the data that drives planning, purchasing, costing, and supplier coordination. Each level should correspond to a real sourcing, stocking, or control boundary, because redundant levels add lead time and overhead while missing levels remove decoupling points and sub-tier visibility. Modular and configurable structures contain variety, phantoms keep planning shallow, and critical-path and where-used analyses expose lead-time and change-impact hot spots. Disciplined governance of BOM types, revisions, and data quality keeps the structure a reliable foundation for the supply chain interface.

**Related Topics**

- Platform and product family strategy
- Modularity and supplier responsibility
- Design for supply chain
- Material requirements planning (MRP) logic and lot sizing
- Customer order decoupling point and postponement strategy
- Engineering change management and configuration control
- Product lifecycle management (PLM) and ERP integration
- Supplier tier mapping and sub-tier visibility
- Variant management and configurable products
- Component obsolescence and lifecycle management