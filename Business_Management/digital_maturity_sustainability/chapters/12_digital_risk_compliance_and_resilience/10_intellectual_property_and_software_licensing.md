## Intellectual Property and Software Licensing


### Definitions and Scope

**Intellectual property (IP)** is a category of legal rights over creations of the mind. In software and digital contexts, IP determines who may copy, modify, distribute, run, and commercialize code, data, models, designs, and brands. **Software licensing** is the legal instrument by which a rights holder grants others defined permissions (and imposes defined conditions) over software without transferring ownership. A license is a grant of permission, not a sale of the underlying rights.

This topic sits within digital risk, compliance, and resilience because IP failures produce concrete operational harm: injunctions that force product withdrawal, damages and audit penalties, loss of exclusivity, contamination of proprietary code by restrictive licenses, and invalidation of acquisitions during due diligence.

**Key Points**

- Ownership and license rights are separate: an organization can use software it does not own, and can own software it is not permitted to distribute.
- Most digital products combine layers of IP: copyright in code, patents in methods, trademarks in names, trade secrets in algorithms, and contractual rights in data.
- Law varies by jurisdiction. This material is general technical and compliance reference, not legal advice, and counsel should confirm treatment in any specific case.

### Why It Matters for Digital Maturity and Sustainability

- **Digital maturity:** Mature organizations treat IP as a managed asset class. They maintain inventories of software assets, open source components, and licensed data, and embed license checks into engineering pipelines instead of discovering problems at audit or acquisition.
- **Resilience:** Dependence on a single proprietary vendor, or on an open source project with a changed license, creates continuity risk. Escrow arrangements, exit clauses, and permissive-license alternatives are resilience controls.
- **Sustainability:** Software reuse through open source reduces duplicated engineering effort and compute. Right-sizing licenses, retiring shelfware, and consolidating entitlements reduce cost and the footprint of unused infrastructure. Open standards and right-to-repair-style access to software support longer hardware and software lifecycles.
- **Compliance:** Software audits by vendors, export controls, sanctions, and regulation on AI training data make licensing a regulated and contractual obligation, not only an engineering preference.

### Core Forms of Intellectual Property

| IP Type | What It Protects | Typical Digital Application | Typical Duration |
| --- | --- | --- | --- |
| Copyright | Original expression fixed in a medium (source code, object code, documentation, UI text, media) | Code, documentation, databases (structure), creative assets | Life of author plus decades, or a fixed term for corporate works; varies by jurisdiction |
| Patent | Novel, non-obvious, useful inventions | Technical methods, algorithms with technical effect, hardware designs | Commonly 20 years from filing; varies by jurisdiction |
| Trademark | Source-identifying signs | Product names, logos, domain-related branding | Renewable indefinitely while in use |
| Trade secret | Confidential information with economic value kept under reasonable secrecy measures | Proprietary algorithms, model weights, unreleased source code, training data recipes | Indefinite while secrecy is maintained |
| Database and data rights | Investment in data collections (in some jurisdictions) and contractual data terms | Curated datasets, licensed data feeds | Varies; the EU has a sui generis database right |
| Industrial design | Visual appearance | Interface and device appearance | Varies |

#### Copyright in Software

Copyright generally attaches automatically on creation. Protection covers the expression of code but not underlying ideas, algorithms as abstract concepts, or functional methods of operation (the treatment of APIs and interfaces has been contested in courts and varies by jurisdiction). Each copy, modification, or distribution made without permission can infringe, which is why software licenses are the main mechanism enabling lawful use.

#### Patents and Software

Software patentability differs sharply by jurisdiction. Some systems require a technical effect or exclude programs "as such," while others allow broader claims subject to eligibility tests. Patent risk in software is typically managed through freedom-to-operate analysis, defensive patent pools, and license clauses that grant or retaliate on patent rights.

#### Trade Secrets

Trade secret protection depends on active measures: access controls, confidentiality agreements, need-to-know policies, and logging. Publishing source code under an open source license, or leaking it, ends secrecy for that material.

### Ownership and Assignment

Ownership of code is determined by authorship plus contract, and the default rules are frequently surprising.

| Scenario | Typical Default (jurisdiction dependent) | Risk Control |
| --- | --- | --- |
| Employee writes code within job scope | Employer owns it (work made for hire or equivalent) | Employment agreement with explicit IP assignment |
| Contractor or freelancer writes code | Contractor often retains copyright absent written assignment | Written assignment clause or work-for-hire agreement |
| External contributor to an open source project | Contributor retains copyright; project receives a license | Contributor License Agreement (CLA) or Developer Certificate of Origin (DCO) |
| Jointly developed software | Co-ownership rules vary and can restrict unilateral licensing | Joint development agreement defining ownership and exploitation |
| AI-generated output | Authorship and ownership rules are unsettled and vary by jurisdiction [Unverified: confirm current guidance from relevant copyright offices and case law] | Policy on AI tool use; human authorship and review documentation |

**Key Points**

- Verify assignment in writing for every contractor, agency, and acquired codebase.
- Moral rights, where recognized, may not be assignable and may need waivers.
- Employee invention and open source contribution policies should be explicit about personal and side projects.

### Software License Models

#### Proprietary Licensing

The vendor retains ownership and grants limited use rights under an End User License Agreement (EULA) or negotiated enterprise agreement. Typical grant dimensions are shown below.

| Dimension | Examples |
| --- | --- |
| Metric | Per user (named or concurrent), per device, per core or processor, per transaction, per revenue band, per instance |
| Scope | Internal business use, affiliates, subsidiaries, outsourcers and contractors |
| Territory | Global or restricted regions |
| Term | Perpetual, subscription, or term-limited |
| Deployment | On-premises, private cloud, public cloud, hosted by third party |
| Restrictions | No reverse engineering, no sublicensing, no benchmarking publication, no use for competing products |

#### Subscription and SaaS Terms

Software as a Service (SaaS) is usually governed by a subscription agreement rather than a license to copies of software, because the customer does not receive the code. Key contract topics are service levels, data ownership and portability, security obligations, sub-processor use, termination assistance, and liability caps.

#### Open Source Licensing

The Open Source Initiative's Open Source Definition and the Free Software Foundation's four freedoms describe licenses that permit use, study, modification, and redistribution. Licenses differ mainly in the obligations attached to redistribution.

| Category | Examples | Core Obligation | Impact on Proprietary Code |
| --- | --- | --- | --- |
| Permissive | MIT, BSD-2/3-Clause, Apache-2.0, ISC | Preserve copyright and license notices; Apache-2.0 adds an express patent grant, patent retaliation, and change-notice and NOTICE-file requirements | Generally compatible with proprietary distribution |
| Weak copyleft | LGPL-2.1/3.0, MPL-2.0, EPL-2.0 | Modifications to the licensed component (file- or library-level) must be shared under the same terms; linking rules apply | Proprietary code can usually coexist if boundaries are respected |
| Strong copyleft | GPL-2.0, GPL-3.0 | Derivative or combined works distributed to others must be licensed under the GPL, with source offer | Distribution of combined work can force source disclosure |
| Network copyleft | AGPL-3.0 | Extends copyleft to users interacting with modified software over a network | Offering modified software as a network service can trigger source obligations |
| Source-available | BSL, SSPL, Elastic License 2.0, Commons Clause variants | Custom restrictions, often on offering the software as a competing service | Not OSI-approved open source in most cases; terms must be read individually |
| Public domain dedication | CC0, Unlicense | Minimal or none (enforceability of dedication varies by jurisdiction) | Few constraints |

Important distinctions:

- **Distribution trigger:** GPL-family obligations generally arise on distribution (conveying) to others, not on internal use. AGPL adds network interaction as a trigger.
- **Linking and derivative works:** Whether dynamic or static linking creates a derivative work is a legal question where interpretation varies, and organizations typically adopt conservative internal policy rather than rely on a narrow reading.
- **Dual licensing:** Some projects offer a copyleft license and a commercial license, and the commercial license removes copyleft obligations for a fee.
- **License changes:** Projects can relicense future releases (several well-known infrastructure projects have moved from permissive to source-available terms). Previously released versions generally stay under the license they were published with, but ongoing maintenance and security patches may not.

#### License Compatibility

```mermaid
flowchart LR
    A["Permissive: MIT, BSD, Apache-2.0"] --> B["Weak Copyleft: LGPL, MPL"]
    A --> C["Strong Copyleft: GPL"]
    B --> C
    C --> D["Network Copyleft: AGPL"]
    A --> E["Proprietary Distribution"]
    B --> E
    C -. "Incompatible when distributed combined" .-> E
    D -. "Incompatible when offered as service" .-> E
```

The arrows show the general direction in which code can be combined: permissive code can generally be incorporated into more restrictive licensed works, but not the reverse. Specific version pairings have known incompatibilities (for example, Apache-2.0 with GPL-2.0-only, though Apache-2.0 is generally treated as compatible with GPL-3.0). Compatibility conclusions should be verified per license version and per use case.

### Licenses for Non-Code Assets

| Asset | Common Instruments | Notes |
| --- | --- | --- |
| Documentation and media | Creative Commons (CC BY, CC BY-SA, CC BY-NC, CC0) | The NC (non-commercial) and ND (no derivatives) elements restrict commercial and derivative use; CC licenses are not recommended by their steward for software code |
| Fonts and icons | Font-specific licenses (for example SIL Open Font License), commercial font EULAs | Embedding and web-serving rights are often licensed separately |
| Datasets | Open Data Commons licenses, CC licenses, bespoke data agreements | Data rights may include contractual limits independent of copyright |
| AI models and weights | Permissive, custom "open weights" licenses, research-only, responsible AI licenses | Many "open" model licenses include use restrictions, user-count thresholds, or acceptable-use policies that differ from OSI open source |

### Software Asset Management (SAM) and License Compliance

**Software Asset Management** is the practice of managing the lifecycle of software entitlements and deployments to control cost, risk, and compliance. ISO/IEC 19770-1 provides a process framework for IT asset management.

#### Effective License Position

The core compliance calculation compares what is owned (entitlement) with what is used (deployment):

$$\text{Compliance Gap} = D - E$$

where $D$ is measured deployment or consumption and $E$ is the entitlement under the applicable license metric. A positive gap indicates a shortfall and potential liability, while a negative gap indicates unused entitlement (shelfware).

A simple estimate of audit exposure is:

$$\text{Exposure} = (D - E)^{+} \times P_{list} \times (1 + M)$$

where $(D - E)^{+}$ is the positive shortfall, $P_{list}$ is the unit price used by the vendor to calculate true-up, and $M$ is any back-maintenance or penalty multiplier in the contract. This is a planning heuristic and actual exposure depends entirely on contract terms.

**Example:** An organization is entitled to 500 processor-core licenses but measured deployment is 560 cores after a virtualization migration, with list price of $2,000 per core and an assumed 20% back-maintenance uplift:

$$\text{Exposure} = (560 - 500) \times 2000 \times 1.20 = 144{,}000$$

#### Common Compliance Risk Drivers

- Virtualization and cloud migration that change the counted metric (for example, per-core counting across a cluster rather than a single host)
- Failover, disaster recovery, and test environments that were not licensed
- Mergers, divestitures, and reorganizations that change who is an "affiliate"
- Outsourcer and contractor use outside the license scope
- Shelfware and over-purchase, a cost rather than a legal risk
- Indirect or multiplexed access, where users reach a system through another application (a contested area in some vendor contracts)

#### SAM Process

```mermaid
flowchart TD
    A["Discover: Inventory deployments and usage"] --> B["Normalize: Map to publishers, products, metrics"]
    B --> C["Reconcile: Compare against entitlements and contracts"]
    C --> D{"Gap Found?"}
    D -- "Shortfall" --> E["Remediate: Uninstall, purchase, or renegotiate"]
    D -- "Surplus" --> F["Optimize: Reharvest, downsize, or retire"]
    D -- "Balanced" --> G["Report and Monitor"]
    E --> G
    F --> G
    G --> H["Contract Renewal and Governance Review"]
    H --> A
```

### Open Source Governance

#### Open Source Program Office (OSPO) Responsibilities

- Define policy on permitted, restricted, and prohibited licenses by usage context (internal tool, distributed product, SaaS, embedded)
- Maintain approval workflows for new dependencies
- Manage contribution policy and CLA or DCO requirements
- Track security and license status of dependencies
- Engage with upstream communities

#### Example License Policy Matrix

| License Class | Internal Tool | Distributed Product | SaaS Product |
| --- | --- | --- | --- |
| Permissive | Allowed | Allowed with notice obligations | Allowed |
| Weak copyleft | Allowed | Review for linking and modification | Allowed with review |
| Strong copyleft (GPL) | Allowed | Prohibited or architecture review | Review (no distribution trigger, but verify) |
| Network copyleft (AGPL) | Review | Prohibited or architecture review | Prohibited or legal approval |
| Source-available | Review | Legal review | Legal review (competing-service restrictions) |
| No license or unknown | Prohibited | Prohibited | Prohibited |

The absence of a license does not mean permission. Under default copyright law, code without a license generally cannot be lawfully copied or modified, except as permitted by statutory exceptions.

#### Software Bill of Materials (SBOM)

An **SBOM** is a machine-readable inventory of components in a software artifact, including names, versions, suppliers, and relationships. Two widely used formats are SPDX (ISO/IEC 5962) and CycloneDX. SBOMs support license compliance, vulnerability response, and regulatory and procurement requirements in some jurisdictions and sectors.

Minimal CycloneDX-style fragment (illustrative):

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "components": [
    {
      "type": "library",
      "name": "example-lib",
      "version": "2.4.1",
      "purl": "pkg:npm/example-lib@2.4.1",
      "licenses": [{ "license": { "id": "Apache-2.0" } }]
    }
  ]
}
```

SPDX license identifiers allow consistent tagging in source files:

```text
// SPDX-License-Identifier: Apache-2.0
// SPDX-FileCopyrightText: 2026 Example Organization
```

#### Automating License Checks in a Pipeline

```bash
# Generate an SBOM from a project directory (tool availability and flags vary by version)
syft dir:. -o cyclonedx-json > sbom.cdx.json

# Scan for licenses and fail the build on prohibited ones (illustrative tool usage)
scancode --license --json-pp licenses.json ./src
```

```python
import json

PROHIBITED = {"AGPL-3.0-only", "AGPL-3.0-or-later", "SSPL-1.0", "GPL-3.0-only", "GPL-3.0-or-later"}

def check_sbom(path: str) -> list[str]:
    with open(path) as f:
        bom = json.load(f)
    violations = []
    for comp in bom.get("components", []):
        for lic in comp.get("licenses", []):
            lic_id = lic.get("license", {}).get("id")
            if lic_id in PROHIBITED:
                violations.append(f'{comp["name"]}@{comp.get("version", "?")}: {lic_id}')
    return violations

if __name__ == "__main__":
    problems = check_sbom("sbom.cdx.json")
    if problems:
        print("License policy violations:")
        for p in problems:
            print(" -", p)
        raise SystemExit(1)
    print("No prohibited licenses found.")
```

**Output** (illustrative)

```text
License policy violations:
 - legacy-report-engine@1.9.0: AGPL-3.0-only
```

**Key Points**

- Automated scanners report probable licenses and can misidentify or miss them (dual-licensed packages, license text in nonstandard files, transitive dependencies). Scan output needs human review for policy-relevant findings.
- The prohibited list above is an example. Actual policy depends on product architecture and distribution model, and should be set with legal counsel.

### Cloud, SaaS, and AI-Specific Considerations

#### Cloud Licensing

- Bring-your-own-license (BYOL) versus license-included models change cost and compliance accounting.
- Some vendors apply different rules to dedicated hosts, shared tenancy, or specific cloud providers [Unverified: terms are vendor- and date-specific; verify against the current contract and product-use rights].
- Managed services built on open source projects may be offered under licenses that differ from the upstream project.

#### Generative AI and IP Risk

| Risk Area | Description | Mitigation |
| --- | --- | --- |
| Training data provenance | Models trained on copyrighted or restricted data may expose developers and users to claims; litigation and legislation are evolving [Unverified: legal outcomes remain unsettled and vary by jurisdiction] | Document data sources, honor opt-out and licensing terms, prefer licensed or permissively licensed corpora |
| Output similarity | Generated code or content may reproduce licensed material | Enable code-referencing or duplicate-detection filters where offered; review outputs |
| Ownership of outputs | Rights in AI-assisted work may be limited or unclear | Maintain human creative contribution and records |
| Confidentiality | Prompts may disclose trade secrets or personal data to external providers | Use enterprise terms with no-training commitments, redact sensitive inputs, restrict approved tools |
| Model license terms | Weights released under custom licenses with use restrictions | Review acceptable-use clauses before integration |
| Vendor indemnities | Some providers offer IP indemnification for outputs under conditions | Read scope, exclusions, and required configuration |

The EU AI Act includes obligations on providers of general-purpose AI models relating to copyright policy and training content summaries. [Unverified: application dates and implementation details have been subject to guidance and proposed adjustment; confirm the current schedule.]

### Contract Terms That Affect Risk and Resilience

| Clause | Risk Addressed | Considerations |
| --- | --- | --- |
| IP indemnification | Third-party infringement claims | Scope, caps, exclusions (modifications, combinations), defense control |
| Warranty of title and non-infringement | Defective rights | Often limited or disclaimed in standard terms |
| Source code escrow | Vendor failure or discontinuation | Release conditions, verification of escrow deposit, update frequency |
| Audit rights | Vendor ability to verify usage | Notice period, frequency, scope, cost allocation, confidentiality |
| Termination and exit assistance | Lock-in and continuity | Data export formats, transition services, post-termination access period |
| Change-of-control and assignment | Mergers and restructuring | Consent requirements, fees triggered by change of control |
| Limitation of liability | Cost of failure | Caps, carve-outs for IP indemnity and data breach |
| Export control and sanctions | Cross-border use | Classification, restricted parties, encryption controls |
| Data rights | Use of customer data for vendor purposes | Training use, aggregation, ownership of derived data |

### Governance Model

```mermaid
flowchart TD
    A["Board and Executive Oversight: IP risk appetite"] --> B["IP and Licensing Governance Committee"]
    B --> C["Legal: contracts, IP strategy, disputes"]
    B --> D["Engineering: OSPO, secure development, SBOM"]
    B --> E["Procurement and SAM: entitlements, renewals, audits"]
    B --> F["Security and Compliance: export, privacy, third-party risk"]
    C --> G["Policies and Standards"]
    D --> G
    E --> G
    F --> G
    G --> H["Controls: approvals, scanning, inventory, training"]
    H --> I["Monitoring and Internal Audit"]
    I --> A
```

#### Key Controls

- Authoritative inventory of owned IP, licensed software, open source components, and datasets
- Written IP assignment for all employees, contractors, and acquired code
- Dependency approval workflow with automated license and vulnerability scanning
- Contract repository with obligation tracking (renewal dates, audit rights, term limits)
- Periodic effective license position reconciliation for high-risk vendors
- Training for engineers on open source obligations, AI tool use, and confidentiality
- Documented vendor-audit response procedure with legal involvement before data is shared
- Acquisition due diligence covering code provenance, open source composition, and third-party claims

### Handling a Vendor License Audit

1. **Acknowledge and route:** Route all audit notices to a designated owner (legal, procurement, SAM) and avoid ad hoc responses from technical staff.
2. **Review the contract:** Confirm the audit clause, notice requirements, scope, frequency, and confidentiality terms.
3. **Preserve and gather data:** Collect deployment data, entitlement records, and purchase history under legal direction.
4. **Self-assess first:** Compute an internal effective license position before sharing data externally.
5. **Control the scope:** Provide data that the contract requires, using agreed tools and methods.
6. **Negotiate the outcome:** Shortfalls are commonly resolved through commercial settlement, often involving a future purchase or migration, rather than only retrospective penalties.
7. **Fix root cause:** Update processes, tooling, and architecture to prevent recurrence.

### Common Pitfalls

- Assuming a package is safe because it is "free" or publicly visible, without reading its license
- Treating internal use of AGPL or GPL components the same as distribution, or the reverse, without analysis
- Missing transitive dependencies that bring in restricted licenses
- Failing to obtain written assignment from contractors and agencies
- Pasting proprietary code or confidential data into unapproved external AI tools
- Counting licenses by user when the metric is by processor or core, especially after virtualization or cloud migration
- Ignoring the terms of open weights AI models and datasets because they are labeled "open"
- Relying on a vendor's sales representative's verbal statements instead of contract language
- Leaving expired, unpaid, or unrenewed support with no plan for unpatched software
- Neglecting trademark and brand usage when distributing forks or derivatives

### Limitations and Caveats

IP law, case law, and regulation differ by jurisdiction and are changing, particularly for AI training data, AI-generated works, API copyrightability, and open source license enforcement. License text controls over any summary, and different versions of the same license can have materially different terms. Scanning and SBOM tools have error rates and require human validation. The calculation formulas and policy matrices above are planning aids and must be adapted to actual contract terms and legal advice.

**Conclusion**

Managing intellectual property and software licensing requires treating legal rights as operational data: knowing what the organization owns, what it is permitted to use, and under which conditions. Mature practice combines clear ownership through written assignment, an inventory of entitlements and components, automated policy enforcement in development pipelines, contract terms that protect continuity, and governance that links legal, engineering, procurement, and security. This reduces infringement, audit, and acquisition risk, strengthens resilience against vendor and license changes, and lowers waste from unused entitlements.

**Related Topics**

- Open source program office design and metrics
- SBOM generation, exchange, and regulatory requirements
- Software asset management tooling and ISO/IEC 19770
- Third-party and vendor risk management
- Source code escrow and technology continuity planning
- AI governance, training data provenance, and model licensing
- Export controls, sanctions, and cross-border technology transfer
- Technology due diligence in mergers and acquisitions
- Data licensing, data sharing agreements, and data sovereignty
- Software supply chain security and dependency management