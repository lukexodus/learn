## Brand Owner, ODM and EMS Structures


### Definition and Scope

Electronics supply chains are organized around a division of labor between the companies that **own the product and the customer relationship** and the companies that **design, source, and build it**. Three archetypes define this structure:

- **Brand Owner (also called OEM in consumer electronics usage, or brand company):** the company whose name is on the product and which owns the customer relationship, marketing, distribution, warranty obligations, and usually the product definition and core intellectual property. Examples of the category include smartphone, PC, networking, appliance, and wearable brands.
- **Original Design Manufacturer (ODM):** a company that **designs and manufactures** a product that a brand owner then sells under its own name (or that is sold under multiple brands). The ODM contributes engineering, sourcing, and manufacturing, and often owns the underlying platform design.
- **Electronics Manufacturing Services (EMS) provider (also called contract manufacturer, CM):** a company that **builds products to the customer's design** (build-to-print or build-to-specification), providing printed circuit board assembly (PCBA), box build, test, logistics, and sometimes limited design and supply chain services.

Related terms:

- **OEM (terminology caution):** in aerospace and automotive usage, OEM means the original equipment manufacturer that owns the design and the brand. In consumer electronics, "OEM" is sometimes used loosely for a manufacturer building to a customer's specification. The terms in this document use **brand owner** for the design-owning, customer-facing company to avoid ambiguity.
- **JDM (Joint Design Manufacturing):** a model in which the brand owner and ODM co-develop a product, sharing design responsibility and often IP.
- **OBM (Original Brand Manufacturer):** a manufacturer that also sells products under its own brand.
- **EMS / CM / contract manufacturer:** manufacturers that produce to customer-supplied designs.
- **PCBA:** printed circuit board assembly, the process of mounting and soldering components onto a board.
- **Box build / system integration:** assembly of PCBAs, mechanical parts, cables, and software into a finished product.
- **Turnkey versus consigned:** in a **turnkey** model the manufacturer buys the components, while in a **consigned** (or **directed buy**) model the customer supplies or specifies and negotiates components.
- **Fabless and IDM:** semiconductor analogs, where fabless companies design chips and outsource manufacturing and integrated device manufacturers (IDMs) do both. These parallel the brand/ODM/EMS split at the chip level.
- **Design win:** the selection of a component supplier's part into a product design, which locks in that supplier for the product's life.

**Key Points**

- The structure is a **spectrum of design responsibility**: brand owner designs (EMS builds), co-designs (JDM), or buys a finished design (ODM).
- The choice determines who owns **IP, bill of materials (BOM) control, component sourcing, inventory risk, quality responsibility, and margin**.
- Manufacturers in this sector typically operate on **thin margins** and scale, while brand owners and component IP holders capture most of the profit. Margin structures vary by company and year.
- Supply chain architecture consequences include **geographic concentration**, deep **multi-tier component dependency**, **supplier consolidation**, and **customer concentration** at the manufacturer.
- Company names, market shares, margins, and policy statuses referenced in this document are illustrative or approximate and change over time. Verify against current sources before relying on them.

### The Value Chain

```mermaid
flowchart TD
    CUST["End Customers<br/>Consumers, Enterprises, Carriers"] --> CH["Channels<br/>Retail, Carriers, Distributors, Online"]
    CH --> BO["Brand Owner<br/>Product definition, brand, marketing,<br/>software and ecosystem"]
    BO -->|"Design-owned:<br/>build-to-print"| EMS["EMS / Contract Manufacturer<br/>PCBA, box build, test, logistics"]
    BO -->|"Design-bought:<br/>white-label or custom"| ODM["ODM<br/>Design, sourcing, manufacturing"]
    BO -->|"Co-designed:<br/>JDM"| ODM
    EMS --> COMP["Component Supply<br/>Semiconductors, passives, displays,<br/>batteries, connectors, mechanicals"]
    ODM --> COMP
    BO -. "Directed buy,<br/>strategic components" .-> COMP
    COMP --> SEMI["Semiconductor Ecosystem<br/>Fabless, foundry, OSAT, equipment"]
    COMP --> MAT["Materials and Sub-Tier<br/>Substrates, chemicals, metals, rare earths"]
    DIST["Component Distributors"] --> EMS
    DIST --> ODM
    COMP --> DIST
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="100%" role="img" aria-labelledby="t8 d8">
<title id="t8">Design Responsibility Spectrum (svg_diagram)</title>
<desc id="d8">Horizontal spectrum showing design responsibility moving from the brand owner on the left, through EMS build-to-print, EMS with design services, JDM, and ODM, to white-label products on the right, with typical allocation of IP, BOM control, and margin.</desc>
<rect width="820" height="520" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Design Responsibility Spectrum (svg_diagram)</text>
<line x1="40" y1="70" x2="780" y2="70" stroke="#444" stroke-width="2" marker-end="url(#a8)" />
<text x="40" y="58" font-family="Arial, sans-serif" font-size="11" fill="#111">Brand owner designs everything</text>
<text x="780" y="58" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111">Manufacturer designs everything</text>
<rect x="30" y="90" width="140" height="170" rx="6" fill="#e8eaf6" stroke="#3949ab" />
<text x="100" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">EMS</text>
<text x="100" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Build-to-print</text>
<text x="100" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Design: customer</text>
<text x="100" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">IP: customer</text>
<text x="100" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">BOM: customer</text>
<text x="100" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Margin: low</text>
<text x="100" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Examples: PCBA,</text>
<text x="100" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">box build</text>
<rect x="180" y="90" width="140" height="170" rx="6" fill="#c5cae9" stroke="#283593" />
<text x="250" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">EMS plus</text>
<text x="250" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Design services</text>
<text x="250" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Design: shared</text>
<text x="250" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">IP: mostly customer</text>
<text x="250" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">BOM: negotiated</text>
<text x="250" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Margin: low to mid</text>
<text x="250" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">NPI, DFM, test</text>
<text x="250" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">development</text>
<rect x="330" y="90" width="140" height="170" rx="6" fill="#ffe0b2" stroke="#e65100" />
<text x="400" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">JDM</text>
<text x="400" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Co-development</text>
<text x="400" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Design: joint</text>
<text x="400" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">IP: split by contract</text>
<text x="400" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">BOM: joint</text>
<text x="400" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Margin: mid</text>
<text x="400" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Brand specifies,</text>
<text x="400" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">ODM engineers</text>
<rect x="480" y="90" width="140" height="170" rx="6" fill="#c8e6c9" stroke="#2e7d32" />
<text x="550" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">ODM</text>
<text x="550" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Custom on platform</text>
<text x="550" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Design: ODM</text>
<text x="550" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">IP: mostly ODM</text>
<text x="550" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">BOM: ODM</text>
<text x="550" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Margin: mid</text>
<text x="550" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Brand customizes</text>
<text x="550" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">industrial design</text>
<rect x="630" y="90" width="160" height="170" rx="6" fill="#f3e5f5" stroke="#8e24aa" />
<text x="710" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">White-label ODM</text>
<text x="710" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Off-the-shelf design</text>
<text x="710" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Design: ODM</text>
<text x="710" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">IP: ODM</text>
<text x="710" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">BOM: ODM</text>
<text x="710" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Margin: low to mid</text>
<text x="710" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Brand adds label</text>
<text x="710" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">and packaging</text>
<rect x="30" y="290" width="760" height="200" rx="6" fill="#fff9c4" stroke="#f9a825" />
<text x="410" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Structural Consequences Along the Spectrum</text>
<text x="410" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Moving right: manufacturer gains engineering content, BOM control, and IP, brand owner gains speed and lower fixed cost</text>
<text x="410" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Moving left: brand owner retains control of design, IP, and component strategy, but carries more engineering burden</text>
<text x="410" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Inventory and component price risk shifts with the turnkey versus consigned choice, independent of design position</text>
<text x="410" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Vendor lock-in rises toward the right because the ODM holds the design platform and test infrastructure</text>
<text x="410" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Positions are tendencies, and real contracts mix elements from several columns</text>
<text x="410" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Many brand owners use different models for different products in the same portfolio</text>
</svg>

### Roles and Responsibilities

| Function | Brand Owner | ODM | EMS |
| --- | --- | --- | --- |
| **Product definition and roadmap** | Owns | Contributes platform capabilities, proposes feature sets | Follows customer specification |
| **Industrial and mechanical design** | Usually owns, or specifies | Often owns in standard ODM, customizes for brand | Builds to drawings |
| **Electronic and firmware design** | Owns or specifies | Owns platform design and reference hardware | Builds to customer design, may support design for manufacturability |
| **Software and ecosystem** | Owns brand software, cloud services, applications | Provides drivers, board support packages, baseline firmware | Typically none |
| **Component selection** | Sets strategic components, approves alternates | Selects most components on ODM platforms | Follows approved vendor list (AVL) and BOM |
| **Component purchasing** | May negotiate directly for strategic parts (directed buy) | Buys at its own scale | Buys at its scale (turnkey) or uses consigned parts |
| **Manufacturing** | Outsourced to ODM or EMS | Performs | Performs |
| **Test and quality** | Defines requirements, audits | Develops test plans and fixtures | Executes customer test plans, may develop fixtures |
| **Regulatory certification** | Responsible as the seller, may delegate test to ODM | Often executes certifications (EMC, safety, radio) for platform | Supports, but customer usually holds approvals |
| **Logistics and fulfillment** | Owns distribution | May ship to brand's distribution points | Ships to customer's locations, may provide fulfillment |
| **After-sales service and warranty** | Owns customer-facing, may subcontract repair | May provide repair and refurbishment | May provide repair services |
| **Brand, marketing, channel** | Owns | None (except white-label) | None |

### Business Models and Economics

#### Revenue and Margin Structures

| Archetype | Typical Revenue Basis | Margin Character |
| --- | --- | --- |
| **Brand owner** | Product sales, services, subscriptions, ecosystem revenue | Higher gross margin where brand and software differentiate, lower in commoditized categories |
| **ODM** | Per-unit price including design and manufacturing, sometimes NRE fees | Thin to moderate gross margin, driven by volume, design reuse across customers, and component cost management |
| **EMS** | Per-unit value-add plus pass-through component cost (turnkey) or processing fee (consigned) | Thin gross and operating margin, driven by utilization, yield, and working capital efficiency |

Revenue figures for EMS and ODM include large pass-through component costs, so revenue overstates value added. Operating margins in the high single digits to low single digits as a percentage of revenue are common in the contract manufacturing segment, with specialized segments (medical, aerospace, industrial) generally achieving somewhat higher margins than consumer segments. [Inference] Exact figures vary by company, year, and product mix and should be verified against current filings.

#### Cost Structure of a Manufactured Unit

A simplified unit cost model:

$$C_{\text{unit}} = C_{\text{materials}} + C_{\text{labor}} + C_{\text{overhead}} + C_{\text{test}} + C_{\text{yield loss}} + C_{\text{logistics}}$$

and a manufacturer's gross margin on a turnkey unit is:

$$GM = \frac{P - C_{\text{unit}}}{P}$$

Because materials typically dominate (often well over half of the unit price in consumer electronics, sometimes much more), a manufacturer's margin depends heavily on **component purchasing power**, **bill-of-materials (BOM) pass-through terms**, and **yield**.

**Yield loss.** For a multi-step process with per-step yields $y_i$, the **rolled throughput yield** is:

$$RTY = \prod_{i=1}^{n} y_i$$

**Example.** A PCBA line has five sequential stages (solder paste printing, component placement, reflow, automated optical inspection, in-circuit test) with first-pass yields of 99.5%, 99.7%, 99.4%, 99.8%, and 99.0%:

$$RTY = 0.995 \times 0.997 \times 0.994 \times 0.998 \times 0.990 \approx 0.974$$

About 2.6% of boards need rework or scrap before final assembly. If a board has a materials cost of $80 and a scrap cost equal to the full materials cost for 20\% of failures (the rest are reworkable at $5), the expected yield loss per started board is $0.026 \times (0.20 \times 80 + 0.80 \times 5) = 0.026 \times 20 = \$0.52$ (hypothetical values). On a product with a unit price of $100 and a manufacturer margin of a few dollars, this loss is a meaningful share of margin, which is why yield dominates EMS operating performance.

```python
from math import prod

def rolled_throughput_yield(step_yields):
    return prod(step_yields)

def expected_yield_loss(rty, scrap_fraction, material_cost, rework_cost):
    fail = 1 - rty
    return fail * (scrap_fraction * material_cost + (1 - scrap_fraction) * rework_cost)

steps = [0.995, 0.997, 0.994, 0.998, 0.990]
rty = rolled_throughput_yield(steps)
loss = expected_yield_loss(rty, scrap_fraction=0.20, material_cost=80.0, rework_cost=5.0)

print(f"Rolled throughput yield: {rty:.4f}")
print(f"Expected yield loss per started board: ${loss:.2f}")
```

**Output**

```text
Rolled throughput yield: 0.9741
Expected yield loss per started board: $0.52
```

#### Working Capital and Return on Invested Capital

Contract manufacturers earn low margins but turn inventory and receivables quickly, and returns depend on capital efficiency. The **cash conversion cycle** is:

$$CCC = DIO + DSO - DPO$$

where $DIO$ is days inventory outstanding, $DSO$ is days sales outstanding, and $DPO$ is days payables outstanding. Return on invested capital can be decomposed:

$$ROIC = \underbrace{\frac{NOPAT}{Revenue}}_{\text{margin}} \times \underbrace{\frac{Revenue}{Invested\ Capital}}_{\text{turns}}$$

**Example.** An EMS provider has $DIO = 60$, $DSO = 55$, and $DPO = 70$ days, giving $CCC = 45$ days. If the operating margin after tax is 3% and invested capital turns 4 times a year, then $ROIC = 0.03 \times 4 = 12\%$. If component shortages force inventory to rise so that $DIO = 90$ and capital turns fall to 3, $ROIC = 0.03 \times 3 = 9\%$ (hypothetical values), illustrating why inventory swings during shortage periods strain thin-margin manufacturers.

#### Turnkey versus Consigned Models

| Aspect | Turnkey | Consigned |
| --- | --- | --- |
| **Who buys components** | Manufacturer | Customer supplies or directs purchases |
| **Inventory risk** | Manufacturer carries inventory risk unless contract shifts it | Customer carries it |
| **Revenue recognition** | Includes component cost | Processing fee only |
| **Component price benefit** | Scale of manufacturer's purchasing | Customer's own negotiation, sometimes strategic parts |
| **Shortage response** | Manufacturer manages brokers, alternates | Customer manages allocation |
| **Typical use** | Standard commercial components | Strategic, scarce, or customer-negotiated parts, sometimes mixed with turnkey |

Many contracts are **hybrid**: the manufacturer buys commodity components and the brand owner directs purchase of strategic parts such as application processors, memory, displays, or batteries.

**Excess and obsolete (E&O) inventory risk allocation.** Contracts should state who bears the cost if forecasts fall, using terms such as **cancellation windows**, **non-cancellable non-returnable (NCNR)** inventory, **buy-back obligations**, and **flexibility bands** on forecast changes. If a brand owner cuts a build plan, the manufacturer holds component inventory whose carrying cost and obsolescence exposure can rapidly erode a thin margin.

### Supply Chain Architecture Implications

#### Component Sourcing and Control

1. **Approved Vendor List (AVL) and BOM control.** The brand owner approves which manufacturer part numbers may be used. Alternates require qualification and approval. In an ODM model, the ODM controls most of the BOM, and the brand owner sees less detail unless the contract requires transparency.
2. **Directed buy and strategic component control.** Brand owners with large volume negotiate directly with component makers for critical parts to secure supply, price, and allocation priority, and then have the manufacturer buy at the negotiated price or consign the parts.
3. **Distributor channels.** Component distributors supply long-tail parts, provide financing and logistics, and manage allocation during shortages.
4. **Long-term agreements and allocation.** During tight supply, component makers allocate by customer priority, often favoring large and strategic accounts. Smaller brand owners and smaller manufacturers can be pushed toward broker purchases at higher prices and higher counterfeit risk.
5. **Multi-tier visibility.** The brand owner contracts with the manufacturer, who contracts with component suppliers, who rely on foundries, substrate suppliers, and materials producers. Visibility declines at each tier.

#### Geographic Structure

Manufacturing for consumer electronics has historically concentrated in East and Southeast Asia, with clusters for PCB fabrication, component supply, mechanical parts, and final assembly. Policy, tariff, and risk considerations have driven diversification to other locations (for example Vietnam, India, Mexico, and Eastern Europe) in a "China plus one" strategy. [Inference] Diversification of final assembly is faster than diversification of the upstream component, materials, and equipment base, so dependencies often persist at sub-tier levels even when final assembly moves. The pace and extent of relocation vary by product category and are reported differently across sources.

#### Capacity and Scale Effects

- **Scale economies in purchasing, tooling, and process engineering** favor large manufacturers.
- **Dedicated lines and campuses.** Large brand owners may require dedicated lines, capital contributions, or even brand-owned equipment installed at manufacturer sites.
- **Seasonality.** Consumer product demand peaks before holiday and launch seasons, creating capacity swings that manufacturers manage through temporary labor, line reconfiguration, and customer forecast commitments.
- **Ramp speed.** Brand owners depend on manufacturers' ability to ramp new products from pilot to volume in weeks to months, with yield learning during the ramp being a critical determinant of cost and availability.

#### Concentration and Dependency

- **Customer concentration at the manufacturer.** A manufacturer may derive a large share of revenue from one or a few brand owners, creating bargaining asymmetry and risk if a program moves or ends.
- **Manufacturer concentration at the brand owner.** A brand owner may depend heavily on one assembler for a flagship product, concentrating risk in one company's facilities and labor force.
- **Platform concentration in ODM markets.** In categories such as notebooks, servers, networking, and some smart devices, a handful of ODMs build a large share of global volume, meaning that brands across the market share common manufacturing dependencies. Market shares change and should be verified against current industry reports.

### Engagement Models and Contract Structures

| Model | Description | Typical Use |
| --- | --- | --- |
| **Build-to-print** | Manufacturer builds to complete customer design data | Industrial, medical, aerospace, and any case where brand owner owns design |
| **Build-to-specification** | Customer provides performance requirements, manufacturer designs the implementation | Cost-sensitive categories, smaller brands |
| **ODM white-label** | Manufacturer sells existing design with brand's label and packaging | Small and mid-size brands, retailer private labels |
| **ODM custom (platform-based)** | Brand customizes industrial design, feature set, and software on an ODM platform | Notebooks, tablets, IoT, smart home |
| **JDM** | Joint design with shared IP and responsibility, often with brand owner specifying key components | Mid- to large-volume consumer and PC products |
| **Dedicated manufacturing campus or line** | Manufacturer builds capacity for one customer with capital contributions | Very high volume, highly proprietary products |
| **Consignment, vendor-managed inventory (VMI), or hubbing** | Inventory held near the line, owned by supplier until consumed | Reduces working capital, increases supplier risk |
| **Manufacturing services agreement (MSA) plus statements of work** | Master terms with product-specific supplements | Commonly used umbrella structure |
| **NRE and tooling agreements** | Customer funds or reimburses design and tooling costs | Defines ownership of tooling and fixtures |

**Key contract elements**

1. **Pricing model:** cost-plus (open book), fixed price with periodic review, or index-linked pricing for key components.
2. **Forecast and flexibility:** forecast horizon, frozen window, allowed variation band, and obligations for inventory when forecasts fall.
3. **Inventory liability:** responsibility for excess and obsolete components, long-lead items, and NCNR parts.
4. **Intellectual property:** ownership of design data, tooling, test software, and firmware, plus background and foreground IP and license-back terms.
5. **Quality and warranty:** acceptance criteria, defect rates, return rate thresholds, root-cause responsibilities, and epidemic failure clauses.
6. **Component alternates and change control:** engineering change notification, approval requirements, and last-time-buy handling.
7. **Capacity commitments:** reserved capacity, minimum volume, and penalties or fees for shortfall.
8. **Regulatory and compliance obligations:** RoHS, REACH, conflict minerals, export controls, product safety and radio certification, and labor and environmental standards.
9. **Audit rights:** customer access to facilities and records, including sub-tier audits where relevant.
10. **Termination and transition:** wind-down, tooling and data return, and assistance with moving production.
11. **Business continuity and disaster recovery** obligations.
12. **Liability caps, indemnities, and insurance.**

### Intellectual Property and Information Security

IP and design information are central tensions in this structure.

- **Design ownership:** in build-to-print, the brand owner retains design IP. In ODM and JDM models, platform IP is typically retained by the ODM, with the brand owner licensed to use it, and customization IP assigned by contract. Ambiguity over ownership of firmware, test fixtures, and derived designs is a common source of disputes.
- **Leakage and reuse risk:** an ODM serving several brands may reuse learnings, platforms, and sometimes components across customers. Firewalls, restricted-access teams, and contractual prohibitions on cross-use are common safeguards, although enforcement varies.
- **Cloning risk:** a manufacturer with full design and process knowledge could in principle compete. Brand owners mitigate through strategic control of software, secure boot and keys, proprietary components, and splitting manufacturing across more than one supplier.
- **Security of design data:** CAD, schematics, firmware, and test software require access controls and secure transfer. Customers audit suppliers for information security (for example against ISO/IEC 27001 or customer-specific requirements).
- **Firmware and secrets:** provisioning of cryptographic keys, device identities, and secure boot keys during manufacturing demands controlled facilities and processes to prevent leakage or unauthorized production of overruns.
- **Overbuild and gray market:** unauthorized production beyond contracted volumes ("third shift" production) is a recognized risk. Controls include serialization, secure provisioning, reconciliation of components and output, and audit of scrap.

### Quality, Compliance, and Responsible Sourcing

- **Quality systems:** ISO 9001 as a base, with sector-specific standards such as IATF 16949 (automotive), ISO 13485 (medical devices), and AS9100 (aerospace and defense). Workmanship standards such as **IPC-A-610** (acceptability of electronic assemblies) and **J-STD-001** (soldering requirements) define assembly quality criteria.
- **Test strategy:** in-circuit test, flying probe, functional test, burn-in, and system-level test. Test coverage and fixtures significantly influence escape rates and cost.
- **Component authenticity:** counterfeit part risk rises with shortages and broker purchases. Controls include authorized-channel purchasing and standards such as SAE AS5553 and AS6081, which are used beyond aerospace in high-reliability electronics.
- **Product compliance:** RoHS, REACH, WEEE, safety (for example IEC 62368-1), EMC, and radio regulatory approvals vary by market, and the seller of record usually bears responsibility.
- **Responsible business conduct:** brand owners are widely held accountable for conditions at contract manufacturers, so audits cover labor practices, working hours, worker recruitment fees, health and safety, and environmental management. Industry frameworks such as the Responsible Business Alliance (RBA) Code of Conduct and due diligence for conflict minerals (for example following OECD guidance) are commonly used. Regulatory requirements on supply chain due diligence in some jurisdictions have increased the compliance obligations passed to manufacturers. [Unverified] Specific legal requirements and their dates vary by jurisdiction and should be verified.
- **Forced labor and import restrictions:** some jurisdictions restrict imports of goods linked to forced labor, requiring traceability of materials and components to origin. Compliance can demand sub-tier visibility that brand owners and manufacturers have historically lacked.

### Risk Taxonomy

| Risk Category | Example | Typical Mitigation |
| --- | --- | --- |
| **Component shortage and allocation** | Constrained supply of a key chip leaves lines idle | Directed buy, long-term agreements, safety stock, alternate qualification, design for flexibility |
| **Price volatility** | Memory or commodity price swings affect cost | Index-linked pricing, hedging, forward buys, contract pass-through clauses |
| **Single-manufacturer dependency** | Fire, labor action, or lockdown at a sole assembly site | Dual sourcing across sites or suppliers, geographic diversification |
| **Customer concentration at manufacturer** | Loss of the largest customer harms the manufacturer's viability | Diversified portfolio, minimum volume commitments, contract terms |
| **Forecast error and E&O inventory** | Demand drops after components bought | Flexibility bands, buy-back clauses, shared forecasting |
| **IP leakage and cloning** | Design reused or production overbuilt | Contractual firewalls, secure provisioning, audits, split manufacturing |
| **Quality escape** | Defective lots shipped, field failures | Test coverage, process audits, containment and root cause procedures |
| **Counterfeit components** | Broker-sourced parts fail in field | Authorized channels, incoming inspection and test, traceability |
| **Geopolitical and trade policy** | Tariffs, export controls, sanctions | Footprint diversification, export compliance, scenario planning |
| **Labor and compliance** | Violations at supplier facility cause brand damage or import bans | Audits, grievance mechanisms, traceability, corrective action |
| **Financial distress of partner** | Manufacturer insolvency disrupts production | Financial monitoring, step-in rights, tooling ownership clarity |
| **Technology transition risk** | ODM platform becomes outdated or unsupported | Platform roadmap alignment, JDM, multi-vendor strategy |
| **Cybersecurity** | Ransomware on manufacturer disrupts operations or leaks designs | Security requirements, segmentation, incident reporting clauses |
| **Logistics disruption** | Port congestion, air freight capacity shortage | Buffer inventory, multimodal logistics, regional hubs |

### Parallel Structure in Semiconductors

The same brand/design/manufacturing separation appears at the chip level and shapes the electronics supply chain.

| Electronics Archetype | Semiconductor Analog | Notes |
| --- | --- | --- |
| Brand owner | **Fabless chip company**, or brand owner designing its own silicon | Owns architecture, design IP, and customer relationship, outsources fabrication |
| ODM / EMS | **Foundry** and **OSAT** (outsourced semiconductor assembly and test) | Manufactures and packages to customer design |
| Vertically integrated brand | **IDM** (integrated device manufacturer) | Designs and fabricates chips in-house |
| Directed buy of strategic parts | **Design wins and wafer supply agreements** | Prepaid capacity and long-term agreements to secure foundry slots |
| Component brokers | **Chip distributors and brokers** | Allocation and counterfeit risks in shortages |

Brand owners increasingly design their own silicon (system-on-chip designs for phones, PCs, cloud servers, and vehicles), which moves them up the value chain and increases dependence on a small number of advanced foundries. [Inference] This extends the brand-owner/manufacturer relationship into a second layer where the brand owner is a foundry customer and also a device-level buyer from ODMs and EMS providers.

### Selecting an Engagement Model

A decision framework for a brand owner:

```mermaid
flowchart TD
    A["Product strategy:<br/>Is hardware design a differentiator?"] -->|"Yes"| B["Is the design stable<br/>and IP sensitive?"]
    A -->|"No"| C["Is a suitable ODM platform<br/>available?"]
    B -->|"Yes"| D["Build-to-print with EMS<br/>or in-house manufacturing"]
    B -->|"No, needs co-development"| E["JDM with strong IP terms<br/>and component control"]
    C -->|"Yes, customization needed"| F["ODM custom on platform"]
    C -->|"Yes, no customization"| G["White-label ODM"]
    C -->|"No"| E
    D --> H["Assess volume, ramp speed,<br/>and regulatory needs"]
    E --> H
    F --> H
    G --> H
    H --> I["Decide turnkey, consigned,<br/>or hybrid components"]
    I --> J["Define dual-source and<br/>exit strategy"]
```

A simple weighted scoring model supports the choice. With candidate models $m$, criteria $k$ (design control, time to market, unit cost, IP protection, flexibility, supplier risk), weights $w_k$, and scores $s_{mk}$:

$$S_m = \sum_{k} w_k \, s_{mk}$$

[Inference] Weights should reflect strategy rather than being set once, since a brand owner may favor control for flagship products and speed and cost for peripheral products.

**Example.** A brand owner compares build-to-print EMS (A), JDM (B), and ODM custom (C) on four criteria scored 1 to 5, with weights: design control 0.35, time to market 0.25, unit cost 0.25, IP protection 0.15.

| Model | Design control | Time to market | Unit cost | IP protection | Weighted score |
| --- | --- | --- | --- | --- | --- |
| A: EMS build-to-print | 5 | 2 | 3 | 5 | $0.35(5)+0.25(2)+0.25(3)+0.15(5) = 3.75$ |
| B: JDM | 4 | 4 | 4 | 3 | $0.35(4)+0.25(4)+0.25(4)+0.15(3) = 3.85$ |
| C: ODM custom | 2 | 5 | 4 | 2 | $0.35(2)+0.25(5)+0.25(4)+0.15(2) = 3.25$ |

Under these hypothetical weights JDM scores highest, but if time to market is weighted more heavily, ODM custom becomes more attractive, and if IP protection dominates, build-to-print leads.

```python
criteria_weights = {"design_control": 0.35, "time_to_market": 0.25, "unit_cost": 0.25, "ip_protection": 0.15}

models = {
    "EMS build-to-print": {"design_control": 5, "time_to_market": 2, "unit_cost": 3, "ip_protection": 5},
    "JDM":                {"design_control": 4, "time_to_market": 4, "unit_cost": 4, "ip_protection": 3},
    "ODM custom":         {"design_control": 2, "time_to_market": 5, "unit_cost": 4, "ip_protection": 2},
}

def score(model_scores, weights):
    return sum(weights[k] * model_scores[k] for k in weights)

for name, s in sorted(models.items(), key=lambda kv: score(kv[1], criteria_weights), reverse=True):
    print(f"{name:20s} {score(s, criteria_weights):.2f}")
```

**Output**

```text
JDM                  3.85
EMS build-to-print   3.75
ODM custom           3.25
```

### New Product Introduction (NPI) Flow

```mermaid
flowchart LR
    A["Concept and<br/>requirements"] --> B["Design and<br/>prototyping"]
    B --> C["Design for manufacturability<br/>and test review"]
    C --> D["Engineering Validation Test<br/>EVT"]
    D --> E["Design Validation Test<br/>DVT"]
    E --> F["Production Validation Test<br/>PVT"]
    F --> G["Mass production<br/>ramp"]
    G --> H["Sustaining and<br/>end of life"]
    D -. "Design changes" .-> B
    E -. "Tooling and<br/>process fixes" .-> C
    F -. "Yield and test<br/>improvement" .-> E
```

The **EVT, DVT, PVT** stage-gate sequence is widely used in consumer hardware. EVT verifies that the design works, DVT verifies that it meets requirements and regulatory criteria with near-final tooling, and PVT verifies that the production line can build at rate with acceptable yield. Names and gate criteria vary by company. The manufacturer's engineering role varies by model: in build-to-print the manufacturer provides design for manufacturability and test development feedback, in ODM models it leads much of the design work.

### Metrics and KPIs

| Metric | Definition | Use |
| --- | --- | --- |
| **First pass yield (FPY) and rolled throughput yield** | Share of units passing each step first time, and cumulative product | Process health, cost driver |
| **Defective parts per million (DPPM)** | Defects per million delivered | Quality performance |
| **On-time delivery (OTD) and schedule adherence** | Share of orders shipped on promised date | Service level |
| **Ramp time to target yield** | Weeks from first build to target yield and rate | NPI effectiveness |
| **Component availability and shortage count** | Number and duration of open shortages | Supply risk |
| **Inventory days (DIO) and excess and obsolete provision** | Stock efficiency and write-offs | Working capital and liability |
| **Cash conversion cycle** | DIO plus DSO minus DPO | Financial efficiency |
| **Forecast accuracy and bias** | Error between forecast and actual demand | Planning quality, inventory risk |
| **Capacity utilization** | Used versus available line capacity | Cost absorption |
| **Material cost variance** | Actual versus standard or quoted material cost | Margin control |
| **Field return rate and warranty cost** | Returns and claims per unit shipped | Product quality outcome |
| **Audit findings and corrective action closure time** | Compliance and responsiveness | Governance |
| **Customer and supplier concentration** | Share of revenue or spend with top accounts | Strategic risk |
| **Dual-source coverage** | Share of critical products qualified at more than one site or supplier | Resilience |

### Trends and Evolving Dynamics

- **Vertical integration by brand owners.** Large brand owners increasingly design their own chips, buy components directly, and invest in manufacturing process development, narrowing the gap between brand and manufacturer roles.
- **EMS and ODM moving up the value chain.** Manufacturers are expanding into design services, system integration, servers and AI infrastructure, automotive electronics, and medical devices, seeking higher margins than consumer assembly.
- **Footprint diversification.** Tariffs, export controls, and risk management have pushed brand owners and manufacturers to establish capacity in additional countries. Component and materials dependencies shift more slowly.
- **Automation and smart factory.** Automated optical inspection, robotics, and data analytics reduce labor intensity and improve yield, with adoption varying by product complexity and labor cost.
- **Shortage lessons.** The semiconductor shortage of 2020 to 2023 led many brand owners to take more direct control of strategic components, sign long-term supply agreements, hold more buffer inventory, and require more BOM transparency from manufacturers. [Unverified] The durability of these changes across downturns and inventory corrections should be assessed against current industry reports.
- **Regulatory and sustainability requirements.** Due diligence legislation, carbon reporting, right-to-repair policies, and recycled content targets add requirements that flow from brand owners to manufacturers and component suppliers.
- **AI and data center hardware.** Server and rack-scale system demand has made certain ODMs and EMS providers central to cloud infrastructure supply chains, with long-lead components such as advanced accelerators, high-bandwidth memory, and networking gear dominating allocation dynamics.
- **Cybersecurity expectations.** Secure manufacturing, firmware provenance, and software bills of materials are increasingly required for connected devices.

### Best Practices

1. **Choose the engagement model by strategic importance of the design and control needs**, and revisit as products and volumes mature.
2. **Define IP ownership explicitly**, including firmware, tooling, test software, and derived designs, and enforce through audits and secure provisioning.
3. **Retain control of strategic components** via directed buy or long-term agreements where supply tightness or price is a key risk.
4. **Share forecasts transparently and set flexibility bands** so that manufacturer inventory exposure is manageable and fairly allocated.
5. **Require BOM visibility and change control** with approved alternates, and maintain a current AVL.
6. **Qualify a second source** for high-volume or critical products across manufacturing sites or providers, accounting for ramp time and tooling costs.
7. **Invest in NPI collaboration** including design for manufacturability and test early, to reduce ramp time and yield loss.
8. **Monitor manufacturer financial health and customer concentration** to detect distress early.
9. **Audit labor, environmental, and information security practices** with corrective action tracking, and extend due diligence to key sub-tiers.
10. **Protect against counterfeit components** with authorized-channel purchasing, incoming inspection, and traceability.
11. **Secure production controls** such as serialization, key provisioning, and reconciliation to prevent overbuild and gray market leakage.
12. **Plan exit and transition provisions** including tooling ownership, data return, and transfer support.
13. **Align incentives** through gain-sharing for cost reductions and yield improvement, rather than purely adversarial pricing.
14. **Stress-test scenarios** such as site outage, tariff change, component allocation, and demand collapse against the structure.

### Common Pitfalls

- Treating the manufacturer as a pure cost center and starving it of volume visibility, then facing shortages and expedite costs.
- Ambiguous IP and tooling ownership that complicates transitions or dispute resolution.
- Underestimating inventory liability when forecasts drop, leading to disputes over excess components.
- Over-reliance on a single assembler or single site for a flagship product.
- Assuming that moving final assembly diversifies the supply chain when critical components, materials, and equipment still come from the same concentrated sources.
- Accepting broker-sourced components without testing during shortages.
- Weak BOM and change control that allows unapproved alternates to enter production.
- Choosing white-label or ODM platforms without a roadmap, and facing end-of-life or lack of customization when needs change.
- Ignoring responsible sourcing obligations because the factory belongs to a contractor, when regulators, investors, and customers hold the brand accountable.
- Neglecting secure manufacturing for firmware and cryptographic keys.
- Underinvesting in test coverage, which shifts quality problems into the field.
- Measuring manufacturers on unit price alone rather than total cost, including yield, logistics, quality, and risk.

**Conclusion**

Brand owners, ODMs, and EMS providers divide the electronics value chain along a spectrum of design responsibility, with the brand owner holding the customer relationship and product definition, the ODM contributing design and manufacturing on shared platforms, and the EMS provider building to customer designs at scale. The allocation of design, IP, component sourcing, inventory risk, and quality responsibility under each model determines margins, bargaining power, lock-in, and the resilience of the supply chain. Thin-margin manufacturers depend on yield, utilization, and working capital discipline, while brand owners must manage IP protection, strategic component control, concentration risk, and responsible sourcing across multiple tiers. Effective structures combine clear contracts on IP, forecasts, and inventory liability, transparent BOM and change control, qualified second sources, secure manufacturing, and ongoing monitoring. Because company positions, market shares, policies, and technologies change quickly, specific figures and legal requirements should be verified against current sources.

**Related Topics**

- Semiconductor Foundry, Fabless and OSAT Structures
- Component Distribution and Broker Channels
- Bill of Materials Control and Approved Vendor Lists
- Printed Circuit Board Assembly and Surface Mount Technology
- New Product Introduction and EVT/DVT/PVT Stage Gates
- Excess and Obsolete Inventory and Forecast Flexibility Contracts
- Counterfeit Electronic Component Prevention
- Responsible Sourcing, Conflict Minerals, and Forced Labor Due Diligence
- Geographic Diversification and China Plus One Strategies
- Secure Manufacturing and Firmware Provisioning