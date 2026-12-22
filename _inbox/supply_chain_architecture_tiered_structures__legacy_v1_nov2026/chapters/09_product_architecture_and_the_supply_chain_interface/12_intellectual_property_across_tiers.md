## Intellectual Property Across Tiers


Intellectual property (IP) in a tiered supply chain is the set of legal rights and protected know-how that is created, shared, licensed, and combined as a product moves from raw materials through components, modules, and subsystems to the finished system. A **tier** is a position in the supply network. The original equipment manufacturer (OEM) sells to the end customer, Tier 1 suppliers sell directly to the OEM, Tier 2 suppliers sell to Tier 1, and Tier 3 suppliers (components, materials, process inputs) sell to Tier 2. IP seldom stays inside one tier. A module design can embody a Tier 3 patent, a Tier 2 firmware stack, a Tier 1 process recipe, and an OEM trademark at the same time. The product architecture decides where the interfaces fall, and the interfaces decide where IP boundaries, disclosure obligations, and infringement exposure sit.

This material is a technical and educational reference, not legal advice. IP law, contract enforceability, and remedies differ by jurisdiction and change over time, so confirm specifics with qualified IP counsel.

### Introduction and Scope

Four questions recur at every tier interface:

1. **Who owns what?** Pre-existing IP, newly created IP, and improvements each need an owner.
2. **Who may use what, and for how long?** Licenses define field, territory, term, exclusivity, and sublicensing rights.
3. **Who may see what?** Confidential information and trade secrets must be shared enough to build the product but no further.
4. **Who pays if something goes wrong?** Infringement claims, leaks, and supplier failure create liability that flows up and down the chain.

**Key Points**

- IP boundaries in a well-designed product tend to follow module and interface boundaries. Architecture is therefore an IP control mechanism, not only an engineering decision.
- Contracts, not ownership alone, determine most practical outcomes across tiers. Ownership is only one of the rights in play.
- Background IP (existing before a project), foreground IP (created in the project), and licenses between them are the central contract constructs.
- Sublicensing, "have-made" rights, and pass-through terms decide whether a license to one tier actually protects the tiers above and below it.
- Patent coverage can be layered. The same product can be subject to royalties at the component, module, and end-product levels, which makes royalty stacking a design-time cost issue.
- Trade secrets are protected only while reasonable secrecy measures are maintained. Every additional recipient raises exposure.
- Supplier insolvency, acquisition, or exit can strand design data and licenses unless continuity rights are negotiated.
- Software and open-source obligations flow through tiers along with the code, and the party that distributes the product usually carries the compliance duty.
- Visibility across tiers is limited. IP obligations must be passed contractually to sub-tiers because the OEM may have no direct contract with them.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Background IP** | IP owned or controlled by a party before a project begins or developed independently of it. |
| **Foreground IP** | IP created in the course of a project or contract. |
| **Sideground IP** | IP created during a relationship but outside the project scope and without using another party's background IP. The term is used in some collaborative R&D agreements and its meaning varies by contract. |
| **Third-party IP** | IP owned by someone outside the contract, such as a patent holder or open-source author. |
| **Assignment** | Transfer of ownership of an IP right. |
| **License** | Permission to use an IP right without transferring ownership. |
| **Sublicense** | A license granted by a licensee to a further party, allowed only if the head license permits it. |
| **Have-made rights** | A license term allowing the licensee to have third parties manufacture products or components on its behalf. |
| **Field of use** | The application area or product category within which a license applies. |
| **Grant-back** | A clause requiring a licensee to license improvements back to the licensor. |
| **Non-assert covenant** | A promise not to sue over specified IP, a lighter form of license. |
| **Patent exhaustion** | A doctrine under which an authorized sale of a patented item ends the patentee's control over that item's further use and resale. Scope varies by jurisdiction. |
| **Trade secret** | Confidential information that derives value from secrecy and is subject to reasonable secrecy measures. |
| **NDA** | Non-disclosure agreement. |
| **Residuals clause** | A clause allowing recipients to use information retained in unaided memory. These clauses are controversial and heavily negotiated. |
| **SEP / FRAND** | Standard-essential patent, licensed under fair, reasonable, and non-discriminatory terms. |
| **FTO** | Freedom-to-operate analysis, an assessment of whether a product risks infringing others' IP. |
| **Indemnity** | A contractual duty to cover another party's losses, here typically from third-party IP claims. |
| **Escrow** | Deposit of design data or source code with a neutral agent, released on defined trigger events. |
| **ICD** | Interface control document, which specifies the interface between two components, modules, or organizations. |
| **SBOM** | Software bill of materials, an inventory of software components, versions, and licenses. |
| **IP bill of materials** | A mapping from each BOM line (hardware and software) to its IP owner, license, restrictions, and royalty terms. This term is used informally and is not a formal standard. |
| **Tooling** | Molds, dies, fixtures, programs, and test equipment used to make a product. |

### Forms of IP in a Tiered Product

| IP form | What it protects | Where it typically sits | Main cross-tier risk |
| --- | --- | --- | --- |
| **Patents** | Inventions (structures, processes, compositions, methods) | All tiers, especially silicon, materials, and subsystem makers | Infringement exposure for every party that makes, uses, sells, or imports |
| **Trade secrets** | Confidential know-how: formulations, process parameters, algorithms, supplier lists, cost data | Process-intensive tiers (materials, assembly, test) and OEM design teams | Leakage through disclosure to suppliers, employee mobility, or poor handling |
| **Copyright** | Software, firmware, documentation, drawings, CAD models as expressions | Firmware and software vendors, OEM application code, technical publications | Unclear ownership of contractor-written code; open-source obligations |
| **Registered designs / design patents** | Ornamental appearance | OEM and industrial design partners | Supplier-made parts that copy appearance for other customers |
| **Trademarks** | Brand identifiers and quality signals | OEM, ingredient-brand suppliers | Misuse by suppliers, counterfeits, gray-market resale |
| **Semiconductor mask works / topographies** | Chip layout designs, protected in many jurisdictions by specific laws | Silicon vendors, foundries | Foundry and packaging disclosure |
| **Database and compilation rights** | Structured data sets, where recognized | Data and analytics providers | Re-use of supplier-provided data sets |
| **Know-how and technical data** | Drawings, specifications, test methods, process sheets that may not be formally registered | All tiers | Ownership and reuse rights are often undefined unless specified |

### IP Layers and Flows Across Tiers

The diagram shows a typical, illustrative allocation. Specifications, interface documents, licenses, and confidential data flow down from the customer-facing tier. Foreground IP, improvements, grant-backs, and indemnities flow up. Real allocations are fixed by contract.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-labelledby="ipTitle ipDesc" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title id="ipTitle">IP Layers and Flows Across Tiers (svg_diagram)</title>
<desc id="ipDesc">Four horizontal bands for the OEM, Tier 1, Tier 2, and Tier 3, each listing typical IP owned and IP licensed in, with a downward arrow for specifications and licenses and an upward arrow for foreground IP and improvements.</desc>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">IP Layers and Flows Across Tiers (svg_diagram)</text>
<rect x="20" y="45" width="110" height="74" fill="#bfdbfe" stroke="#3b82f6" />
<text x="75" y="87" text-anchor="middle" font-weight="bold" fill="#111827">OEM</text>
<rect x="135" y="45" width="425" height="74" fill="#f9fafb" stroke="#9ca3af" />
<text x="147" y="76" font-size="11" fill="#111827"><tspan font-weight="bold">Owns:</tspan> brand, system architecture, application software</text>
<text x="147" y="101" font-size="11" fill="#111827"><tspan font-weight="bold">Licenses in:</tspan> SEPs, third-party and open-source software, supplier IP</text>
<rect x="20" y="127" width="110" height="74" fill="#bbf7d0" stroke="#16a34a" />
<text x="75" y="169" text-anchor="middle" font-weight="bold" fill="#111827">Tier 1</text>
<rect x="135" y="127" width="425" height="74" fill="#f9fafb" stroke="#9ca3af" />
<text x="147" y="158" font-size="11" fill="#111827"><tspan font-weight="bold">Owns:</tspan> subsystem designs, assembly process know-how, test methods</text>
<text x="147" y="183" font-size="11" fill="#111827"><tspan font-weight="bold">Licenses in:</tspan> module and component IP, OEM tooling and specification data</text>
<rect x="20" y="209" width="110" height="74" fill="#fde68a" stroke="#d97706" />
<text x="75" y="251" text-anchor="middle" font-weight="bold" fill="#111827">Tier 2</text>
<rect x="135" y="209" width="425" height="74" fill="#f9fafb" stroke="#9ca3af" />
<text x="147" y="240" font-size="11" fill="#111827"><tspan font-weight="bold">Owns:</tspan> module designs, firmware, process recipes</text>
<text x="147" y="265" font-size="11" fill="#111827"><tspan font-weight="bold">Licenses in:</tspan> silicon IP cores, materials data, upstream requirements</text>
<rect x="20" y="291" width="110" height="74" fill="#fecaca" stroke="#ef4444" />
<text x="75" y="333" text-anchor="middle" font-weight="bold" fill="#111827">Tier 3</text>
<rect x="135" y="291" width="425" height="74" fill="#f9fafb" stroke="#9ca3af" />
<text x="147" y="322" font-size="11" fill="#111827"><tspan font-weight="bold">Owns:</tspan> material formulations, process recipes, component and silicon IP</text>
<text x="147" y="347" font-size="11" fill="#111827"><tspan font-weight="bold">Licenses in:</tspan> EDA and foundry tool rights, standards, raw material specs</text>
<line x1="600" y1="50" x2="600" y2="362" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<text transform="translate(588,206) rotate(-90)" text-anchor="middle" font-size="11" fill="#374151">Specs, ICDs, licenses, confidential data</text>
<line x1="690" y1="362" x2="690" y2="50" stroke="#374151" stroke-width="2" marker-end="url(#ah)" />
<text transform="translate(712,206) rotate(90)" text-anchor="middle" font-size="11" fill="#374151">Foreground IP, improvements, grant-backs</text>

<text x="390" y="392" text-anchor="middle" font-size="11" fill="`#4b5563`">Illustrative allocation only. Actual ownership and license rights</text>

<text x="390" y="408" text-anchor="middle" font-size="11" fill="`#4b5563`">are set by contract and applicable law.</text>

</svg>

### Background, Foreground, and Sideground IP

Most disputes across tiers trace back to unclear boundaries between these categories.

| Category | Typical default | Contract objective |
| --- | --- | --- |
| **Background IP** | Stays with its owner | List it in a schedule and define what each party may use in the project and afterward |
| **Foreground IP** | Depends on contract, inventorship, and employment law | State ownership explicitly for each category of deliverable |
| **Improvements to background IP** | Often disputed | Decide whether improvements belong to the background IP owner, the improver, or both |
| **Sideground IP** | Stays with its creator unless the contract says otherwise | Define it to prevent either side from claiming everything created during the relationship |
| **Third-party IP** | Remains with the third party | Require warranties, identification of third-party components, and license pass-through |

#### Ownership Allocation Models

| Model | Description | Typical use | Trade-offs |
| --- | --- | --- | --- |
| **Customer owns foreground** | Customer-funded, customer-specific work product belongs to the customer, with a license-back to the supplier outside the customer's field | Custom components, tooling, differentiating designs | Supplier loses reuse across customers unless licensed back |
| **Supplier owns foreground** | Supplier retains and licenses to the customer | Catalog or platform products | Customer depends on supplier continuity; needs continuity rights |
| **Joint ownership** | Both own undivided interests | Collaborative R&D | Default rules vary by jurisdiction. Some allow each owner to exploit and license freely, others require consent. Enforcement may require all owners to join. Usually works best with detailed terms |
| **Field-split ownership** | Ownership or exclusivity is divided by application field or territory | Technology used in multiple industries | Requires clear field definitions and monitoring |
| **Open or pooled** | Contributions released to a consortium or open standard | Standards and open architectures | Loss of exclusivity in exchange for ecosystem benefits |

```mermaid
flowchart TD
    A["New work product in a supplier relationship"] --> B{"Built wholly on supplier background IP and sold to many customers?"}
    B -->|"Yes"| C["Supplier owns; customer receives license and continuity rights"]
    B -->|"No"| D{"Does it embody customer-specific requirements or confidential data?"}
    D -->|"No"| F["Supplier owns; non-exclusive license to customer"]
    D -->|"Yes"| E{"Is it a competitive differentiator for the customer?"}
    E -->|"Yes"| G["Customer owns; license-back to supplier outside the customer's field"]
    E -->|"No"| H["Supplier owns with time-limited exclusivity for the customer"]
```

This decision flow is a negotiating heuristic rather than a legal rule [Inference]. Actual allocation reflects bargaining power, funding, competition law limits, and regulatory context.

#### Inventorship and Assignment Mechanics

- **Inventorship follows law, not contract.** A contract can allocate ownership, but it does not change who counts as an inventor under patent law.
- **Assignment wording matters.** In US law, the Stanford v. Roche decision (2011) highlighted the difference between a present assignment ("hereby assigns") and a promise to assign in the future. A promise to assign may leave title with the inventor until a further act is completed. Other jurisdictions have different formalities.
- **Employees and contractors.** Ownership of what employees and contractors create depends on employment law and written assignments. Some jurisdictions give employee inventors statutory rights, including compensation. Supplier staff, subcontractors, and freelance developers each need a valid chain of title to the party delivering the IP.
- **Public funding.** Government- or university-funded work can bring retained rights for the funder (for example under Bayh-Dole in the US).
- **Recordation.** Assignments and exclusive licenses may need to be recorded in local registries to be effective against third parties.

### Architecture as an IP Boundary

The way a product is partitioned determines how much each tier must reveal and how much each tier can protect.

#### Disclosure Depth by Supply Model

| Model | What the buyer discloses | What the supplier discloses | IP implications |
| --- | --- | --- | --- |
| **Black box (functional specification)** | Requirements, interface, performance targets | Datasheet, test results, interface description | Supplier keeps design secrets; buyer has little ability to second-source or modify |
| **Gray box (interface plus verification access)** | Requirements, interface, test criteria | Interface data, reliability evidence, selected design review access | Balanced exposure; useful for regulated products |
| **Build-to-print** | Full drawings, materials, tolerances, and sometimes process | Manufacturing know-how only | Buyer owns the design; supplier's process know-how needs separate protection |
| **Glass box / open design** | Full design | Full design, source, process, and test data | Maximum transparency and portability; maximum leakage and ownership disputes |

#### Principles

- **Place IP boundaries on stable interfaces.** If a module's internal design is the supplier's secret and the interface is documented, the buyer can replace or compete the module without exposing either side's internals. This also limits the effect of component obsolescence or supplier exit.
- **Treat the interface specification as a distinct asset.** Decide who owns the ICD, whether it is confidential, and whether other suppliers may implement it. A proprietary interface can function as lock-in. A published or standardized interface reduces lock-in but may be subject to SEPs.
- **Keep differentiating logic in the tier that wants to own it.** Putting a differentiating algorithm in supplier-owned firmware transfers bargaining power to the supplier. Placing it in OEM-controlled software on a standard hardware platform keeps control.
- **Minimize the information crossing each boundary.** Share the least detail that still allows the supplier to perform, and use staged disclosure as qualification progresses.
- **Plan for partitioning of regulated or export-controlled technology.** Modular boundaries can separate controlled content from commercial content.

#### Cumulative Leakage Exposure

If $q_j$ is the probability that recipient $j$ leaks or misuses a given secret in a period, and recipients are treated as independent, the probability of at least one leak among $n$ recipients is:

$$P_{leak} = 1 - \prod_{j=1}^{n}\left(1 - q_j\right)$$

**Example**

With five recipients, each at a hypothetical $q = 0.02$: $P_{leak} = 1 - 0.98^{5} \approx 0.096$, or about 9.6%. Cutting the recipient count to two gives $1 - 0.98^{2} \approx 0.040$, or about 4.0%. The values of $q$ are illustrative and rarely measurable, and independence is a simplification. Leaks are often correlated through shared sub-suppliers or personnel [Inference]. The qualitative lesson is that each added recipient increases exposure.

### Contract Instruments Across Tiers

```mermaid
flowchart TD
    A["Pre-contract: NDA and evaluation agreement"] --> B["Supply or development agreement"]
    B --> C["IP schedule: background IP list"]
    B --> D["Foreground IP clause: ownership and license-back"]
    B --> E["Technical data package and escrow"]
    B --> F["IP indemnity and warranty"]
    C --> G["Flow-down to sub-tier suppliers"]
    D --> G
    E --> G
    F --> G
    G --> H["Audit, records, and change control"]
    H --> I["Exit: transition license, data return, survival clauses"]
```

| Instrument or clause | Purpose | Cross-tier consideration |
| --- | --- | --- |
| **NDA / evaluation agreement** | Protects early disclosures during qualification | Should cover affiliates and sub-tiers that may receive information; define permitted purpose and return or destruction |
| **IP schedule** | Lists each party's background IP used in the project | Prevents later claims that foreground IP is really background IP, or the reverse |
| **Foreground ownership clause** | States who owns deliverables, improvements, data, and tooling | Must align with what sub-tiers actually assign upward |
| **License grants** | Define field, territory, term, exclusivity, and sublicensing | Must allow sublicensing to customers, contract manufacturers, and service providers where needed |
| **Have-made rights** | Allow third-party manufacture on the licensee's behalf | Critical for second sourcing |
| **Technical data rights** | Specify access to drawings, source, process data | Needed to keep production alive if a supplier exits |
| **Tooling clause** | Assigns ownership, location, marking, and release of tools | Prevents tooling from becoming a hostage during disputes |
| **Escrow and release triggers** | Provide access to critical data on insolvency or discontinuance | Release triggers should be objective; the escrow content should be verified |
| **IP warranty and indemnity** | Allocate third-party infringement risk | Caps and exclusions often shrink at each tier, creating gaps |
| **Open-source and third-party component clause** | Requires disclosure and license compliance | Requires SBOM delivery and flow-down |
| **Flow-down clause** | Imposes equivalent terms on sub-tiers | Without it, protections stop at the first contract boundary |
| **Audit rights** | Verify compliance with confidentiality and license terms | Needs reasonable scope to protect the supplier's other customers |
| **Change of control and assignment** | Control what happens if a party is acquired | Prevents a competitor from acquiring a supplier's license position |
| **Survival and exit terms** | Keep key rights alive after termination | Confidentiality, licenses needed to support fielded products, and spares access |

### Licensing Structures and Pass-Through

#### Grant Dimensions

| Dimension | Options | Cross-tier concern |
| --- | --- | --- |
| **Exclusivity** | Exclusive, sole, non-exclusive | Exclusivity can limit a supplier's other customers and may attract competition law scrutiny |
| **Field of use** | Defined by product, industry, or application | Disputes arise when a product straddles fields |
| **Territory** | Country, region, worldwide | Must cover where products are made, sold, and serviced |
| **Term** | Fixed, perpetual, life-of-program | Long-lived products need license terms that outlast production |
| **Sublicensing** | Prohibited, permitted to affiliates, permitted to customers or manufacturers | Essential for pass-through to the tiers above and below |
| **Transferability** | Assignable, non-assignable, assignable with the business | Interacts with change of control |
| **Consideration** | Lump sum, running royalty, per-unit fee, cross-license | Affects cost structure and cash flow |

#### Pass-Through and Exhaustion

- **Pass-through.** A license to a Tier 1 supplier does not automatically protect the OEM or the end customer. Check whether the license covers sales of the licensed products, the OEM's use and resale, and the OEM's rights to have the products made elsewhere.
- **Exhaustion.** In many jurisdictions an authorized sale of a patented item limits the patent holder's ability to control that item afterward. In the US, Quanta v. LG (2008) treated authorized sales of components that substantially embody a patent as exhausting patent rights in the downstream product, and Impression Products v. Lexmark (2017) held that US patent exhaustion applies to authorized sales abroad. In the EU, exhaustion is generally regional. Jurisdictions differ, and contract terms and structure can change the outcome, so treat these as starting points.
- **Component versus end-product licensing.** A component maker with a license covering its chips may or may not protect the module, system, and end-product makers. The structure of the license, not just the existence of a license, controls the answer.

#### Royalty Stacking and Licensing Level

When several parties each hold rights that read on the same product, the total royalty burden is the sum of the individual ones. For $m$ royalty-bearing licenses with per-unit royalties $r_k$ and unit price $P$, the royalty stack is:

$$s = \frac{\sum_{k=1}^{m} r_k}{P}$$

A percentage royalty is $r_k = \rho_k B_k$, with rate $\rho_k$ and royalty base $B_k$. The choice of base can change the cost by a large factor.

**Example**

A 3% royalty applied to a $400 end product costs $12.00 per unit. The same 3% applied to a $20 module costs $0.60 per unit. This is why the **licensing level** (component, module, or end product) and the royalty base definition are among the most negotiated terms. For standards-essential patents the right licensing level is contested among industry participants, courts, and regulators, and outcomes vary by jurisdiction [Unverified for any specific case].

A lump sum versus running royalty decision depends on volume. With a lump-sum fee $L$ and running royalty $r$ per unit, the break-even volume is:

$$N^{*} = \frac{L}{r}$$

A $600,000 lump sum against a $1.20 per-unit royalty breaks even at 500,000 units.

**Example**

The following script builds a small IP bill of materials, computes the royalty stack, flags lines needing action, and compares a lump-sum license with a running royalty. Tier 0 denotes the OEM.

```python
price = 400.00

ipbom = [
    # (item, tier, source, per_unit_royalty, flag)
    ("Cellular modem SEP license",   1, "licensed",       6.00, ""),
    ("Video codec pool license",     1, "licensed",       0.60, ""),
    ("RTOS runtime license",         2, "licensed",       1.20, ""),
    ("Connector design license",     2, "licensed",       0.45, ""),
    ("Network stack (GPL-2.0)",      3, "open-source",    0.00, "copyleft obligations on distribution"),
    ("Bootloader (supplier-owned)",  3, "supplier-owned", 0.00, "no source access or escrow"),
    ("Application firmware",         0, "own",            0.00, ""),
]

total = sum(row[3] for row in ipbom)
stack = total / price

print(f"Total per-unit royalties: ${total:.2f}")
print(f"Royalty stack: {stack:.2%} of unit price")
print("Items needing action:")
for item, tier, source, royalty, flag in ipbom:
    if flag:
        print(f"  - {item} [Tier {tier}]: {flag}")

lump, rate, volume = 600_000, 1.20, 800_000
print(f"RTOS breakeven volume: {lump / rate:,.0f} units")
print(f"At {volume:,} units: running ${rate * volume:,.0f} vs lump ${lump:,.0f}")
```

**Output**

```text
Total per-unit royalties: $8.25
Royalty stack: 2.06% of unit price
Items needing action:
  - Network stack (GPL-2.0) [Tier 3]: copyleft obligations on distribution
  - Bootloader (supplier-owned) [Tier 3]: no source access or escrow
RTOS breakeven volume: 500,000 units
At 800,000 units: running $960,000 vs lump $600,000
```

At the forecast volume the lump sum is cheaper, but it commits cash early and carries forecast risk. Prices, royalties, and volumes in this example are hypothetical.

### Trade Secret and Confidential Information Management

Trade secret protection depends on keeping information secret through reasonable measures. Disclosure to suppliers is normal, but it must be controlled. Legal frameworks include the US Defend Trade Secrets Act, the EU Trade Secrets Directive, and the TRIPS Agreement baseline for undisclosed information, with national variations.

#### Practices

- **Classify information.** Distinguish public, internal, confidential, and restricted categories, and define which can leave the company.
- **Need-to-know and staged disclosure.** Release information as qualification advances, not at the first contact.
- **Marking and logging.** Mark confidential documents and keep disclosure logs listing what was shared, with whom, and under which agreement.
- **Clean teams.** Use segregated personnel for sensitive exchanges, such as joint cost analysis or competitor-adjacent work, to limit exposure and antitrust risk.
- **Secure data rooms.** Use access-controlled, logged repositories instead of unmanaged email.
- **Sub-tier control.** Require suppliers to impose equivalent confidentiality terms on their own suppliers and employees.
- **Process know-how protection.** A supplier's process parameters may be the supplier's secret even in a build-to-print design. Draw this line in the contract.
- **Employee mobility.** Departing staff carry knowledge. Use exit procedures and reasonable restrictive covenants where lawful, noting that enforceability varies widely by jurisdiction.
- **Reverse engineering.** Reverse engineering of a lawfully acquired product is generally permitted under trade secret law in many jurisdictions unless restricted by contract, and contract enforceability varies. Use patents and contract terms where this risk matters.
- **Residuals clauses.** Understand the scope before accepting them. A broad residuals clause can undercut secrecy.
- **Whistleblower notices.** In the US, certain agreements with employees and contractors need the statutory immunity notice to preserve some trade secret remedies. Verify the current requirements.

**Example**

An OEM shares a board design with a Tier 1 for build-to-print manufacturing. The OEM:

1. Signs an NDA that names the permitted purpose and the Tier 1's affiliates and sub-tiers.
2. Delivers only the fabrication data needed, withholding firmware source and algorithm documentation.
3. Releases the sensitive bill of materials only to the purchasing team under a logged data-room entry.
4. Retains title to tooling and requires marking.
5. Requires deletion or return of data at project close.

### Joint Development and Collaborative R&D

Joint development combines background IP from several parties, creates foreground IP, and often involves public disclosure in standards bodies or publications.

#### Key Issues

- **Inventor and contributor records.** Keep contemporaneous records (lab notebooks, repositories, invention disclosures) to establish who contributed what.
- **Publication and patent timing.** Public disclosure before filing can destroy novelty in jurisdictions with strict novelty rules. Some jurisdictions offer a limited grace period, but you cannot rely on one everywhere.
- **Joint-ownership exploitation rules.** If ownership is joint, the contract should specify who may practice, license, enforce, and bear costs, since default rules differ by country.
- **Grant-backs and improvements.** Define how improvements to the other party's background IP are handled.
- **Competition law.** Exclusive grant-backs, no-challenge clauses, field restrictions, and exclusivity can raise competition law issues in some jurisdictions (for example under EU and US rules). Check the current text of applicable rules.
- **Standards participation.** Contributing to a standard can create disclosure and FRAND licensing commitments for essential patents.
- **Termination.** Specify what happens to foreground IP, licenses, data, and ongoing patent prosecution when the collaboration ends.
- **Government or university involvement.** Funding bodies may retain rights or approval powers over the results.

### Technical Data, Tooling, and Continuity

#### Tooling

Tooling represents capital and know-how. Typical protections include:

- Written ownership and marking requirements.
- A schedule of where the tooling is kept and who insures it.
- Release rights if the supplier is insolvent, in breach, or discontinues the product.
- Restrictions on using the buyer's tooling for the supplier's other customers.

#### Design Data Escrow and Second Sourcing

| Mechanism | Description | Caveat |
| --- | --- | --- |
| **Source code and design data escrow** | Deposit with a neutral agent and release on defined triggers | Verify the deposit is complete and builds; escrow without verification often fails when needed |
| **Step-in rights** | Customer may take over or direct production under defined conditions | Needs practical access to materials, equipment, and expertise |
| **Second-source licenses** | Licenses allowing another party to make the product | Often include royalties and technical assistance obligations |
| **Last-time-buy and spares rights** | Right to buy or make final stock and service parts | Supports long-lived products |

#### Insolvency and Change of Control

In some jurisdictions, statutory protections help licensees keep using licensed IP if a licensor goes bankrupt. In the US, Section 365(n) of the Bankruptcy Code lets licensees of certain IP (patents, copyrights, trade secrets) elect to retain their rights, while trademark licenses are treated differently. The Tempnology decision (Mission Product Holdings v. Tempnology, 2019) held that rejecting a trademark license in bankruptcy does not rescind the license. Rules differ elsewhere, so do not assume equivalent protection abroad. Change-of-control clauses and anti-assignment provisions determine what happens if a licensor or licensee is acquired.

#### Government and Defense Data Rights

Government contracts often use defined categories of rights in technical data and software, for example unlimited, government purpose, and limited or restricted rights under US defense regulations (the DFARS technical data and software clauses). The category depends on funding source and markings. Suppliers who fail to mark properly or to segregate privately funded technology may lose protection. Check the current regulation and contract text.

### Software, Firmware, and Open Source

Software IP travels with the product, and license obligations attach to the party that distributes the software.

| License family | Typical obligations | Cross-tier concern |
| --- | --- | --- |
| **Permissive (MIT, BSD, Apache-2.0)** | Attribution and notices; Apache-2.0 includes a patent grant with a termination provision for patent litigants | Notice compilation across all tiers |
| **Weak copyleft (LGPL, MPL)** | Share modifications of the covered component; allow replacement or relinking under certain conditions | Linking method and delivery format matter |
| **Strong copyleft (GPL)** | Provide corresponding source when distributing object code, under the same license | Firmware from a Tier 2 supplier may carry obligations the OEM triggers when shipping |
| **Network copyleft (AGPL)** | Source obligations can also be triggered by network use | Relevant for connected products and services |
| **Proprietary / commercial** | Per-unit, per-seat, or site fees; field and copy restrictions | Sublicensing to the OEM's customers needs explicit rights |

#### Controls

- **SBOM exchange.** Require each tier to deliver a software bill of materials in a recognized format (SPDX and CycloneDX are widely used) that identifies components, versions, and licenses.
- **Provenance and chain of title.** Require representations about code origin, contractor contributions, and use of generated or third-party code.
- **Flow-down.** Make license compliance, notices, and source-offer duties contractual requirements for sub-tiers.
- **Release gating.** Verify license compatibility and obligations before shipping, not after.
- **Binary and firmware ownership.** Decide who holds source, build environment, signing keys, and update rights, since these determine long-term support ability.
- **Export and security obligations.** Cryptographic features and security patching duties may carry regulatory implications.

### Standards-Essential Patents and Patent Pools

When a product implements a technical standard (for example wireless communication or video coding), patents essential to the standard may be held by many parties.

- **FRAND commitments.** Standards bodies typically require participants to declare essential patents and commit to licensing on fair, reasonable, and non-discriminatory terms. The meaning of FRAND is contested and outcomes vary by jurisdiction.
- **Patent pools.** Pools aggregate rights from many holders and offer a combined license, which can reduce transaction costs. Terms vary by pool.
- **Who takes the license.** The party that implements the standard at each tier may be a target. Component makers, module makers, and end-product makers each have different exposure, and contracts should state which party takes which licenses and whether exhaustion or pass-through covers the others.
- **Disclosure and cost visibility.** OEMs should require suppliers to disclose royalty-bearing technology in modules so that total stack cost is visible at design time.

### Infringement Risk, Indemnities, and Defense Control

A patent holder can often sue any party that makes, uses, sells, or imports an infringing product, so the OEM may be named even if the infringing technology sits three tiers down.

#### Clearance Practices

- Run freedom-to-operate analysis at design gates for novel features, with depth proportional to risk.
- Require suppliers to disclose known third-party IP concerns and any licensed content.
- Track notice letters and claims centrally.
- Use defensive publication, cross-licenses, or membership in defensive patent networks where they fit the strategy.
- Consider IP insurance, noting that coverage terms and exclusions vary.

#### Typical Indemnity Terms

| Element | Common treatment | Cross-tier concern |
| --- | --- | --- |
| **Scope** | Supplier defends and pays for third-party IP claims arising from the supplied product | Scope may exclude the supplier's own sub-tier components |
| **Exclusions** | Buyer-provided specifications, unauthorized modifications, combinations, use outside intended purpose | "Combination" exclusions can swallow the protection in system products |
| **Caps** | Fixed amounts or multiples of contract value | Caps can be lower than the damages that reach the OEM |
| **Remedies** | Procure a license, modify to be non-infringing, or refund | Redesign may be impossible or may require recertification |
| **Defense control and cooperation** | Indemnitor controls the defense; indemnitee cooperates | Several parties may want control of the same case |
| **Notice** | Prompt notice is required | Late notice can reduce rights |

#### Indemnity Chain Gaps

If tier $k$ faces exposure $L_k$ and receives an indemnity cap $C_k$ from its own supplier, the loss it retains is:

$$R_k = L_k - \min(L_k, C_k)$$

**Example**

Hypothetical infringement claim of $5,000,000 against the OEM, with caps shrinking up the chain:

| Party | Exposure passed to it | Indemnity cap from its supplier | Retained loss |
| --- | --- | --- | --- |
| OEM | $5,000,000 | $2,000,000 (from Tier 1) | $3,000,000 |
| Tier 1 | $2,000,000 | $1,000,000 (from Tier 2) | $1,000,000 |
| Tier 2 | $1,000,000 | $250,000 (from Tier 3) | $750,000 |
| Tier 3 | $250,000 | None | $250,000 |

The retained losses sum to the original $5,000,000. The party with the least control over the technology, the OEM, absorbs the largest share. This arithmetic assumes every indemnity responds in full and ignores exclusions, insolvency, and collection risk, all of which can make real outcomes worse.

### Trademarks, Branding, and Counterfeits

- **Brand licensing.** Suppliers may need limited trademark licenses to mark parts or packaging, with quality control rights retained by the brand owner.
- **Ingredient branding.** A Tier 2 or Tier 3 supplier's brand may appear in the end product. Contracts should set usage rules and approval rights.
- **Private label and white label.** Specify who owns packaging, artwork, and trade dress.
- **Overruns and surplus.** Contract manufacturers can produce extra units. Require destruction, reporting, or buy-back so that unauthorized units do not reach the market.
- **Gray-market and counterfeit exposure.** Monitor for diversion of genuine goods and for counterfeit copies, and use authorized channels, serialization, and traceability where appropriate.
- **Design rights.** Registered designs protect appearance, and suppliers who produce tooling for the OEM's industrial design should be bound not to reuse it.

### Cross-Border and Regulatory Considerations

- **Territoriality.** Patents, designs, and trademarks are national or regional rights. Coverage must exist where the product is made, sold, and used.
- **Local law differences.** Employee invention rules, moral rights in copyright, restrictions on non-competes, and rules on technology transfer contracts vary by country.
- **Export controls and technology transfer.** Sharing technical data or source code across borders, including with foreign national employees in some regimes, may require licenses or screening (for example under US export control regulations). Control status can attach to the technical data itself.
- **Local manufacturing conditions.** Joint ventures, localization requirements, and government procurement rules can affect IP ownership and disclosure. Assess these risks before entering a market.
- **Enforcement environments.** The practical strength of enforcement varies, so protection planning should include contractual, technical, and operational measures as well as legal rights.
- **Data and privacy overlays.** Product telemetry and service data may carry privacy and data localization obligations that interact with data ownership clauses.

### IP Governance Process and the IP Bill of Materials

#### Minimum IP Register Data Model

| Attribute | Purpose |
| --- | --- |
| BOM line, part number, or software component | Link to the product structure |
| Owner and tier | Identify who holds title |
| Source type (own, licensed, supplier-owned, open source, joint) | Identify the legal basis of use |
| License reference and key terms (field, territory, term, sublicensing, assignment) | Show actual rights |
| Royalty terms and base | Support stack calculations |
| Confidentiality level and disclosure log | Track secrecy exposure |
| Continuity provisions (escrow, step-in, second-source rights) | Show resilience |
| Open-source obligations and notices | Support compliance |
| Warranty and indemnity coverage | Support risk decisions |
| Review date and responsible owner | Keep data current |

#### Integration Into the Product Lifecycle

1. **Concept and architecture.** Choose partitioning with IP boundaries in mind and identify likely third-party IP.
2. **Supplier selection.** Evaluate IP terms, continuity risk, and sub-tier disclosure alongside price and quality.
3. **Contracting.** Execute NDA, supply and IP terms, and flow-down requirements before substantive disclosure.
4. **Design review gates.** Check FTO, license compatibility, royalty stack, and open-source obligations.
5. **Release to production.** Confirm tooling ownership, escrow deposits, SBOM delivery, and marking.
6. **Sustainment.** Keep the register current as suppliers change, products are revised, or licenses approach expiry.
7. **End of life.** Preserve rights needed for spares and repair, archive records, and handle data return or destruction.

### End-to-End Scenario

**Example**

An OEM develops a connected industrial sensor. A Tier 1 builds the main board, a Tier 2 supplies a wireless module with firmware, and a Tier 3 supplies a custom sensing element made with a proprietary material formulation.

1. **Architecture.** The OEM separates the product into a sensing module, a radio module, and an OEM-owned application layer. The interfaces are documented in ICDs. The OEM's differentiating analytics runs in the application layer on a standard processor platform.
2. **Pre-contract.** The OEM signs NDAs naming affiliates and sub-tiers, and shares the sensing requirements in staged detail.
3. **Tier 3 agreement.** The Tier 3 supplier keeps ownership of the material formulation as background IP and grants the Tier 2 and OEM a non-exclusive license to use the sensing element. The OEM obtains a continuity package: last-time-buy rights, a transition license for a second source, and a release trigger on insolvency.
4. **Tier 2 agreement.** The wireless module is catalog-based. The Tier 2 supplier owns the firmware, delivers an SBOM, and warrants the open-source components. The OEM identifies a copyleft component and confirms the compliance path before shipping.
5. **Tier 1 agreement.** The board is build-to-print. The OEM owns the design and tooling. The Tier 1 keeps its assembly process know-how as background IP. The Tier 1 gives have-made rights to the OEM so that production can be moved if needed.
6. **Royalty and standards.** The radio standard carries essential patents. The agreements state that the Tier 2 supplier takes the module-level licenses and warrants that the licensed scope covers sales to the OEM and the OEM's customers. The OEM tracks the total royalty stack per unit and uses the figure in pricing.
7. **Clearance.** The team runs a freedom-to-operate review on the novel analytics method and files its own patent application before any publication.
8. **Indemnity.** The OEM compares the indemnity caps in each agreement and requires the Tier 2 supplier to raise its cap because the module is the main royalty-bearing technology.
9. **Disruption.** In year six the Tier 3 supplier is acquired by a competitor of the OEM. Change-of-control and continuity provisions let the OEM invoke the second-source license and place a last-time buy. Because the sensing element sat behind a documented interface, qualification of the alternate source required no change to the application layer.
10. **Governance.** The IP register is updated and the case is recorded with cost and schedule actuals.

### Metrics and KPIs

| Metric | Definition | Use |
| --- | --- | --- |
| **IP register coverage** | Share of BOM lines (hardware and software) with a documented owner and license basis | Visibility |
| **Unlicensed or unclear-title lines** | Count of lines without confirmed rights | Legal exposure |
| **Royalty stack per unit** | Total royalties divided by unit price | Cost visibility |
| **Continuity coverage** | Share of critical single-source items with escrow, step-in, or second-source rights | Supplier-exit resilience |
| **Open-source compliance rate** | Share of releases passing license review before ship | Software risk |
| **Flow-down coverage** | Share of tier-2 and tier-3 suppliers bound by equivalent IP and confidentiality terms | Cross-tier protection |
| **Indemnity gap** | Largest retained loss across the chain for a reference claim | Risk allocation |
| **Disclosure log completeness** | Share of confidential disclosures with a logged agreement and recipient | Trade secret defensibility |
| **Time to contract** | Days from supplier selection to signed IP terms | Process speed |
| **Claims and notices open and aged** | Count and age of unresolved IP claims | Responsiveness |

### Pitfalls and Best Practices

**Pitfalls**

- Disclosing detailed design information before an NDA and IP terms are signed.
- Assuming that a license to one tier covers the OEM or the customers.
- Leaving ownership of improvements and sideground IP undefined.
- Using "agree to assign" language where a present assignment is needed.
- Accepting joint ownership without defining who may exploit, license, and enforce.
- Ignoring firmware and open-source obligations embedded in supplier modules.
- Leaving tooling ownership and location undocumented.
- Relying on escrow that was never verified.
- Accepting indemnity caps and exclusions without comparing them to realistic exposure.
- Treating the royalty stack as a purchasing detail rather than a design-time cost.
- Failing to pass obligations to sub-tiers with no direct contract.
- Overlooking export control and cross-border transfer rules for shared technical data.
- Neglecting change-of-control and insolvency scenarios.

**Best Practices**

- Align architecture with IP strategy by keeping interfaces stable and placing differentiating logic in the tier that wants to own it.
- Build and maintain an IP bill of materials that mirrors the product BOM.
- Use a template library of NDAs, IP schedules, license terms, and flow-down clauses, with negotiated deviations tracked.
- Stage disclosures, log them, and limit recipients.
- Require SBOMs and open-source disclosure from every software-bearing supplier.
- Secure continuity rights for single-source and critical items before dependency becomes lock-in.
- Review royalty stack and licensing level at design gates.
- Compare indemnity caps along the chain and negotiate the largest gaps first.
- Keep contemporaneous invention and contribution records.
- Coordinate with legal counsel across the jurisdictions where products are made and sold.

**Conclusion**

Intellectual property across tiers is the legal and informational counterpart of the physical supply chain. Each interface in the product is also a boundary where ownership, license scope, confidentiality, and liability change hands. Because protections often stop at the first contract boundary, they must be carried deliberately through flow-down clauses, shared registers, and consistent definitions of background and foreground IP. Architecture shapes the outcome. Modular partitioning with documented interfaces limits disclosure, allows supplier substitution, and keeps differentiating IP where the owner can control it, while integral, opaque designs concentrate risk and dependency. Organizations that map IP to the product structure, quantify royalty and indemnity exposure, and secure continuity rights early can treat IP as a managed asset instead of discovering its gaps during a dispute or supplier failure.

**Related Topics**

- Supplier Tiering, Visibility, and Sub-Tier Transparency
- Modular and Platform Product Architecture
- Interface Control Documents and Interface Standardization
- Standards-Essential Patents, FRAND, and Patent Pools
- Open-Source Software Compliance and SBOM Management
- Trade Secret Protection and Information Security in Supplier Networks
- Technology Transfer, Licensing, and Competition Law
- Supplier Insolvency, Escrow, and Business Continuity
- Contract Manufacturing, Tooling Ownership, and Build-to-Print Agreements
- Export Controls and Cross-Border Technical Data Transfer
- Counterfeit Prevention and Brand Protection in Supply Networks