## Chain of Custody Models: Identity Preserved, Segregated, Mass Balance, and Book and Claim


### Overview

A **chain of custody (CoC) model** defines the rules by which a sustainability, origin, or quality attribute of a material (for example "certified sustainable," "deforestation-free," "conflict-free," "recycled," "fair trade") is carried from the point where it is created through every processing, trading, and manufacturing step until the product reaches the buyer. Because physical materials are frequently pooled, blended, or transformed, the attribute cannot always travel with the material. CoC models are the standardized answers to a single question:

> *What is the relationship between the certified or verified attribute and the physical material in the final product?*

The four models most commonly referenced in voluntary standards and due-diligence programs sit on a spectrum from **strongest physical linkage** to **no physical linkage**:

| Model | Physical Linkage | Traceability to Origin | Typical Claim Strength |
| --- | --- | --- | --- |
| **Identity Preserved (IP)** | Full | Single, known origin | Strongest |
| **Segregated (SG)** | Certified material physically kept apart from non-certified | Set of certified origins | Strong |
| **Mass Balance (MB)** | Administrative only; physical mixing allowed | Volume-level accounting | Moderate |
| **Book and Claim (B&C)** | None; certificates traded separately | None at product level | Supports market or sector-level claims only |

**Key Points**

- The model determines **what claim is legitimately supportable**. Using a weaker model does not make the certification "wrong," but it does limit what can truthfully be said to customers and regulators.
- Model selection is a trade-off between **assurance strength**, **cost and complexity**, **scalability**, and **market impact**.
- Different commodities and standards use different terminology and slightly different definitions. Always confirm the exact definition in the governing standard, since the same word can carry different rules in different schemes.
- CoC models control **attribute integrity**. They do not by themselves verify that the underlying claim at origin is true. That depends on the quality of the certification or verification at the source.

### Why Chain of Custody Models Exist

Raw materials and intermediate goods are often **fungible** and **pooled**:

- Palm fruit from thousands of smallholders is crushed at one mill.
- Cocoa beans from many farms are aggregated at cooperatives and export warehouses.
- Metal concentrates from multiple mines are smelted together.
- Electricity from many generators flows through one grid.
- Renewable or bio-based feedstocks are co-processed with fossil feedstocks in a single refinery or cracker.

If every unit had to remain physically separate from mine or farm to shelf, many commodity markets would be uneconomic or impossible to certify. CoC models create **rules for permissible mixing** and **rules for how claims must be accounted for** when mixing occurs.

#### Problems the Models Address

- **Claim credibility:** preventing double counting, inflation of certified volumes, and origin laundering.
- **Market access:** enabling certified material to be sold at scale while giving buyers a defined level of assurance.
- **Cost proportionality:** allowing the assurance level to match the risk, value, and demand for a given product.
- **Auditability:** giving auditors and regulators clear, testable rules.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| **Attribute / claim** | The property being carried through the chain (for example, sustainably produced, origin country, recycled content). |
| **Certified / verified material** | Material produced under a scheme that has been assessed against a standard. |
| **Non-certified / conventional material** | Material without the attribute. |
| **Physical flow** | The actual movement and mixing of material. |
| **Administrative flow** | The record-keeping of quantities and claims, which can diverge from the physical flow. |
| **Certificate / credit** | A traded record representing a unit of certified production or attribute. |
| **Certification body (CB) / assurance provider** | An independent organization that audits participants against the standard. |
| **Scheme owner / standard holder** | The organization that defines the standard and the chain-of-custody rules. |
| **Control point** | A facility or entity where material changes ownership, form, or composition and where the CoC model is enforced. |
| **Conversion factor / yield** | The ratio relating input quantity to output quantity for a process, used to convert claims across transformations. |
| **Reconciliation period** | The period over which inputs and outputs must balance (for example, monthly, quarterly, or annually). |
| **Credit / claim ledger** | The record of certified inputs credited and certified outputs debited. |
| **Double counting** | Claiming the same attribute more than once. |
| **Co-product / by-product** | Additional outputs of a process that may need a defined allocation of the attribute. |
| **Transaction / transfer document** | The record that passes the attribute claim from one party to the next. |

### Model 1: Identity Preserved (IP)

#### Definition

Identity Preserved is the strictest model. Certified material from a **single, identifiable source** (a specific farm, plantation, mine, or production site) is **kept physically separate** from all other material, and its **unique identity and origin are maintained and documented** at every step of the chain.

#### How It Works

- Material from a defined origin is handled in dedicated equipment, storage, and transport, or in dedicated production runs with documented clean-out procedures.
- Lot or batch identifiers are attached at the origin and carried through every processing and transfer step.
- Every custody transfer is documented with reference to the original source.
- The final product can be traced back to the **specific origin** (or a defined, small set of known origins within a single, unmixed lot).

#### Characteristics

| Attribute | IP |
| --- | --- |
| Physical separation | Yes, throughout |
| Mixing with other certified material | Not permitted (or only within the same defined origin) |
| Mixing with non-certified material | Not permitted |
| Origin traceability | To a specific site or lot |
| Documentation burden | Highest |
| Cost and complexity | Highest |
| Scalability | Lowest |

#### Typical Use Cases

- Premium or specialty products where **origin is part of the value proposition** (single-origin coffee, estate-grown tea, single-estate wine, vintage-specific products).
- High-risk materials where **buyers require certainty about a specific mine or plot**.
- Non-GMO or allergen-controlled ingredients where **cross-contamination is unacceptable**.
- Traceable-to-farm or traceable-to-mine programs for critical minerals or luxury goods.
- Regulated products where **lot-level provenance** is legally required.

#### Strengths and Limitations

**Key Points**

- **Strengths:** supports the strongest origin claims ("this product contains only material from Farm X"), enables precise recall and investigation, and provides the best evidence for plot-level or site-level regulatory requirements.
- **Limitations:** requires dedicated infrastructure, is costly, is often impractical for commodities with millions of smallholders, and offers no benefit to producers outside the identity-preserved stream.
- IP is only as good as its **enforcement at every hand-off point**. A single un-segregated step breaks the chain.

**Example** (IP lot-tracking record)

```yaml
identity_preserved_lot:
  lot_id: "IP-COF-2025-00412"
  material: "green_coffee"
  origin:
    farm_id: "FARM-KE-0087"
    region: "Nyeri"
    country: "KE"
    plot_polygon_ref: "GEO-KE-0087-A"
    harvest_date: "2025-02-11"
  quantity_kg: 5200
  chain:
    - step: "wet_mill"
      entity: "ENT-1102"
      dedicated_line: true
      cleanout_verified: true
    - step: "dry_mill_export"
      entity: "ENT-1150"
      lot_kept_separate: true
    - step: "importer"
      entity: "ENT-2044"
      storage_zone: "Z-IP-3"
    - step: "roaster"
      entity: "ENT-3390"
      dedicated_run: true
  claim: "single_origin_farm_traceable"
  evidence: ["DOC-4410", "DOC-4411", "AUDIT-2025-118"]
```

### Model 2: Segregated (SG)

#### Definition

In the Segregated model, **certified material is kept physically separate from non-certified material** throughout the chain, but **certified material from multiple certified sources may be combined**. The product can therefore be said to contain **only certified material**, though not from a single identifiable origin.

#### How It Works

- At each control point, certified inputs are stored, processed, and shipped separately from conventional material.
- Certified material from different certified producers may be **pooled** with other certified material.
- Documentation demonstrates that the output consists **entirely of certified input**.
- Origin traceability is to the **certified supply base** (for example, a group of certified mills or cooperatives) rather than a single source.

#### Characteristics

| Attribute | SG |
| --- | --- |
| Physical separation from non-certified | Yes |
| Mixing among certified sources | Permitted |
| Mixing with non-certified | Not permitted |
| Origin traceability | To the set of certified origins |
| Documentation burden | High |
| Cost and complexity | High, but lower than IP |
| Scalability | Moderate |

#### Typical Use Cases

- Products whose claim is "**100% certified**" or "contains only certified material" (for example, certified palm oil, certified timber, certified cocoa, certified cotton, certified minerals from validated sources).
- Retail and brand claims that use a certification label requiring physical certified content.
- Supply chains where certified volumes are large enough to justify **dedicated tanks, silos, lines, or warehouses**.

#### Strengths and Limitations

**Key Points**

- **Strengths:** delivers a physical guarantee that certified material is in the product, supports strong labeling claims, and is less costly than IP because origins may be pooled.
- **Limitations:** requires separate logistics and storage, cannot use shared infrastructure without strict clean-out and controls, and may be unavailable in regions where certified volumes are too small to justify segregated handling.
- Segregation does not identify a **specific origin**; it identifies **membership in a certified group**.

**Example** (Python: verifying that segregated output equals certified input)

```python
# Segregated model: output must be composed only of certified input
inputs = [
    {"lot": "SG-L1", "certified": True,  "tonnes": 300},
    {"lot": "SG-L2", "certified": True,  "tonnes": 220},
    {"lot": "SG-L3", "certified": False, "tonnes": 50},   # non-certified: should be excluded
]

certified_input = sum(i["tonnes"] for i in inputs if i["certified"])
yield_factor = 0.95                     # process yield
max_sg_output = certified_input * yield_factor
declared_sg_output = 500                # tonnes declared as segregated-certified

print(f"Certified input:          {certified_input} t")
print(f"Max SG output (yield {yield_factor}): {max_sg_output:.1f} t")
print(f"Declared SG output:       {declared_sg_output} t")

if declared_sg_output > max_sg_output:
    print("FAIL: declared segregated output exceeds what certified input could yield")
else:
    print("PASS: declared segregated output is within certified input capacity")

if any(not i["certified"] for i in inputs):
    print("NOTE: non-certified lots were present at the site; confirm physical separation controls")
```

**Output**



```
Certified input:          520 t
Max SG output (yield 0.95): 494.0 t
Declared SG output:       500 t
FAIL: declared segregated output exceeds what certified input could yield
NOTE: non-certified lots were present at the site; confirm physical separation controls
```

Values are illustrative. The test shows the core quantitative control for segregation: the certified output claim cannot exceed the certified input adjusted for process yield.

### Model 3: Mass Balance (MB)

#### Definition

In the Mass Balance model, **certified and non-certified material may be physically mixed** at some stage of the chain, but the **quantities of certified material entering and leaving a defined system are tracked administratively**. Outputs may be sold as certified up to (but not exceeding) the certified volume that entered, after adjusting for yield and losses. The specific product sold as certified **does not necessarily contain** the certified material physically.

#### How It Works

- A **system boundary** is defined (a site, a group of sites, a country, or a company, depending on the standard).
- Certified inputs are **credited** to a balance account; certified outputs are **debited**.
- Physical material is allowed to mix, but the **balance can never go negative**.
- The balance is **reconciled** over a defined period (for example, a quarter or a year), and unused credit may or may not be carried forward according to the standard.

#### The Core Accounting Rule

For a system boundary over a reconciliation period:

$$\sum Q_{certified\ out} \;\le\; \sum \big(Q_{certified\ in} \cdot y\big) \;+\; B_{0} \;-\; B_{expired}$$

where $Q_{certified\ in}$ is certified input quantity, $y$ is the conversion (yield) factor, $B_0$ is the credit carried in from the previous period (if permitted), and $B_{expired}$ is credit that has lapsed under the standard's time limits.

The balance at any time $t$ is:

$$B_t = B_0 + \sum_{\tau \le t} \big(C_{in,\tau} \cdot y\big) - \sum_{\tau \le t} C_{out,\tau} \;\ge\; 0$$

where $C_{in,\tau}$ and $C_{out,\tau}$ are certified quantities received and shipped at time $\tau$.

**Example** (Python: mass balance ledger)

```python
from datetime import date

class MassBalanceLedger:
    def __init__(self, yield_factor=1.0, expiry_days=None):
        self.yield_factor = yield_factor
        self.expiry_days = expiry_days
        self.credits = []          # list of [date_received, remaining_quantity]
        self.log = []

    def receive_certified(self, qty, on: date):
        credit = qty * self.yield_factor
        self.credits.append([on, credit])
        self.log.append(("IN", on, qty, credit))

    def _expire(self, today: date):
        if self.expiry_days is None:
            return
        self.credits = [
            [d, q] for d, q in self.credits
            if (today - d).days <= self.expiry_days
        ]

    def balance(self, today: date):
        self._expire(today)
        return sum(q for _, q in self.credits)

    def sell_certified(self, qty, on: date):
        self._expire(on)
        if self.balance(on) < qty:
            raise ValueError(
                f"Cannot allocate {qty} t certified: balance is {self.balance(on):.1f} t"
            )
        remaining = qty
        for c in self.credits:            # first-in, first-out consumption
            take = min(c[1], remaining)
            c[1] -= take
            remaining -= take
            if remaining <= 1e-9:
                break
        self.log.append(("OUT", on, qty, None))

ledger = MassBalanceLedger(yield_factor=0.98, expiry_days=365)
ledger.receive_certified(1000, date(2025, 1, 10))   # certified input
ledger.receive_certified(400,  date(2025, 3, 5))
print("Balance after receipts:", round(ledger.balance(date(2025, 3, 6)), 1))

ledger.sell_certified(900, date(2025, 4, 1))
print("Balance after sale:    ", round(ledger.balance(date(2025, 4, 2)), 1))

try:
    ledger.sell_certified(600, date(2025, 5, 1))
except ValueError as e:
    print("Blocked:", e)
```

**Output**



```
Balance after receipts: 1372.0
Balance after sale:     472.0
Blocked: Cannot allocate 600 t certified: balance is 472.0 t
```

The ledger enforces the central rule of mass balance: certified sales cannot exceed the available (yield-adjusted, unexpired) certified credit.

#### System Boundary Variants

The definition of the system over which balancing is permitted materially changes the strength of the claim.

| Boundary Type | Description | Claim Strength |
| --- | --- | --- |
| **Single batch / production run** | Balance is closed for each production run. | Strongest mass balance |
| **Single site** | Balance is calculated per facility over a period. | Strong |
| **Multi-site (company or group)** | Certified input at one site may support certified output at another. | Weaker; requires clear rules |
| **Country or region** | Balance across a defined geography. | Weaker |
| **Sector-wide or global** | Balance across the whole participating sector. | Weakest; approaches book-and-claim |

Standards may impose limits on **how many sites**, **how long**, and **how far apart** balancing may occur.

#### Common Mass Balance Variants

- **Fixed-percentage / "proportional" allocation:** the certified share of input is applied proportionally to all outputs, so every unit is described as containing the certified share (for example, 30% certified content across all output).
- **Credit-transfer / "free attribution" allocation:** certified credits are attributed to selected outputs (for example, to a specific product line or customer), which allows a portion of output to be labeled 100% certified in the accounting sense while the rest is conventional.
- **Controlled blending** (used by some schemes): certified and non-certified material may be mixed but must meet defined controls, with a minimum certified percentage.

Different schemes (particularly in forestry, palm oil, cocoa, cotton, biofuels, and bio-based plastics) define these variants differently, so the exact permitted allocation rule must be checked against the applicable standard.

**Example** (Python: proportional versus credit-attribution allocation)

```python
certified_in = 300     # tonnes of certified feedstock (yield-adjusted)
conventional_in = 700
total_in = certified_in + conventional_in
output_products = {"Product_A": 400, "Product_B": 600}   # tonnes sold

# 1) Proportional allocation: every output carries the same certified share
share = certified_in / total_in
print(f"Proportional: each tonne is {share:.0%} certified-equivalent")
for p, q in output_products.items():
    print(f"  {p}: {q * share:.0f} t certified-equivalent of {q} t")

# 2) Credit attribution: allocate all certified credit to Product_A
alloc = {}
remaining = certified_in
for p, q in output_products.items():
    take = min(q, remaining)
    alloc[p] = take
    remaining -= take
print("Credit attribution:")
for p, q in output_products.items():
    print(f"  {p}: {alloc[p]:.0f} t claimed certified of {q} t "
          f"({alloc[p] / q:.0%})")
```

**Output**



```
Proportional: each tonne is 30% certified-equivalent
  Product_A: 120 t certified-equivalent of 400 t
  Product_B: 180 t certified-equivalent of 600 t
Credit attribution:
  Product_A: 300 t claimed certified of 400 t (75%)
  Product_B: 0 t claimed certified of 600 t (0%)
```

Both methods conserve the total certified quantity (300 t) but describe it differently. The choice affects labeling and marketing claims, and only the variants permitted by the governing standard may be used.

#### Typical Use Cases

- Complex processing sites where **physical segregation is impractical**, such as refineries, crackers, smelters, and multi-product mills.
- Commodities where **certified volume is small relative to total throughput**.
- **Bio-based and recycled-content claims** in chemicals and plastics, where feedstock is co-processed with fossil or virgin feedstock.
- Programs whose objective is to **drive demand for certified production** at scale while accommodating existing infrastructure.
- Renewable-fuel and biomethane systems that use mass balance under regulatory frameworks.

#### Strengths and Limitations

**Key Points**

- **Strengths:** low disruption to existing logistics, scalable, cost-effective, and increases demand for certified production at the source.
- **Limitations:** the physical product may contain **none** of the certified material; claims must be worded carefully ("supports certified production," "contains X% certified-equivalent content allocated by mass balance") rather than "made from certified material."
- Mass balance depends heavily on **auditing of the ledger**, **yield factors**, **system boundaries**, and **credit expiry rules**. Weak controls create room for double counting.
- Some regulations and labeling frameworks restrict or prohibit particular mass-balance-based claims, so the permitted wording must be confirmed for each jurisdiction and product category [Unverified: rules differ across jurisdictions and are changing].

### Model 4: Book and Claim (B&C)

#### Definition

In Book and Claim, the **certified attribute is decoupled from the physical material**. A producer of certified material registers the production and receives **tradable certificates (credits)**. Buyers purchase certificates **independently of the physical product they buy**. The certificate holder can then make a **claim** about supporting certified production, but the physical goods they buy may have no traceable link to the certified source.

#### How It Works

- A **registry** (managed by the scheme owner or a third party) issues one certificate per defined unit of certified production (for example, per tonne).
- Certificates are **sold or transferred** to buyers, who may be anywhere in the world and unrelated to the physical supply chain of the certified producer.
- When a buyer **retires** (redeems) a certificate, the registry records it so it cannot be reused.
- The buyer may then make a **claim** in accordance with the scheme's rules (for example, "supports X tonnes of certified production").

#### Characteristics

| Attribute | B&C |
| --- | --- |
| Physical link between certificate and product | None |
| Origin traceability of the buyer's product | None |
| Requires certified physical supply chain | No (only at the production end) |
| Claim type | Support / contribution / sector-level claim |
| Documentation burden for downstream | Low (registry transactions) |
| Cost and complexity | Lowest logistics burden, registry governance required |
| Scalability | Highest |

#### Typical Use Cases

- **Renewable electricity** (renewable energy certificates, guarantees of origin), where electrons in a grid cannot be traced.
- **Commodities with very fragmented smallholder bases**, where physical certification chains do not reach many buyers.
- **Downstream buyers** who cannot access physical certified supply in their geography or product form but want to support certified production.
- **Emerging and voluntary programs** for sustainable palm, biofuels, cotton, or shipping (for example, credits supporting lower-emission fuels in transport or aviation).
- Companies seeking to **support sector-wide transformation** at scale without re-engineering physical logistics.

#### Strengths and Limitations

**Key Points**

- **Strengths:** low friction, low cost, rapid scale, supports producers in regions or segments unreachable by physical chains, and provides incentives for upstream certification.
- **Limitations:** provides **no assurance that any certified material is in the product**, is vulnerable to **greenwashing** if claims are worded as product claims, and demands **strong registry integrity** (unique serial numbers, retirement, audit).
- Many standards and regulators explicitly restrict what may be claimed on **product labels** under Book and Claim, and often require the claim to be framed as a **corporate or supporter claim** rather than a product attribute [Unverified: specific rules vary by scheme and jurisdiction].
- The overall impact depends on **additionality**: whether the certificate revenue genuinely drives changes that would not otherwise occur.

**Example** (Python: minimal certificate registry with retirement)

```python
import uuid
from datetime import date

class CertificateRegistry:
    def __init__(self):
        self.certs = {}          # cert_id -> record

    def issue(self, producer, tonnes, vintage_year):
        cert_id = f"CERT-{uuid.uuid4().hex[:8].upper()}"
        self.certs[cert_id] = {
            "producer": producer, "tonnes": tonnes,
            "vintage": vintage_year, "owner": producer,
            "status": "active", "retired_on": None, "retired_for": None,
        }
        return cert_id

    def transfer(self, cert_id, new_owner):
        c = self.certs[cert_id]
        if c["status"] != "active":
            raise ValueError(f"{cert_id} is {c['status']}; cannot transfer")
        c["owner"] = new_owner

    def retire(self, cert_id, claimant, on: date, purpose):
        c = self.certs[cert_id]
        if c["status"] != "active":
            raise ValueError(f"{cert_id} already {c['status']}: double counting blocked")
        if c["owner"] != claimant:
            raise ValueError(f"{claimant} does not own {cert_id}")
        c["status"] = "retired"
        c["retired_on"] = on.isoformat()
        c["retired_for"] = purpose

reg = CertificateRegistry()
cid = reg.issue(producer="Coop_A", tonnes=100, vintage_year=2025)
reg.transfer(cid, "BrandCo")
reg.retire(cid, "BrandCo", date(2025, 6, 30), "2025 corporate sustainable sourcing claim")
print(reg.certs[cid])

try:
    reg.retire(cid, "BrandCo", date(2025, 7, 1), "second claim attempt")
except ValueError as e:
    print("Blocked:", e)
```

**Output**



```
{'producer': 'Coop_A', 'tonnes': 100, 'vintage': 2025, 'owner': 'BrandCo', 'status': 'retired', 'retired_on': '2025-06-30', 'retired_for': '2025 corporate sustainable sourcing claim'}
Blocked: CERT-XXXXXXXX already retired: double counting blocked
```

The identifier shown as `CERT-XXXXXXXX` is randomly generated and will differ on each run. The key control demonstrated is that each certificate can be retired exactly once.

### Comparative Analysis

#### Side-by-Side Comparison

| Dimension | Identity Preserved | Segregated | Mass Balance | Book and Claim |
| --- | --- | --- | --- | --- |
| **Physical link to certified material** | Complete; single origin | Complete; certified-only, multiple origins | Not guaranteed | None |
| **Mixing with non-certified** | No | No | Yes (administratively controlled) | Yes (fully decoupled) |
| **Mixing of multiple certified origins** | No | Yes | Yes | Not applicable |
| **Traceable to specific origin** | Yes | To certified group | No (volume level) | No |
| **Supports "contains certified material" claim** | Yes | Yes | No (typically) | No |
| **Supports "supports certified production" claim** | Yes | Yes | Yes | Yes |
| **Infrastructure requirements** | Dedicated everywhere | Dedicated storage and handling | Shared, with ledger | Shared, with registry |
| **Audit focus** | Physical separation and lot tracing | Physical separation and volume checks | Ledger, yield, boundary, expiry | Registry integrity and claim wording |
| **Fraud and integrity risks** | Breaks in separation; origin substitution | Cross-contamination; volume inflation | Double counting; over-attribution; yield manipulation | Double claiming; weak additionality; misleading claims |
| **Relative cost** | Highest | High | Medium | Lowest |
| **Scalability** | Lowest | Moderate | High | Highest |
| **Typical fit** | Premium, high-risk, regulated lot provenance | Certified-only labeled products | Complex shared processing | Fragmented supply, energy, sector-level support |

#### Assurance Spectrum

```mermaid
flowchart LR
    A[Identity Preserved] --> B[Segregated]
    B --> C[Mass Balance]
    C --> D[Book and Claim]
    A -. Highest physical linkage, highest cost .-> A
    D -. No physical linkage, lowest friction .-> D
```

The order above runs from strongest physical linkage and cost to weakest linkage and cost.

### How the Models Work in a Multi-Tier Chain

Each participant in the chain operates under one model at a time, and the **weakest link constrains the claim**. If an upstream step uses Mass Balance, no downstream step can convert the claim into Segregated or Identity Preserved.

```mermaid
flowchart TD
    subgraph Origin
        F1[Certified Farm A]
        F2[Certified Farm B]
        F3[Non-certified Farm C]
    end
    F1 --> M1[Mill 1: Segregated Handling]
    F2 --> M1
    F3 --> M2[Mill 2: Conventional]
    M1 --> R[Refinery: Mass Balance]
    M2 --> R
    R --> P[Manufacturer]
    P --> B[Brand Owner]
    F1 -. registers production .-> REG[(Certificate Registry)]
    REG -. certificates .-> B
```

**Key Points**

- **Claim inheritance rule:** a downstream party may only claim as strongly as the weakest model applied at any upstream control point in the chain for that material.
- **Model consistency:** mixing models at different points requires the standard's rules for how a claim is converted or downgraded, and a documented chain of transfer documents.
- **Every control point must be certified or otherwise assured** under the scheme; an uncertified intermediary can invalidate the chain.

### Decision Framework: Choosing a Model

Choose the model from the **claim the organization needs to make**, the **risk profile** of the material, the **physical structure** of the supply chain, and the **regulatory requirement**.

```mermaid
flowchart TD
    A[Start: What claim is required?] --> B{Must the product contain material from a specific known origin?}
    B -- Yes --> IP[Identity Preserved]
    B -- No --> C{Must the product contain only certified material?}
    C -- Yes --> SG[Segregated]
    C -- No --> D{Can physical mixing be avoided or is infrastructure shared?}
    D -- Shared / mixing unavoidable --> E{Is a link between certified input volume and product output required?}
    E -- Yes --> MB[Mass Balance]
    E -- No, sector support is sufficient --> BC[Book and Claim]
    D -- Segregation feasible --> SG
```

#### Selection Criteria Matrix

| Criterion | Favors IP | Favors SG | Favors MB | Favors B&C |
| --- | --- | --- | --- | --- |
| Regulation requires plot- or lot-level origin | Yes | Sometimes | Rarely | No |
| Label needs "contains certified material" | Yes | Yes | No | No |
| High-risk origin needing precise control | Yes | Sometimes | No | No |
| Shared, complex processing infrastructure | No | No | Yes | Yes |
| Low certified volume relative to throughput | No | No | Yes | Yes |
| Fragmented smallholder base without physical access | No | No | Sometimes | Yes |
| Goal is broad market transformation | No | Sometimes | Yes | Yes |
| Cost sensitivity is high | No | No | Yes | Yes |

### Sector-Specific Examples

The following summarizes how these models commonly appear in different sectors. Specific rules differ between schemes and change over time, so treat these as orientation, not authoritative definitions.

| Sector | Models Commonly Encountered | Notes |
| --- | --- | --- |
| **Palm oil** | IP, SG, MB, B&C | Widely known four-model framework; retailer claims depend on model. |
| **Forestry and paper** | IP-like, SG-like (physical), controlled sources, percentage-based | Physical chains are common; controlled-source categories address non-certified inputs. |
| **Cocoa and coffee** | IP, SG, MB | Mass balance used by some programs to accelerate certified volumes; labeling rules vary. |
| **Cotton** | SG, MB, B&C-like credit systems | Credit-based models exist for fragmented smallholder supply. |
| **Minerals and metals** | Documentary due-diligence, segregation at facility level, IP for premium/traced lots | Smelters and refiners are chokepoints; recycled content often uses mass balance. |
| **Renewable energy** | Book and claim dominant (certificates, guarantees of origin) | Physical tracing in a grid is not possible. |
| **Biofuels and bio-based chemicals/plastics** | Mass balance widely used; sometimes segregated | Co-processing with fossil feedstock at crackers and refineries. |
| **Recycled content in plastics and materials** | Mass balance, segregation | Claims tied to recycled input quantities. |
| **Seafood** | IP/SG (catch-to-consumer traceability), documentary CoC | Transshipment and processing controls are key. |
| **Textiles** | IP/SG for fiber; MB in some fiber programs | Blending at spinning mills complicates claims. |

### Documentation and Evidence Requirements

Each model requires a specific evidence set.

| Model | Core Evidence |
| --- | --- |
| **IP** | Lot IDs from origin; farm/mine/plot identification; separation procedures; clean-out records; transfer documents naming the origin at every step. |
| **SG** | Certification of every control point; segregation procedures; storage and transport records; volume reconciliation of certified inputs and outputs. |
| **MB** | Ledger of certified inputs, outputs, and balance; defined system boundary; yield and conversion factors; reconciliation reports; credit expiry logs; transfer documents stating "mass balance." |
| **B&C** | Certificate issuance records; registry transaction and retirement logs; buyer claim statements; producer certification evidence; audit of registry controls. |

#### Transfer Document Content

A transfer document passing a claim between entities typically records:

- Seller and buyer entity IDs and certificate or license numbers
- Product description and quantity
- **CoC model applying to the transaction** (IP, SG, MB, or B&C)
- Claim wording and the certified percentage or volume (if applicable)
- Batch or lot IDs and dates
- Reference to the certification scheme and version
- For MB: the system boundary and allocation method
- For B&C: certificate serial numbers and vintage

**Example** (transfer document schema)

```yaml
coc_transfer_document:
  doc_id: "TD-2025-009418"
  date: "2025-06-02"
  seller:
    entity_id: "ENT-4402"
    certificate_no: "CERT-CB-77321"
  buyer:
    entity_id: "ENT-5520"
    certificate_no: "CERT-CB-80144"
  product: "refined_palm_oil"
  quantity:
    value: 120
    unit: "tonnes"
  coc_model: "mass_balance"
  claim:
    wording: "Mass balance certified"
    certified_volume_t: 120
    allocation_method: "credit_attribution"
    system_boundary: "single_site"
  scheme:
    name: "Example Scheme"
    standard_version: "v4.1"
  lot_references: ["LOT-88120", "LOT-88121"]
  signature: "authorized_signatory_hash"
```

`Example Scheme` is a placeholder, and the fields are illustrative rather than any specific scheme's required schema.

### Auditing and Assurance

#### What Auditors Test

| Focus | Tests |
| --- | --- |
| **Scope and certification** | Every control point in scope holds valid certification. |
| **Physical controls (IP/SG)** | Separate storage, labeling, dedicated equipment, clean-out procedures, transport controls, cross-contamination risk. |
| **Volume reconciliation** | Purchases, production, sales, and inventory reconcile within tolerance. |
| **Ledger integrity (MB)** | Balance never negative, correct yield factors, correct expiry handling, boundary compliance. |
| **Registry integrity (B&C)** | Unique serials, no duplicate retirement, timely retirement, claim wording compliance. |
| **Documentation** | Transfer documents are complete and accurate; claims consistent with the model. |
| **Claim review** | Labels, marketing, and reports match the substantiated claim. |
| **Traceback exercises** | Select a sold lot and trace it back to origin (IP/SG) or to the ledger entries (MB). |

#### Traceback Exercise

A **traceback test** starts from a finished-product lot and tries to reconstruct its certified inputs. It is the practical test of whether the CoC records are complete.

**Example** (Python: traceback through a custody graph)

```python
# custody edges: output_lot -> list of (input_lot, quantity_tonnes)
custody = {
    "FIN-500": [("REF-210", 100)],
    "REF-210": [("MILL-31", 60), ("MILL-32", 40)],
    "MILL-31": [("FARM-A", 35), ("FARM-B", 25)],
    "MILL-32": [("FARM-C", 40)],
}
certified_origins = {"FARM-A", "FARM-B"}   # FARM-C is not certified

def trace(lot, qty, path=()):
    if lot not in custody:                          # reached an origin
        yield path + (lot,), qty
        return
    total_in = sum(q for _, q in custody[lot])
    for src, q in custody[lot]:
        yield from trace(src, qty * (q / total_in), path + (lot,))

certified_qty = 0.0
for path, qty in trace("FIN-500", 100):
    tag = "certified" if path[-1] in certified_origins else "NON-certified"
    print(" -> ".join(path), f"| {qty:.1f} t | {tag}")
    if path[-1] in certified_origins:
        certified_qty += qty

print(f"Certified-origin share of FIN-500: {certified_qty:.1f} of 100.0 t")
```

**Output**



```
FIN-500 -> REF-210 -> MILL-31 -> FARM-A | 35.0 t | certified
FIN-500 -> REF-210 -> MILL-31 -> FARM-B | 25.0 t | certified
FIN-500 -> REF-210 -> MILL-32 -> FARM-C | 40.0 t | NON-certified
Certified-origin share of FIN-500: 60.0 of 100.0 t
```

This shows that only 60% of the lot is traceable to certified origins. Under Segregated or Identity Preserved, a `NON-certified` line in the traceback would invalidate the claim. Under Mass Balance, the certified volume could still be claimed administratively, up to the credit balance, provided the ledger supports it.

### Claims, Labeling, and Communication

Claim wording must match the model. Overstatement is a leading source of regulatory and reputational risk, including under consumer-protection and anti-greenwashing rules.

| Model | Claims Generally Supportable | Claims Generally Not Supportable |
| --- | --- | --- |
| **IP** | "Made only with material from [specific origin]"; "single-origin, traceable to [site]" | Claims beyond the verified scope (for example, extending origin claim to non-IP components) |
| **SG** | "Contains 100% certified [material]"; "made only with certified [material]" | Specific-origin claims; claims when non-certified material was ever mixed |
| **MB** | "Supports certified [production] through mass balance"; "contains [X]% certified-equivalent content allocated by mass balance" (where the scheme permits) | "Contains certified material"; "made from certified [material]" unqualified |
| **B&C** | "We support [X tonnes] of certified production through certificates" (corporate or supporter claim) | Any statement implying physical certified content in the product |

**Key Points**

- Avoid **absolute or ambiguous** words like "sustainable product" or "conflict-free" without specifying the model and scope.
- **Label claims** are more restricted than **corporate reporting claims** under most schemes.
- **Regulators and consumer authorities** in many jurisdictions scrutinize environmental claims, and misleading use of mass balance or book-and-claim wording can be treated as deceptive [Unverified: rules and enforcement vary by jurisdiction and are evolving].
- Keep **evidence-to-claim traceability** so any public claim can be tied to records.

### Data Model for Chain of Custody

Represent CoC information explicitly in the supply chain data model, alongside origin and custody events.

#### Key Entities

- `ControlPoint` (site or entity, with certification status and CoC model permitted)
- `Lot` (batch with quantity, material, and attribute status)
- `CustodyEvent` (transfer, processing, blending, split)
- `CreditAccount` (mass balance ledger per system boundary)
- `Certificate` (book-and-claim unit with serial number and lifecycle status)
- `Claim` (statement supported by evidence and model)
- `Certification` (scheme, standard version, scope, validity dates)

#### Example Relational Schema (SQL)

```sql
CREATE TABLE control_point (
    control_point_id   VARCHAR(40) PRIMARY KEY,
    entity_id          VARCHAR(40) NOT NULL,
    site_id            VARCHAR(40),
    scheme             VARCHAR(80) NOT NULL,
    cert_number        VARCHAR(80),
    permitted_models   VARCHAR(80) NOT NULL,   -- e.g. 'IP,SG,MB'
    valid_from         DATE NOT NULL,
    valid_to           DATE
);

CREATE TABLE lot (
    lot_id             VARCHAR(40) PRIMARY KEY,
    material           VARCHAR(80) NOT NULL,
    quantity_t         NUMERIC(14,3) NOT NULL,
    coc_model          VARCHAR(2) NOT NULL CHECK (coc_model IN ('IP','SG','MB','BC','NC')),
    certified_flag     BOOLEAN NOT NULL,
    origin_ref         VARCHAR(80)             -- required when coc_model = 'IP'
);

CREATE TABLE custody_event (
    event_id           VARCHAR(40) PRIMARY KEY,
    event_ts           TIMESTAMP NOT NULL,
    event_type         VARCHAR(20) NOT NULL,   -- transfer | process | blend | split
    from_control_point VARCHAR(40),
    to_control_point   VARCHAR(40),
    input_lot_id       VARCHAR(40),
    output_lot_id      VARCHAR(40),
    input_qty_t        NUMERIC(14,3),
    output_qty_t       NUMERIC(14,3),
    yield_factor       NUMERIC(6,4)
);

CREATE TABLE mb_ledger (
    entry_id           BIGSERIAL PRIMARY KEY,
    control_point_id   VARCHAR(40) NOT NULL,
    system_boundary    VARCHAR(40) NOT NULL,
    entry_ts           TIMESTAMP NOT NULL,
    entry_type         VARCHAR(10) NOT NULL CHECK (entry_type IN ('CREDIT','DEBIT','EXPIRE')),
    quantity_t         NUMERIC(14,3) NOT NULL,
    reference_doc      VARCHAR(80)
);

CREATE TABLE bc_certificate (
    certificate_id     VARCHAR(40) PRIMARY KEY,
    producer_entity_id VARCHAR(40) NOT NULL,
    quantity_t         NUMERIC(14,3) NOT NULL,
    vintage_year       INT NOT NULL,
    owner_entity_id    VARCHAR(40) NOT NULL,
    status             VARCHAR(10) NOT NULL CHECK (status IN ('ACTIVE','RETIRED','EXPIRED')),
    retired_ts         TIMESTAMP,
    retired_for_claim  VARCHAR(200)
);
```

**Example** (SQL: running mass balance check per system boundary)

```sql
SELECT
    control_point_id,
    system_boundary,
    SUM(CASE WHEN entry_type = 'CREDIT' THEN quantity_t ELSE 0 END)
  - SUM(CASE WHEN entry_type IN ('DEBIT','EXPIRE') THEN quantity_t ELSE 0 END) AS balance_t
FROM mb_ledger
GROUP BY control_point_id, system_boundary
HAVING SUM(CASE WHEN entry_type = 'CREDIT' THEN quantity_t ELSE 0 END)
     - SUM(CASE WHEN entry_type IN ('DEBIT','EXPIRE') THEN quantity_t ELSE 0 END) < 0;
```

**Output**



```
(0 rows)
```

An empty result means no system boundary has a negative balance. Any returned row would indicate more certified output than certified input credit, a compliance breach that needs correction.

**Key Points**

- Store the **model applicable to each lot and each transaction**, so downstream claims can be computed with the correct constraints.
- Use **database constraints and validation rules** (for example, no negative balances, one-time certificate retirement) rather than relying solely on procedural controls.
- Preserve an **immutable audit trail** of ledger entries and certificate status changes.

### Integration with Origin and Ownership Mapping

CoC models interact with the other mapping layers covered in this chapter:

- **Origin mapping** supplies the origin identity that IP and SG rely on. Without site or plot-level origin data, IP is unattainable.
- **Ownership mapping** ensures that the entities holding certificates or operating control points are screened for sanctions and related risks.
- **Site-level mapping** links each control point to a physical facility, which is required for physical-segregation audits and for defining mass-balance boundaries at site level.
- **Multi-tier discovery** identifies the intermediate control points that must be brought into scope, since any uncertified intermediary can invalidate a chain.

### Risks, Fraud Typologies, and Controls

| Risk / Typology | Description | Applies To | Typical Controls |
| --- | --- | --- | --- |
| **Cross-contamination** | Certified and non-certified material mix physically. | IP, SG | Physical separation, dedicated equipment, clean-out verification, unannounced audits. |
| **Origin substitution / laundering** | Non-certified or unknown-origin material relabeled as certified or as a specific origin. | IP, SG, MB | Volume reconciliation, capacity plausibility checks, trade-data cross-checks, scientific origin testing. |
| **Volume inflation** | More certified output claimed than certified input could yield. | SG, MB | Yield-factor validation, reconciliation, ledger audit. |
| **Double counting** | The same certified volume or certificate is claimed twice. | MB, B&C | Registry serial numbers, retirement controls, unique transfer document IDs, cross-party reconciliation. |
| **Boundary manipulation** | Balancing across boundaries wider than permitted. | MB | Explicit boundary definition, restrictions on multi-site pooling, boundary audits. |
| **Credit hoarding or expiry evasion** | Retaining old credits beyond permitted time limits. | MB, B&C | Expiry rules enforced in the ledger, period-end reconciliation. |
| **Yield gaming** | Using unrealistic conversion factors to generate extra certified output. | SG, MB | Standardized yield factors, process validation, benchmark comparisons. |
| **Uncertified intermediary** | An uncertified party handles the material, breaking the chain. | IP, SG, MB | Verification of all control points; scope reviews. |
| **Misleading claims** | Claim wording exceeds what the model supports. | All | Claim review, wording rules, legal and compliance sign-off. |
| **Low additionality** | Certificates purchased with no real incremental benefit to producers. | B&C, MB | Scheme design, premium flow verification, impact assessment. |
| **Document fraud** | Forged or altered certificates or transfer documents. | All | Digital verification, registry lookups, sampling, cross-checks with issuers. |

**Key Points**

- Fraud tends to concentrate at **aggregation points, boundaries, and hand-offs**, so audit effort should be weighted there.
- **Independent reconciliation** across parties (seller's outbound quantities versus buyer's inbound quantities) is a powerful and inexpensive control.
- Where the certified attribute carries a price premium, **economic incentives for fraud rise**, so controls should scale with the premium.

### Digital Systems and Automation

Digital tools can strengthen CoC controls, especially for mass balance and book-and-claim, where the integrity of records is the main safeguard.

- **Ledger and registry platforms** enforce non-negative balances, unique serial numbers, and one-time retirement automatically.
- **Electronic transfer documents** reduce forgery and enable automated cross-party reconciliation.
- **Interoperable event-data standards** (for example, GS1 EPCIS-style custody events) allow systems from different companies to exchange chain-of-custody records.
- **Distributed-ledger technology** can provide tamper-evident records of certificate issuance, transfer, and retirement, though it does not verify the truth of inputs.
- **Anomaly detection** can flag suspicious yield factors, unusual transaction patterns, and quantity mismatches.
- **Sensor and IoT data** (weighbridges, flow meters, tank levels) can provide independent quantity evidence for physical models.

**Example** (Python: cross-party reconciliation of transfer quantities)

```python
import pandas as pd

seller = pd.DataFrame({
    "doc_id": ["TD-1", "TD-2", "TD-3"],
    "qty_t_shipped": [100.0, 250.0, 80.0],
})
buyer = pd.DataFrame({
    "doc_id": ["TD-1", "TD-2", "TD-3"],
    "qty_t_received": [100.0, 210.0, 80.0],
})

m = seller.merge(buyer, on="doc_id", how="outer")
m["diff_t"] = m["qty_t_shipped"] - m["qty_t_received"]
m["flag"] = m["diff_t"].abs().apply(lambda d: "REVIEW" if d > 2.0 else "ok")
print(m)
```

**Output**



```
  doc_id  qty_t_shipped  qty_t_received  diff_t   flag
0   TD-1          100.0           100.0     0.0     ok
1   TD-2          250.0           210.0    40.0 REVIEW
2   TD-3           80.0            80.0     0.0     ok
```

The 40 t discrepancy on `TD-2` would trigger an investigation: either a measurement or documentation error, or a portion of the certified quantity being claimed twice or diverted. The tolerance threshold (here 2 t) is illustrative and should reflect measurement uncertainty and standard requirements.

### Interaction with Regulation and Due Diligence

CoC models are **commercial and voluntary-scheme constructs**, but regulators increasingly reference or constrain them. Requirements evolve, so the specifics below should be confirmed against current legal texts.

- **Deforestation-related rules** typically require **plot-level geolocation and segregation or traceability of compliant from non-compliant material**, which is generally incompatible with mass balance and book-and-claim for demonstrating compliance [Unverified: verify against the current regulation text and guidance].
- **Renewable fuels and bioliquids frameworks** often permit **mass balance under defined rules** and require certification and audit [Unverified: rules vary by jurisdiction and update periodically].
- **Battery and critical-raw-material regulations** and **recycled-content rules** may specify **which accounting method is permitted** for recycled or bio-based content claims, and this is an area of active rule-making [Unverified: check current status].
- **Consumer-protection and green-claims rules** in many jurisdictions restrict how **mass balance** and **book-and-claim** results may be described on packaging and in advertising.
- **Conflict-minerals and forced-labor regimes** focus on **due-diligence and traceability to origin**, so documentary chain-of-custody at smelters and refiners is emphasized more than voluntary-scheme models.

**Key Points**

- A voluntary scheme's CoC model **does not automatically satisfy** a legal traceability requirement, and the reverse is also true.
- Legal and compliance teams should determine **which CoC models are acceptable** for each regulatory purpose and document the rationale.
- This material is educational and is not legal advice.

### Implementation Roadmap

```mermaid
flowchart TD
    A[Define Claims and Regulatory Requirements] --> B[Select CoC Model per Material and Product]
    B --> C[Map Control Points and Confirm Certification Scope]
    C --> D[Design Physical and Data Controls]
    D --> E[Configure Ledger / Registry / Traceability System]
    E --> F[Train Suppliers and Internal Teams]
    F --> G[Pilot and Internal Audit]
    G --> H[External Certification Audit]
    H --> I[Launch Claims with Approved Wording]
    I --> J[Monitor, Reconcile, and Improve]
    J --> B
```

#### Step-by-Step

1. **Define the required claim and audience.** Distinguish label claims, corporate claims, and regulatory evidence needs.
2. **Select the model.** Use the decision framework, cost constraints, and physical structure to pick the model per material and product line, and document the rationale.
3. **Map control points.** Identify every facility and entity that takes custody, including traders, warehouses, and toll processors, and confirm each is within certification scope.
4. **Define system boundaries and rules.** For mass balance, decide the boundary, allocation method, reconciliation period, and expiry rules permitted by the scheme.
5. **Design controls.** Physical separation procedures (IP/SG), ledger controls (MB), or registry procedures (B&C), plus transfer-document templates.
6. **Implement systems.** Configure ERP fields for CoC status, ledger or registry tooling, and data validation rules.
7. **Onboard suppliers and train staff.** Provide guidance, templates, and audit-readiness support.
8. **Pilot and self-audit.** Run a traceback exercise and reconcile volumes before external audit.
9. **Certify.** Undergo audit by an accredited or scheme-approved certification body.
10. **Communicate claims carefully.** Route wording through legal and compliance review.
11. **Monitor continuously.** Reconcile periodically, investigate discrepancies, track certificate expiry and scheme changes, and refresh risk assessments.

### Practical End-to-End Example

**Scenario:** A consumer-goods company buys refined palm-derived ingredients and wants to make a credible sourcing claim while managing cost and supply constraints.

**Step-by-step**

1. **Define claims.** The company wants (a) a "100% certified" label on a premium product line, (b) a general sustainability claim for its remaining volume, and (c) evidence for deforestation-related regulatory obligations.
2. **Choose models by product line.**
   - Premium line: **Segregated**, so the label can truthfully say the product contains only certified material.
   - Standard line: **Mass Balance** at refinery level (single-site boundary) to support certified production without re-engineering logistics.
   - Residual volume: **Book and Claim** certificates to support smallholder programs the physical chain cannot reach.
   - Regulatory evidence: **plot-level traceability and segregation** to compliant sources, handled through the traceability system and not through mass balance or certificates.
3. **Map control points.** Identify the mills, refineries, and traders for each line, confirming certification scope and permitted models at each.
4. **Set boundaries and rules.** For the Mass Balance line, define a single-site boundary, quarterly reconciliation, and credit expiry per scheme rules.
5. **Implement controls.** Dedicated storage and transport for the segregated line; a ledger for the mass balance line; a certificate account with retirement procedures for book-and-claim.
6. **Reconcile.** Quarter-end: run the ledger check, compare seller and buyer transfer quantities, and perform a traceback on a sample of the premium line.
7. **Investigate discrepancies.** A 40 t shipped-versus-received gap at one refinery is traced to a documentation error and corrected.
8. **Word the claims.**
   - Premium line: "Made with 100% certified palm oil (segregated)."
   - Standard line: "Supports certified palm oil production through mass balance."
   - Corporate report: "Purchased certificates supporting X tonnes of certified production."
9. **Audit and monitor.** External audit confirms scope, controls, and claim wording; the company monitors scheme updates and re-verifies annually.

**Output** (illustrative summary)



```
Product line        Model            Volume (t)   Supportable claim
Premium             Segregated          1,200     "100% certified (segregated)"
Standard            Mass Balance        6,500     "Supports certified production (mass balance)"
Residual            Book and Claim      2,300     "Supports X t of certified production (certificates)"
Regulatory stream   Plot-level trace    3,100     Compliance evidence (separate from voluntary claims)

Controls: mass balance ledger balance >= 0; certificates retired once; traceback sample passed
Discrepancy log: TD-2 (40 t) corrected; no unresolved items
```

Volumes and lines are illustrative and do not represent real entities or schemes.

### Common Pitfalls

- Using a **mass balance or book-and-claim** result to support a claim that the product **contains certified material**.
- Ignoring the **weakest-link principle**, and assuming a downstream party can upgrade the claim strength.
- **Skipping certification of intermediaries** (traders, warehouses, toll processors), breaking the chain.
- Defining **system boundaries too broadly** in mass balance, weakening the connection between input and output.
- Using **unvalidated yield factors** that inflate certified output.
- **Failing to retire** certificates, or allowing the same certificate to support multiple claims.
- **Confusing voluntary-scheme models** with **regulatory traceability requirements**.
- **Treating IP and SG as interchangeable**, when one preserves single-origin identity and the other only certified status.
- Overlooking **co-products and by-products** when allocating certified attributes.
- Presenting **label claims** based on models the scheme restricts to corporate claims.
- **Relying on the platform** (including distributed ledgers) to guarantee truth, when it only preserves the record of what was entered.
- **Not reconciling** across parties, allowing discrepancies to accumulate.
- **Under-investing in audit and verification** where the price premium creates fraud incentives.
- Neglecting **scheme version changes** that alter permitted models or claim wording.

### Best Practices Summary

- **Start from the claim and the regulatory requirement**, then pick the model that legitimately supports it.
- Use the **spectrum deliberately**: IP for origin-critical lots, SG for certified-only claims, MB where infrastructure is shared and certified volume is limited, B&C for sector-level support.
- Apply the **weakest-link rule** and document the model at every control point.
- Keep **claim wording aligned** to the model, and route public claims through legal and compliance review.
- Enforce **quantitative controls**: yield-adjusted volume reconciliation, non-negative ledgers, one-time certificate retirement.
- Define **system boundaries, allocation methods, reconciliation periods, and expiry rules** explicitly for mass balance.
- Verify **every control point's certification scope**, including intermediaries.
- Use **traceback exercises and cross-party reconciliation** as routine assurance tests.
- Combine **digital controls** (ledgers, registries, event-data standards, anomaly detection) with **on-the-ground verification** at origin.
- Integrate CoC with **origin, site, and ownership mapping** so claims rest on verified identities and locations.
- Consider **additionality and impact**, especially for book-and-claim and mass balance, and avoid presenting them as physical guarantees.
- Monitor **scheme and regulatory changes** and refresh design and claims accordingly; this material is educational and not legal advice.

### Conclusion

Identity Preserved, Segregated, Mass Balance, and Book and Claim describe four different answers to how far a verified attribute stays connected to the physical material it describes. Identity Preserved keeps a single origin intact; Segregated keeps certified material apart while pooling certified origins; Mass Balance allows physical mixing but requires disciplined administrative accounting of certified volumes within a defined boundary; and Book and Claim fully decouples certificates from physical goods, supporting sector-level claims. Each offers a different balance of assurance, cost, and scalability, and the weakest model applied anywhere in the chain limits what can truthfully be claimed downstream. Effective programs choose the model from the claim and regulatory need, map and certify every control point, enforce quantitative controls such as yield-adjusted reconciliation and one-time retirement, verify origin at the source rather than relying on records alone, and word every public claim to match the strength of the evidence. Used this way, chain-of-custody models turn certification from a label into a defensible, auditable connection between what is claimed and what actually flowed through the supply chain.

**Related Topics**

- Raw Material Origin and Mine to Market Mapping
- Certification Schemes and Standards for Sustainable Commodities
- Traceability Data Standards and Event-Based Custody Records (EPCIS)
- Mass Balance Accounting and System Boundary Design
- Certificate Registries, Additionality, and Claim Integrity
- Recycled Content and Bio-Based Content Verification
- Green Claims Regulation and Anti-Greenwashing Compliance
- Deforestation-Free Supply Chains and Plot-Level Geolocation
- Supply Chain Audit Design and Traceback Testing
- Digital Product Passports and Battery Passports