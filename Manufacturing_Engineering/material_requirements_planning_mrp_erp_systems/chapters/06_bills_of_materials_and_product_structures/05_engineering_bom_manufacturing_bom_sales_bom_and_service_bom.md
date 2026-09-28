## Engineering BOM, Manufacturing BOM, Sales BOM, and Service BOM


A **bill of materials (BOM)** is not a single artifact. As a product moves from design through production, sale, and after-sales support, each function needs a different **view** of the same product: what was *designed* (engineering), what must be *built* (manufacturing), what is *offered and priced* (sales), and what must be *maintained and repaired* (service). These views share a common lineage but differ in structure, granularity, item types, and governing rules. Managing the relationships, transformations, and synchronization between them is a central discipline of PLM/ERP integration and directly affects MRP accuracy, cost, quality, and customer satisfaction.

### 1. Core Concepts and Terminology

**Key Points**

- **BOM view**: a purpose-specific structure of a product, derived from or related to a common product definition.
- **eBOM (Engineering BOM)**: the design-intent structure created by product engineering, organized by function and design responsibility.
- **mBOM (Manufacturing BOM)**: the production-intent structure organized by how the product is built, sourced, and sequenced in the plant.
- **sBOM (Sales BOM)**: the customer-facing structure describing what can be quoted, configured, ordered, and priced.
- **Service BOM (also spare-parts BOM or aftermarket BOM)**: the structure of serviceable, replaceable, and consumable parts of a delivered product.
- **Single source of truth**: a governance principle whereby one authoritative system (typically PLM) owns the engineering definition, and downstream views are derived or linked.
- **BOM transformation (eBOM-to-mBOM conversion)**: restructuring design data into a manufacturable structure by adding process items, removing design-only items, and regrouping components.
- **As-designed, as-planned, as-built, as-maintained**: lifecycle states of the BOM, of which eBOM corresponds to as-designed, mBOM to as-planned, and the recorded serialized configuration to as-built and as-maintained.
- **Configuration management**: the discipline ensuring the product definition is consistent, traceable, and controlled across all views and revisions.

### 2. The BOM Lifecycle Across Views

```mermaid
flowchart LR
    R["Requirements and Concept"] --> E["Engineering BOM (as-designed)"]
    E -->|"Transform: add process items, regroup, plant-specific data"| M["Manufacturing BOM (as-planned)"]
    E -->|"Select and package for market"| S["Sales BOM (as-offered)"]
    M --> B["As-Built Record (serialized configuration)"]
    B --> V["Service BOM (as-maintained)"]
    E -->|"Identify serviceable parts"| V
    S -->|"Customer order"| M
    V -->|"Field feedback and failures"| E
```

The flow is not strictly linear. Field feedback from service and manufacturing yield problems from production return to engineering, closing the loop through engineering change control.

### 3. Engineering BOM (eBOM)

**Definition.** The eBOM captures the product as the design engineer conceives it. Its structure typically follows **functional decomposition** (systems, subsystems, assemblies, parts) and mirrors CAD assembly hierarchy.

**Characteristics**

| Attribute | Typical eBOM characteristic |
| --- | --- |
| Owner | Product engineering / R&D |
| System of record | PLM, CAD/PDM |
| Structure basis | Function and design responsibility |
| Item types | Designed parts, assemblies, drawings, specifications, software, documents |
| Quantities | Design quantities, often in engineering units |
| Detail | Full geometric and specification detail, including reference designators and find numbers |
| Revision control | Revision levels tied to drawings and engineering change orders |
| Plant/location awareness | Generally plant-neutral |
| Cost and lead time data | Usually absent or advisory |
| Process items (adhesives, packaging, fixtures, consumables) | Typically absent |

**What the eBOM includes**

- Structural and functional components.
- Design-specified alternates and approved substitutes (approved manufacturer/vendor lists may be attached).
- Reference designators, find numbers, and positional data (common in electronics and mechanical assemblies).
- Attached documents: CAD models, drawings, specifications, test requirements.
- Effectivity in engineering terms: revision, date, serial range, or unit number.

**What the eBOM commonly omits**

- Consumable and process materials (glue, solder, lubricants, packaging).
- Phantom or manufacturing-only subassemblies.
- Plant-specific sourcing and routing information.
- Scrap and yield factors.

**Example (electric kettle, eBOM excerpt)**

```plaintext
Level  Item         Description               Qty  Rev
0      KTL-100      Electric Kettle           1    C
.1     HSG-210      Housing Assembly          1    B
..2    HSG-211      Outer Shell               1    B
..2    HSG-212      Handle                    1    A
.1     HTR-300      Heating Element Assembly  1    D
..2    HTR-301      Element Coil              1    D
..2    HTR-302      Thermostat                1    C
.1     LID-400      Lid Assembly              1    A
.1     PCB-500      Control Board             1    B
```

### 4. Manufacturing BOM (mBOM)

**Definition.** The mBOM describes the product as it is **made**. It is organized around the sequence of assembly operations, stocking points, work centers, and sourcing decisions, and it is the structure MRP explodes.

**Characteristics**

| Attribute | Typical mBOM characteristic |
| --- | --- |
| Owner | Manufacturing engineering / production planning |
| System of record | ERP/MES (fed from PLM) |
| Structure basis | Build sequence, work-center flow, stocking points |
| Item types | Make and buy items, phantoms, packaging, consumables, tooling references |
| Quantities | Production units of measure, with scrap and yield factors |
| Detail | Operation-level assignment (component-to-operation) |
| Plant/location awareness | Plant-specific (plant BOM, alternates per site) |
| Cost and lead time data | Present: standard costs, lead times, lot sizes |
| Effectivity | Date, lot, or serial number effectivity for production |

**Typical eBOM-to-mBOM transformations**

1. **Add manufacturing-only items**: packaging, labels, adhesives, fasteners not shown in the design.
2. **Insert phantom or intermediate assemblies** to model sub-builds performed at a particular station or supplier.
3. **Regroup components** from functional groupings to build-sequence groupings.
4. **Remove design-only items**: documents, virtual assemblies, or items that exist only for CAD organization.
5. **Assign components to routing operations** (backflush point, issue point).
6. **Apply plant data**: alternates, sourcing rules, supplier assignments, storage locations.
7. **Add scrap, yield, and unit-of-measure conversions**.
8. **Model make-versus-buy boundaries** (for example, a design assembly purchased complete from a supplier becomes a single buy item, and its sub-components disappear from the mBOM).

**Example (same kettle, mBOM excerpt)**

```plaintext
Level  Item         Description                Type     Qty     Op   Scrap%
0      KTL-100      Electric Kettle            Make     1
.1     SUB-A10      Base Sub-Assembly          Phantom  1       10
..2    HTR-300      Heating Element Assembly   Buy      1       10   0
..2    PCB-500      Control Board              Buy      1       10   0.5
..2    SCR-020      Screw M3                   Buy      6       10   2
.1     HSG-210      Housing Assembly           Make     1       20
..2    HSG-211      Outer Shell                Buy      1       20   1
..2    HSG-212      Handle                     Buy      1       20   0
..2    ADH-900      Adhesive (process item)    Buy      0.005   20   5
.1     LID-400      Lid Assembly               Buy      1       30
.1     PKG-700      Retail Carton              Buy      1       40
.1     LBL-710      Product Label              Buy      1       40
```

Notice the differences from the eBOM: a phantom base sub-assembly was introduced, the heating-element assembly became a purchased item, process and packaging items were added, and every line is tied to an operation with a scrap factor.

**Quantity adjustment for scrap in the mBOM.** For a component with usage $Q$ and scrap rate $s$, the planned gross quantity is:

$$Q_{\text{planned}} = \frac{Q}{1 - s}$$

For the screw with $Q = 6$ and $s = 0.02$: $Q_{\text{planned}} = 6 / 0.98 \approx 6.12$.

### 5. Sales BOM (sBOM)

**Definition.** The sales BOM describes the product **as offered to customers**. It defines what can be quoted, configured, ordered, and priced, and it usually presents a simplified, market-oriented structure that hides internal manufacturing detail.

**Characteristics**

| Attribute | Typical sBOM characteristic |
| --- | --- |
| Owner | Product management / sales operations |
| System of record | ERP sales module, CPQ (configure-price-quote), product configurator |
| Structure basis | Customer-visible options, bundles, packages, and features |
| Item types | Sales items, options, kits, bundles, service and warranty items |
| Quantities | Sales units; often quantity-independent option selection |
| Detail | Marketing descriptions, prices, availability, compatibility rules |
| Cost and lead time data | Pricing conditions, list prices, discount structures, promised lead times |
| Relationship to manufacturing | Maps a sales configuration to an mBOM (or to a configuration model) |

**Common sBOM constructs**

- **Standard product with options**: a base model plus selectable add-ons (color, capacity, accessories).
- **Kit or bundle**: multiple sellable items grouped and priced together.
- **Configurable product**: a rule-driven model (features, options, constraints) that generates a specific BOM per order.
- **Package/promotion**: temporary bundle with special pricing.
- **Non-physical items**: extended warranties, installation services, software licenses.

**Sales-to-manufacturing mapping.** A sales order line for a configured product must resolve into a production BOM. Two common patterns:

1. **Pre-defined variants**: every sellable variant has its own item number and mBOM.
2. **Configure-to-order**: the configuration selections drive generation of a specific mBOM (or selection of BOM lines by rules) at order entry.

**Example (kettle sBOM)**

```plaintext
Sales Item: KTL-100-SET   "Kettle Gift Set"
  Component               Qty   Type
  KTL-100  Electric Kettle 1     Physical (manufactured item)
  MUG-050  Ceramic Mug     2     Physical (purchased for resale)
  WTY-2Y   2-Year Warranty 1     Service item (non-inventory)
```

In this bundle, the customer sees three lines and a single price; production sees only the kettle mBOM, while purchasing handles the mug as resale stock, and the warranty generates a service entitlement rather than a material requirement.

**Configuration rule example (illustrative).**

```plaintext
Feature: Color    Options: Black, White, Steel
Feature: Capacity Options: 1.0L, 1.7L
Rule: IF Capacity = 1.7L THEN Housing = HSG-210-L (large shell)
Rule: IF Color = Steel  THEN Capacity IN (1.7L)   -- steel option only in large size
```

Constraint rules like these prevent the sale of unbuildable configurations, and the resolved selections determine which mBOM components are exploded.

### 6. Service BOM

**Definition.** The service BOM describes the product **as maintained** after delivery. It identifies which parts a technician or customer can replace, repair, or order, and how they relate to the delivered configuration.

**Characteristics**

| Attribute | Typical service BOM characteristic |
| --- | --- |
| Owner | Aftermarket / customer service / field service engineering |
| System of record | Service management module, spare-parts catalog, PLM service structure |
| Structure basis | Serviceability: field-replaceable units (FRUs), repair kits, exploded diagrams |
| Item types | Spare parts, kits, consumables, tools, service procedures, superseded parts |
| Quantities | Quantity installed, recommended stock, replacement interval |
| Detail | Part numbers customers can order, illustrated parts lists, technical documentation |
| Lifecycle | Extends beyond production end of life (long-term parts availability obligations) |
| Relationship to as-built | Linked to serial-number-level installed configuration |

**What the service BOM commonly adds or changes**

- **Serviceable grouping**: parts grouped into replaceable modules rather than the production sub-assembly hierarchy.
- **Kits**: hardware kits, seal kits, maintenance kits combining items that are replaced together.
- **Supersession chains**: the mapping of an obsolete part to its replacement (Part A superseded by Part B, with interchangeability rules).
- **Non-production items**: consumables (filters, lubricants), special tools, and repair procedures.
- **Exclusions**: parts that are not serviceable (glued or welded components, single-use internal elements).
- **Reference to failure modes and maintenance intervals**.

**As-built and as-maintained configuration.** For serialized or high-value products (aircraft, medical devices, capital equipment), the service organization needs the **as-built configuration** of each unit and its subsequent maintenance history. A service BOM for a specific serial number is therefore an instance record:

$$\text{AsMaintained}(s, t) = \text{AsBuilt}(s) + \sum_{k:\, t_k \le t} \Delta_k$$

where $\Delta_k$ represents the $k$-th installed replacement, upgrade, or modification event applied to serial number $s$ at time $t_k$.

**Example (kettle service BOM)**

```plaintext
Serviceable Unit: KTL-100
  Spare Part   Description         Qty  Kit   Supersedes   Notes
  HTR-300      Heating Element     1    -     HTR-299      Field replaceable
  PCB-500      Control Board       1    -     PCB-490      Requires calibration
  LID-400      Lid Assembly        1    -     -            Customer-replaceable
  SVC-KIT-01   Seal and Gasket Kit 1    Yes   -            Contains GSK-11, GSK-12
  HSG-210      Housing Assembly    -    -     -            Not serviceable (glued)
```

### 7. Comparison of the Four BOMs

| Dimension | Engineering BOM | Manufacturing BOM | Sales BOM | Service BOM |
| --- | --- | --- | --- | --- |
| **Purpose** | Define design intent | Define how to build | Define what to sell | Define what to maintain |
| **Lifecycle stage** | As-designed | As-planned / as-built | As-offered | As-maintained |
| **Primary owner** | Product engineering | Manufacturing engineering | Product management / sales | Service / aftermarket |
| **Typical system** | PLM / CAD | ERP / MES | ERP sales / CPQ | Service module / spare parts |
| **Structure basis** | Function | Build sequence | Customer options | Serviceability |
| **Plant-specific** | No | Yes | Sometimes | Sometimes |
| **Process items** | No | Yes | No | Sometimes (consumables) |
| **Phantoms** | No | Yes | No | No |
| **Costing data** | Rarely | Yes | Prices, not costs | Service prices, cost of repair |
| **Consumed by MRP** | No | **Yes** | Indirectly (through order) | Indirectly (spare-parts planning) |
| **Change trigger** | Design change (ECO) | Process or sourcing change | Product offering change | Field failure, supersession |
| **Effectivity basis** | Revision / date | Date / lot / serial | Date / market | Serial / installed base |

```mermaid
flowchart TD
    subgraph PLM["PLM Domain"]
        EB["eBOM: functional structure"]
        SB["Service structure: serviceable parts"]
    end
    subgraph ERP["ERP Domain"]
        MB["mBOM: build structure, plant data"]
        SLB["sBOM: options, bundles, prices"]
    end
    EB -->|"Release and transform"| MB
    EB -->|"Derive"| SB
    EB -->|"Select for market"| SLB
    SLB -->|"Order configuration resolves to"| MB
    MB -->|"As-built serial record"| SB
    SB -.->|"Feedback"| EB
```

### 8. Synchronization and Governance

Because the four views must remain consistent, organizations implement explicit governance:

**Release and transfer patterns**

1. **PLM as master for eBOM, ERP as master for mBOM.** The eBOM is released from PLM to ERP through an integration; ERP or a manufacturing-engineering tool then restructures it into the mBOM. This is the most common pattern.
2. **Single BOM with multiple views.** One structure carries attributes that allow filtering into views. This reduces duplication but requires disciplined attribute management (support varies by PLM/ERP platform).
3. **Parallel BOMs with linked change control.** Separate structures are maintained, with change orders linking the affected items in each.

**Change propagation**

An engineering change order affecting a component should generate impact actions across views:

| View | Typical impact of an ECO |
| --- | --- |
| eBOM | Revision of the changed item and its parent assemblies |
| mBOM | Update of components, routing operations, effectivity, and stock disposition (use-up versus scrap) |
| sBOM | Update of options, descriptions, or pricing if customer-visible |
| Service BOM | Add supersession record, update kit contents, notify parts catalog |

**Comparison and reconciliation.** A **BOM comparison** report checks for discrepancies between the eBOM and mBOM (missing items, quantity mismatches, revision differences), flagging unintended divergence versus intentional transformation.

**Simple reconciliation logic (Python)**

```python
ebom = {"HSG-211": 1, "HSG-212": 1, "HTR-301": 1, "HTR-302": 1, "PCB-500": 1}
mbom = {"HSG-211": 1, "HSG-212": 1, "HTR-300": 1, "PCB-500": 1, "ADH-900": 0.005}

# Items expected only in mBOM (process items) can be whitelisted
mbom_only_allowed = {"ADH-900", "PKG-700", "LBL-710"}

missing_in_mbom = {i for i in ebom if i not in mbom}
extra_in_mbom = {i for i in mbom if i not in ebom and i not in mbom_only_allowed}
qty_mismatch = {i: (ebom[i], mbom[i]) for i in ebom
                if i in mbom and ebom[i] != mbom[i]}

print("Missing in mBOM :", sorted(missing_in_mbom))
print("Unexpected extra:", sorted(extra_in_mbom))
print("Qty mismatches  :", qty_mismatch)
```

**Output**

```plaintext
Missing in mBOM : ['HTR-301', 'HTR-302']
Unexpected extra: ['HTR-300']
Qty mismatches  : {}
```

The result flags that HTR-301 and HTR-302 are absent while HTR-300 appears. This is an expected transformation if the heating element assembly became a purchased item; a real comparison tool would consult transformation rules (for example, a make-to-buy mapping) to classify this as intentional rather than an error.

### 9. Data Model Considerations

A representative relational design separates the BOM header by type and view while sharing the item master:

```sql
CREATE TABLE bom_header (
    bom_id        BIGINT PRIMARY KEY,
    item_id       VARCHAR(30) NOT NULL,
    bom_type      VARCHAR(10) NOT NULL,   -- 'ENG', 'MFG', 'SALES', 'SERVICE'
    plant_id      VARCHAR(10),            -- NULL for plant-neutral (eBOM)
    alt_bom       VARCHAR(4) DEFAULT '1',
    revision      VARCHAR(10),
    status        VARCHAR(12),            -- DRAFT, RELEASED, OBSOLETE
    eff_from      DATE,
    eff_to        DATE,
    source_bom_id BIGINT REFERENCES bom_header(bom_id)  -- lineage: mBOM derived from eBOM
);

CREATE TABLE bom_line (
    bom_id        BIGINT REFERENCES bom_header(bom_id),
    line_no       INT,
    component_id  VARCHAR(30) NOT NULL,
    qty_per       NUMERIC(14,5) NOT NULL,
    uom           VARCHAR(6),
    line_type     VARCHAR(12),            -- STOCK, PHANTOM, DOCUMENT, NON_STOCK
    operation_no  INT,                    -- mBOM: consuming operation
    scrap_pct     NUMERIC(5,2) DEFAULT 0, -- mBOM
    find_number   VARCHAR(10),            -- eBOM
    ref_designator VARCHAR(60),           -- eBOM
    kit_flag      BOOLEAN DEFAULT FALSE,  -- service/sales bundles
    supersedes_id VARCHAR(30),            -- service: supersession
    PRIMARY KEY (bom_id, line_no)
);
```

The `source_bom_id` field records lineage, which enables automated comparison, impact analysis, and audit of how each derived BOM relates to its source.

### 10. Impact on MRP and ERP Processing

- **MRP explodes the mBOM.** Netting, lot sizing, and lead-time offsetting use manufacturing structure, plant data, and scrap factors. An inaccurate mBOM produces incorrect requirements even if the eBOM is perfect.
- **Low-level codes** are computed on the mBOM (including phantoms handled as blow-through), not on the eBOM.
- **Sales BOM drives order-driven demand.** In configure-to-order and assemble-to-order environments, sales orders resolve to specific mBOM components, and planning bills (percentage or modular BOMs) forecast option mix.
- **Service BOM drives spare-parts demand.** Service parts planning uses installed-base data, failure rates, and supersession logic. It often runs on a separate planning stream or a distinct plant/location from production MRP (organization dependent).
- **Costing.** Standard cost roll-ups use the mBOM (plus routing), while service pricing uses the service BOM.
- **Traceability.** Where-used and pegging (from prior topics) function on the mBOM and the as-built records, while recall and engineering change analysis may need to cross views.

### 11. Practical Scenario: Manufacturer of Industrial Pumps

**Situation.** A pump manufacturer designs a centrifugal pump family with several motor and seal options, produces in two plants, sells configured pumps and service contracts, and supports an installed base for 15 years.

| Step | Activity | BOM view |
| --- | --- | --- |
| 1 | Engineering designs pump PMP-200 with housing, impeller, shaft, seal, and motor | eBOM in PLM |
| 2 | Manufacturing engineering restructures it for Plant A: the motor/coupling becomes a purchased sub-assembly, machining operations are attached, gaskets and packaging are added | mBOM (Plant A) |
| 3 | Plant B has a different supplier for the seal, so an alternate mBOM is created | mBOM (Plant B, alternate) |
| 4 | Product management defines options: motor power (1.5 kW, 3 kW), seal type (standard, chemical-resistant), and bundles a 3-year maintenance contract | sBOM / configuration model |
| 5 | A customer orders PMP-200 with 3 kW motor and chemical seal; the configuration resolves to a specific mBOM and the serial number receives an as-built record | sBOM to mBOM to as-built |
| 6 | Field service replaces the seal after 18 months using a seal kit; the installed-base record for that serial number is updated | Service BOM, as-maintained |
| 7 | Analysis of seal failures leads engineering to release a revised seal; the ECO cascades: new eBOM revision, updated mBOM effectivity, supersession record in the service BOM, and updated options in the sBOM | All four views |

**Conclusion.** The same physical product is represented four ways, each optimized for its consumer. Value comes from disciplined transformation rules and change propagation rather than from forcing a single structure to serve every purpose.

### 12. Common Pitfalls

- **Using the eBOM directly in MRP**, leading to missing process items, incorrect stocking levels, and design-only lines being planned.
- **Divergence without traceability**: mBOM edited manually with no link to the source eBOM, causing silent drift.
- **Delayed change propagation**: an ECO applied to the eBOM but not to the mBOM, producing builds with obsolete components.
- **Sales configurations that cannot be built**: missing or incomplete constraint rules.
- **Service BOM built from the mBOM alone**, exposing non-serviceable sub-assemblies or omitting kits, consumables, and supersession chains.
- **Ignoring as-built records** for serialized products, making warranty, recall, and service planning unreliable.
- **Duplicated master data** across systems without a defined owner, producing conflicting revisions.
- **Effectivity mismatches** between views (for example, eBOM revision effective by date but mBOM by serial number).
- **Plant-neutral assumptions** in the eBOM leaking into plant-specific sourcing decisions.

**Validation checklist**

1. Every released eBOM revision has a corresponding mBOM update or documented "no manufacturing impact" decision.
2. Every sellable configuration resolves to a complete, buildable mBOM.
3. Every serviceable part in the service BOM traces to an item that exists in the eBOM/mBOM lineage or is a documented service-only item.
4. Supersession chains are acyclic and terminate in an active part.
5. As-built records exist for every serialized shipped unit.

**Key Points**

- The eBOM captures design intent by function; the mBOM captures build intent by sequence, plant, and sourcing; the sBOM captures the market offering; the service BOM captures maintainable structure over the product's life.
- MRP operates on the mBOM; the other views influence planning through order resolution (sBOM) and spare-parts planning (service BOM).
- eBOM-to-mBOM transformation adds process items and phantoms, removes design-only lines, regroups by build sequence, and adds scrap, yield, and operation assignments.
- Governance, lineage, comparison tools, and change propagation keep the four views consistent.
- Serialized as-built and as-maintained records connect production, sales, and service into one traceable configuration history.

**Related Topics**

- BOM Change Control and Engineering Change Orders
- PLM-to-ERP Integration and BOM Synchronization
- Configurable Products, Variant BOMs, and Product Configurators
- Planning Bills, Modular BOMs, and Super Bills
- Phantom Assemblies and Blow-Through Logic
- BOM Effectivity and Revision Management
- As-Built and As-Maintained Configuration Management
- Spare Parts Planning and Supersession Management
- Costed BOMs and Standard Cost Roll-Up
- Multi-Plant and Alternate BOM Strategies