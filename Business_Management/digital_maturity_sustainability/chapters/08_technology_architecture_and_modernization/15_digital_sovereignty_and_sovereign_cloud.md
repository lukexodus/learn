## Digital Sovereignty and Sovereign Cloud


### Overview

**Digital sovereignty** is the capacity of a state, organization, or individual to exercise meaningful control over its digital assets (data, infrastructure, software, identities, and algorithms) and over the legal, operational, and technical conditions under which they are used. It means keeping the ability to choose, to control, and to obtain recourse, not isolation from global technology.

A **sovereign cloud** is a cloud service designed, operated, and governed so that the customer or its jurisdiction retains verifiable control over where data resides, who can access it, which laws can compel access, and how operations are carried out. There is no single universal definition, and vendors, regulators, and standards bodies use the term differently. Any claim of "sovereign" should therefore be tested against explicit, written requirements.

In the context of Digital Maturity & Sustainability, this topic matters because it:

- Determines **who ultimately controls** critical public and private services when legal, commercial, or geopolitical conditions change.
- Shapes **compliance posture** under data protection, sectoral, and national-security rules that restrict where data may be processed and who may access it.
- Affects **resilience**, since dependence on a few foreign-controlled providers can expose services to price changes, policy changes, sanctions, or service suspension.
- Carries **cost and sustainability trade-offs**: sovereign options may have lower scale efficiency and higher unit cost, but they can build local skills, local industry, and longer hardware and software lifecycles.
- Requires **strategic clarity**: sovereignty is a spectrum of controls matched to data and workload criticality, not a binary property of a provider.

### Core Concepts

| Concept | Definition | Why it matters |
| --- | --- | --- |
| Data residency | Physical or geographic location where data is stored and processed | Necessary for many requirements, but not sufficient for control |
| Data localization | A legal requirement that certain data stay within a territory | Binding constraint, varies by country and sector |
| Data sovereignty | Data is subject to the laws of the jurisdiction where it is collected or held | Raises the question of which laws actually apply to the provider |
| Jurisdictional control | Which legal systems can compel a provider, operator, or parent company to disclose data or suspend service | Depends on provider ownership and corporate structure, not only on data location |
| Extraterritorial law | A national law that claims reach over entities or data outside its borders | Can apply to a provider's data in any region |
| Operational sovereignty | Control over who administers, supports, and monitors the service (personnel location, nationality, vetting) | Closes the "administrator access" gap |
| Technical sovereignty | Ability to inspect, operate, modify, and replace the technology stack | Strongly tied to open standards and open source |
| Strategic autonomy | Capacity to act independently of single external suppliers or states for critical capabilities | Policy-level goal behind many sovereign cloud programs |
| Customer-managed key (CMK / BYOK) | Customer controls the key hierarchy, often inside the provider's key management service | Improves control, but the provider's service still operates the key store |
| External key management (HYOK / EKM) | Keys are held outside the provider's infrastructure and consulted on demand | Strongest key custody, adds availability dependency |
| Confidential computing | Hardware-based trusted execution environments that protect data while in use, verified by remote attestation | Addresses the "data in use" exposure |
| Air-gapped / disconnected cloud | A cloud environment with no connection to the public internet or the provider's global control plane | Highest isolation, highest operational burden |
| Trusted operator / licensed technology model | A locally owned and governed entity operates technology licensed from a foreign provider | Separates operational control from technology origin, with residual dependency |
| Sovereignty washing | Marketing a service as sovereign without verifiable controls | A common procurement risk |
| Kill switch risk | A dependency (license server, remote management plane, update channel) that could be used to disable services | Must be mapped and mitigated |

#### Residency, Sovereignty, and Control Are Different Things

Three questions must be answered separately:

1. **Where** is the data? (residency)
2. **Who** can access or compel access to it? (jurisdiction and operations)
3. **Who** can keep the service running or switch it off? (technology and supply chain)

Storing data in a local data center operated by a provider that is subject to a foreign legal regime answers the first question but may leave the second and third open. [Whether a given provider is legally compellable under a foreign law is a legal question that depends on corporate structure, contracts, and the law concerned, so obtain qualified legal advice.]

### Dimensions of Sovereignty

A practical assessment splits sovereignty into dimensions that can be scored and managed independently. The European Commission's Cloud Sovereignty Framework, published for its own cloud procurement, uses eight sovereignty objectives and graded assurance levels, and the model below mirrors that structure for organizational use [framework details and level names may change, so verify against the current publication].

| Dimension | Question it answers | Typical controls |
| --- | --- | --- |
| Strategic | Who owns and governs the provider, and how dependent is the customer on it? | Ownership transparency, supplier diversification, exit rights, multi-source strategy |
| Legal and jurisdictional | Which legal systems can compel access or suspension? | Contract law choice, provider ownership review, transfer impact assessment, legal opinion |
| Data and AI | Where are data, models, prompts, logs, and metadata stored and processed? | Residency enforcement, encryption, key custody, in-jurisdiction backup, AI inference location |
| Operational | Who operates, supports, and monitors the service? | Personnel location and vetting, just-in-time privileged access, customer approval workflow, audit logs |
| Supply chain | Where do hardware, firmware, and software components come from? | Hardware provenance, SBOMs, firmware integrity, trusted vendors, component diversity |
| Technology | Can the stack be inspected, operated independently, and replaced? | Open standards, open source stack, documented APIs, portability, reference implementations |
| Security and compliance | Does the service meet recognized security and assurance requirements? | National or sector certification, independent audits, incident reporting |
| Sustainability | What are the environmental and social impacts of the service? | Energy efficiency, renewable sourcing, hardware lifecycle, local value creation |

**Assurance levels** express how strongly each dimension is enforced, for example from 0 (no sovereignty guarantee, standard commercial service) up to 4 (full sovereignty with the customer or its jurisdiction holding decisive control and no foreign-law exposure). Defining levels per dimension, and requiring minimum levels per data class, is more useful than a single yes/no label.

### Drivers and Threat Model

| Driver / risk | Description | Example mitigation |
| --- | --- | --- |
| Foreign-law access | Law-enforcement or intelligence access laws of another country apply to a provider or its parent, regardless of data location | Provider selection by ownership and jurisdiction, customer-held keys, contractual notification and challenge duties |
| Regulatory transfer limits | Data protection regimes restrict transfers to countries without adequate protection | Transfer mechanisms, transfer impact assessments, localization |
| Sanctions and export controls | Services, hardware, or software can be withdrawn from a country, sector, or customer | Mapped dependencies, alternative suppliers, escrow, local capability |
| Service suspension and policy change | A provider changes terms, pricing, features, or availability | Contractual protections, portability, tested exit |
| Concentration | A few providers hold a large share of critical workloads | Diversification, concentration metrics, mandatory exit plans |
| Administrator access | Provider personnel with privileged access sit outside the customer's jurisdiction | Operational controls, customer lockbox, confidential computing |
| Metadata and telemetry leakage | Logs, support tickets, billing records, and diagnostics leave the approved region | Telemetry residency settings, local observability stack |
| Control-plane dependency | A global management plane or identity service can affect local workloads | Local control planes, disconnected operation modes |
| Supply-chain compromise | Backdoored hardware, firmware, or software dependencies | Provenance, attestation, independent testing, component diversity |
| AI-specific exposure | Prompts, training data, and model weights processed outside the jurisdiction | In-jurisdiction inference, open-weight models, data minimization, no provider retention of prompts |
| Loss of skills | Organization can no longer operate or evaluate the technology | Local training, in-house platform team, open skills |

**Expected-loss framing.** Treat sovereignty investment as risk reduction:

$$E[L] = \sum_{r \in R} P_r \times I_r$$

where $R$ is the set of adverse events (compelled foreign access, service suspension, unilateral policy change), $P_r$ is the probability of event $r$ over the planning horizon, and $I_r$ is its impact. Probabilities are subjective estimates, so use ranges and document assumptions [Inference].

**Example (illustrative numbers):**

| Event | $P_r$ | $I_r$ |
| --- | --- | --- |
| Compelled foreign access to data | 0.02 | 5,000,000 |
| Service suspension (sanctions or dispute) | 0.01 | 20,000,000 |
| Unilateral policy or price change | 0.10 | 1,000,000 |

$$E[L] = 0.02 \times 5{,}000{,}000 + 0.01 \times 20{,}000{,}000 + 0.10 \times 1{,}000{,}000 = 400{,}000$$

If a sovereign design lowers $E[L]$ to 120,000, the reduction is $\Delta E[L] = 280{,}000$. The **sovereignty premium** is:

$$\text{Premium} = \frac{C_{sov} - C_{base}}{C_{base}} \times 100$$

With a base annual cost of 2,000,000 and a sovereign annual cost of 2,700,000, the premium is 35%, or 700,000 extra per year. On expected loss alone, $\Delta E[L] = 280{,}000 < \Delta C = 700{,}000$, so the premium is not justified economically. Non-monetary factors (legal prohibition, public trust, mandate, mission criticality) often dominate, which is why sovereignty requirements are usually set as **minimum levels per data class** and not as pure cost optimization.

### Regulatory and Policy Landscape

Requirements vary by jurisdiction and change over time, and this section is not legal advice. Verify current texts with qualified counsel.

| Area | Examples (non-exhaustive) | Relevance |
| --- | --- | --- |
| EU data protection | GDPR transfer rules (adequacy decisions, standard contractual clauses, binding corporate rules), Schrems II judgment (2020) and transfer impact assessments, EU-US Data Privacy Framework (adopted 2023, legal durability has been challenged, verify current status) | Conditions for moving personal data outside the EU |
| EU cloud and data rules | Data Act (applicable from September 2025, includes cloud switching rights and phased elimination of switching charges, verify dates), NIS2, DORA (ICT third-party risk and exit strategies for financial entities, applicable from January 2025), AI Act | Switching, resilience, third-party risk, AI obligations |
| EU certification and frameworks | EUCS cloud certification scheme (sovereignty requirements were contested and the scheme's status has been uncertain, verify), EU Cloud Sovereignty Framework, Gaia-X trust framework and labels, European data spaces, a Cloud and AI Development Act proposal [verify status] | Evolving assurance criteria |
| National cloud assurance | France SecNumCloud (ANSSI), Germany C5 (BSI), Japan ISMAP, Australia IRAP, Korea CSAP, US FedRAMP | National security and assurance baselines, some including protection from non-domestic legal reach |
| Philippines | Data Privacy Act of 2012 (Republic Act No. 10173), National Privacy Commission guidance, accountability for personal information transferred to third parties including across borders, government Cloud First Policy issued by the DICT (data classification and deployment-model guidance) [verify current circulars] | Baseline for personal data and public-sector cloud adoption |
| ASEAN and APEC | ASEAN Model Contractual Clauses and ASEAN Data Management Framework, APEC and Global Cross-Border Privacy Rules | Cross-border data flow mechanisms |
| Other national regimes | Data localization or export-assessment rules in several countries (for example India, China, Indonesia, Vietnam) | Binding constraints on location and transfer, details vary |
| Extraterritorial access laws | US CLOUD Act (2018) and national intelligence and law-enforcement laws in several countries | A provider subject to such a law may be compellable for data it controls, regardless of storage location |

**Practical compliance baseline:** classify data, record lawful basis and transfer mechanism for every cross-border flow, perform transfer impact assessments where required, keep a register of providers and sub-processors with their ownership and jurisdiction, and review contracts when laws or provider structures change.

### Sovereign Cloud Models

Sovereign cloud is a **spectrum** of offerings.

| Model | Description | Sovereignty strength | Feature breadth | Cost | Operational burden |
| --- | --- | --- | --- | --- | --- |
| Standard public cloud region | Global provider, customer chooses a region | Low (residency only, provider global operations and jurisdiction) | Highest | Lowest | Low |
| Public cloud with regional commitments | Residency guarantees, regional support options, data boundaries | Low to moderate | High | Low to moderate | Low |
| Public cloud with sovereign controls | Customer-managed or external keys, restricted-access operations, in-region telemetry, sometimes confidential computing | Moderate | High | Moderate | Moderate |
| Hyperscaler-operated sovereign region | Dedicated regions or partitions with separate governance, local staff, and local legal entity | Moderate to high [depends on legal structure, verify per offering] | Moderate to high | Moderate to high | Low to moderate |
| Trusted operator / licensed technology | A locally owned and governed operator runs licensed foreign technology | High on operations and jurisdiction, residual technology dependency | Moderate | Moderate to high | Low to moderate |
| Locally owned and operated provider | Domestic or regional provider using its own or open-source stack | High | Narrower | Moderate to high | Moderate |
| Private or on-premises cloud, open-source stack | Customer-operated infrastructure and platform | Highest control | Lowest by default | Highest at small scale | High |
| Air-gapped or classified enclave | Disconnected environment for the most sensitive workloads | Highest isolation | Lowest | Highest | Highest |
| Government or community cloud | Shared national or sector cloud governed by public bodies | High, depends on governance | Moderate | Shared cost | Moderate |

Representative examples of provider categories include hyperscaler sovereign offerings, partner-operated joint ventures (in France and Germany for example), and regional providers such as OVHcloud, STACKIT, Scaleway, and IONOS, together with open-stack initiatives such as Sovereign Cloud Stack [non-exhaustive, ownership structures and offerings change frequently, so verify current details before selection].

The strongest legal protection usually comes from **ownership and governance**, not from technology alone. Evaluate who owns the operating entity, who can instruct it, and what law applies to its parent and suppliers.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" role="img" aria-label="Sovereign control layers (svg_diagram)">
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">Sovereign Control Layers (svg_diagram)</text>
<rect x="40" y="55" width="640" height="50" rx="6" fill="#e6eefc" stroke="#333333" />
<text x="360" y="77" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Jurisdiction and Governance</text>
<text x="360" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ownership, applicable law, contracts, oversight, certification</text>
<rect x="40" y="115" width="640" height="50" rx="6" fill="#e6eefc" stroke="#333333" />
<text x="360" y="137" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Operations and Support Access</text>
<text x="360" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">in-jurisdiction staff, vetting, just-in-time access, customer approval, audit logs</text>
<rect x="40" y="175" width="640" height="50" rx="6" fill="#fdf3e3" stroke="#333333" />
<text x="360" y="197" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Identity and Key Custody</text>
<text x="360" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">customer-held identity provider, external key manager, split knowledge</text>
<rect x="40" y="235" width="640" height="50" rx="6" fill="#fdf3e3" stroke="#333333" />
<text x="360" y="257" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Data Plane</text>
<text x="360" y="275" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">residency, encryption at rest and in transit, confidential computing, local backup and DR</text>
<rect x="40" y="295" width="640" height="50" rx="6" fill="#e9f5e9" stroke="#333333" />
<text x="360" y="317" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Platform and Software</text>
<text x="360" y="335" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">open standards, open source stack, portable APIs, local observability</text>
<rect x="40" y="355" width="640" height="40" rx="6" fill="#e9f5e9" stroke="#333333" />
<text x="360" y="372" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Infrastructure and Supply Chain</text>
<text x="360" y="388" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hardware provenance, firmware integrity, power, facilities</text>
<line x1="740" y1="375" x2="740" y2="70" stroke="#333333" marker-end="url(#sv_arr)" />
<text x="790" y="215" font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle" transform="rotate(90 790 215)">control and legal exposure matter more</text>
<text x="840" y="215" font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle" transform="rotate(90 840 215)">toward the top layers</text>
</svg>

**Layer responsibilities**

- **Jurisdiction and governance:** the layer that decides whether the other controls are enforceable. Includes provider ownership, applicable law, contractual protections, oversight, and certification.
- **Operations and support access:** limits who inside the provider can touch customer environments, under what approval, and with what logging.
- **Identity and key custody:** keeps the customer's identity provider and encryption keys under the customer's own control.
- **Data plane:** enforces residency, encryption, backup location, and protection of data in use.
- **Platform and software:** the stack the workload runs on. Open standards and open source make it inspectable and replaceable.
- **Infrastructure and supply chain:** facilities, hardware, and firmware, including provenance and integrity.

### Placement Decision Flow

```mermaid
flowchart TD
    A[New workload or dataset] --> B[Classify data and legal exposure]
    B --> C{Subject to localization or sector rule?}
    C -- Yes --> D{Foreign-law access risk acceptable?}
    C -- No --> E{Business-critical or high strategic value?}
    D -- No --> F[Local sovereign cloud, private or air-gapped stack]
    D -- Yes --> G[Global cloud with sovereign controls and customer-held keys]
    E -- Yes --> H[Public cloud with residency commitments, portability and tested exit]
    E -- No --> I[Standard public cloud region with baseline controls]
    F --> J[Define key custody, operator vetting and in-jurisdiction DR]
    G --> J
    H --> J
    I --> J
    J --> K[Encode as policy as code and verify continuously]
    K --> L[Review on schedule and after legal, vendor or geopolitical events]
    L --> B
```

### Technical Control Patterns

| Control area | Pattern | Notes |
| --- | --- | --- |
| Data classification | Tag every dataset with a class (for example general, sensitive, restricted) that maps to a minimum assurance level per sovereignty dimension | Classification must be machine-readable to be enforceable |
| Residency enforcement | Organization-wide policies that deny resource creation outside approved regions (cloud organization policies, allowed-location policies, service control policies) | Global services and control planes may be exempt, so residency of metadata needs separate verification |
| Key custody | Customer-managed keys, external key managers, split knowledge and dual control, hardware security modules under customer control | Defines who can decrypt, see the dedicated section below |
| Data in use | Confidential computing with remote attestation | Reduces provider-administrator exposure, does not remove hardware-vendor trust |
| Identity | Customer-owned identity provider, federation to the cloud, no provider-global administrator identities, strong authentication for privileged roles | Identity is a control point for every other layer |
| Operations | Personnel residency or vetting requirements, just-in-time privileged access with customer approval, customer lockbox, session recording | Verify through audit evidence, not marketing claims |
| Telemetry and metadata | Keep logs, metrics, traces, support tickets, and billing exports in the approved region, with a local observability stack | Metadata can reveal sensitive information about data and activity |
| Network | Private connectivity, local DNS and certificate authorities where required, in-jurisdiction content delivery | Avoid hidden dependencies on global network services |
| Backup and DR | Backup and disaster recovery sites within the same jurisdiction, with separate keys and operators where feasible | A "sovereign" primary with an out-of-jurisdiction backup defeats the purpose |
| Platform | Open standards and open-source building blocks (Kubernetes, OpenStack, Ceph, PostgreSQL, Keycloak, OpenTelemetry, open key management such as OpenBao) | Lowers dependence on a single supplier's proprietary stack |
| Data sharing | Data spaces with usage-control connectors (for example Eclipse Dataspace Components, International Data Spaces concepts) | Keeps data under the owner's policy while it is shared |
| AI workloads | In-jurisdiction inference and training, no provider retention of prompts or outputs, open-weight models where licensing allows, controlled embeddings and vector stores | Embeddings are tied to the model that produced them, so model choice affects switching cost |
| Supply chain | SBOMs, signed artifacts, hardware provenance review, firmware integrity checks, vendor diversity | Applies to hardware and software |
| Exit and portability | Documented, tested exit plan, open data formats, abstraction at proprietary boundaries | Reduces vendor lock-in, which is the condition where switching suppliers is prohibitively costly |

### Key Management in Depth

Key custody is the most concrete technical lever for data sovereignty because encryption converts the question "who can read the data" into "who controls the keys."

#### Envelope Encryption and Key Hierarchy

A **data encryption key (DEK)** encrypts the data, and a **key encryption key (KEK)** wraps the DEK:

$$C = \text{Enc}_{DEK}(M), \qquad W = \text{Enc}_{KEK}(DEK)$$

where $M$ is plaintext, $C$ is ciphertext, and $W$ is the wrapped DEK, stored alongside $C$. Decryption requires an authorized unwrap operation by whoever controls the KEK. **Cryptographic erasure** means destroying the KEK so that all wrapped DEKs, and therefore the data they protect, become unrecoverable, provided no plaintext copies of the DEKs or data exist elsewhere.

#### Custody Models

| Model | Who holds the KEK | Provider can decrypt without customer action? | Key trade-off |
| --- | --- | --- | --- |
| Provider-managed keys | Provider's key service | Yes | Simplest, weakest custody |
| Customer-managed keys in provider KMS | Customer controls policy and rotation, provider infrastructure stores the key | Technically yes, subject to provider controls and contracts | Better governance, residual provider trust |
| Customer-supplied or imported keys | Customer generates key material and imports it into the provider's service | Provider holds a copy while it is in use | Customer keeps an original, but the provider's service operates on it |
| External key manager (HYOK) | Key service outside the provider's infrastructure, consulted on every unwrap | No, provider must call the external service | Strongest custody, availability and latency depend on the external system |
| Split knowledge and dual control | Key shares held by separate parties, quorum required | Not without quorum | Strong against single-party compromise, needs ceremony and operational discipline |

**Threshold secret sharing.** A $(k,n)$ scheme splits a key into $n$ shares such that any $k$ shares reconstruct it and any $k-1$ shares reveal nothing about it (Shamir's scheme provides this information-theoretically). Such a scheme tolerates the loss of up to $n-k$ shares and the compromise of up to $k-1$ shares. For example, a $(3,5)$ scheme tolerates 2 lost shares and 2 compromised shares.

**Operational caveats**

- An external key manager becomes a **critical dependency**: if it is unavailable, the data is unavailable. Design for redundancy within the jurisdiction.
- Lost keys mean lost data. Test recovery procedures and keep key backups under dual control.
- Key control does not protect data while it is being processed in plaintext in a provider's memory unless confidential computing is used.
- Maintain **crypto-agility** (the ability to change algorithms and key sizes) so that long-lived data can migrate to post-quantum algorithms [timelines are uncertain].

### Confidential Computing

**Confidential computing** uses hardware-based **trusted execution environments (TEEs)** to isolate workloads and their memory from the host operating system, hypervisor, and provider administrators, and uses **remote attestation** so that a verifier can confirm which code is running on genuine hardware before releasing keys to it. Implementations include CPU-based technologies (such as AMD SEV-SNP, Intel TDX, and Arm CCA) and GPU-based confidential computing for accelerated and AI workloads [availability and feature sets vary by vendor and generation].

Benefits and limits:

- It reduces exposure to provider administrators and co-tenants, and it allows key release to be conditioned on attested measurements.
- The **hardware vendor remains a root of trust**, so it does not eliminate supply-chain or jurisdictional dependency by itself.
- TEEs have had side-channel and implementation vulnerabilities, so treat them as one layer of defense in depth and not as an absolute guarantee [protection level varies by technology and version].
- Attestation policy and verifier infrastructure must be under the customer's control for the guarantee to be meaningful.

### Worked Examples

#### Workload Sovereignty Manifest

A machine-readable declaration lets placement rules be checked automatically. Field names are organization-defined and the schema is illustrative.

**Example**

```yaml
workload:
  name: citizen-records-portal
  classification: restricted
  region: eu-central-1
  key_custody: customer_external
  operator_personnel: in_jurisdiction
  telemetry_regions: [eu-central-1]
  backup_regions: [eu-west-3]
```

#### Policy as Code: Placement Check

The following Open Policy Agent (Rego) policy evaluates the manifest above. Syntax varies by OPA version.

**Example**

```rego
package sovereignty.placement

import rego.v1

allowed_regions := {
    "restricted": {"eu-central-1", "eu-west-3"},
    "sensitive": {"eu-central-1", "eu-west-3", "eu-west-1"},
}

deny contains msg if {
    w := input.workload
    permitted := allowed_regions[w.classification]
    not w.region in permitted
    msg := sprintf("%s: region %s is not permitted for %s data", [w.name, w.region, w.classification])
}

deny contains msg if {
    w := input.workload
    w.classification == "restricted"
    w.key_custody != "customer_external"
    msg := sprintf("%s: restricted data requires customer-held external keys", [w.name])
}

deny contains msg if {
    w := input.workload
    permitted := allowed_regions[w.classification]
    some loc in w.telemetry_regions
    not loc in permitted
    msg := sprintf("%s: telemetry region %s is outside the permitted set", [w.name, loc])
}

deny contains msg if {
    w := input.workload
    permitted := allowed_regions[w.classification]
    some loc in w.backup_regions
    not loc in permitted
    msg := sprintf("%s: backup region %s is outside the permitted set", [w.name, loc])
}
```

For the manifest above, all four rules produce no denials. Changing `key_custody` to `provider_managed` triggers the second rule, and adding `us-east-1` to `backup_regions` triggers the fourth.

#### Cloud-Level Residency Guardrail

An AWS Organizations service control policy can deny API actions outside approved regions. Equivalent controls exist elsewhere (for example allowed-locations policies in Azure and resource location constraints in Google Cloud). Exempted global services and exact action lists vary by provider and over time.

**Example**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DenyOutsideApprovedRegions",
      "Effect": "Deny",
      "NotAction": [
        "iam:*",
        "organizations:*",
        "route53:*",
        "route53domains:*",
        "cloudfront:*",
        "sts:*",
        "support:*",
        "budgets:*",
        "account:*"
      ],
      "Resource": "*",
      "Condition": {
        "StringNotEquals": {
          "aws:RequestedRegion": ["eu-central-1", "eu-west-3"]
        }
      }
    }
  ]
}
```

The exempted services run through global control planes, so this guardrail restricts where regional resources can be created but does not by itself guarantee that all metadata and control-plane processing stay in the approved regions. Verify those separately with the provider and through contract.

#### Sovereignty Assessment Model

The following dependency-free Python script scores options on the eight sovereignty dimensions, applies minimum-level gates per data class, and finds the cheapest eligible option. Scores (0 to 4), weights, thresholds, and cost indices are illustrative and organization-defined. This is a decision-support heuristic, not an industry standard [Inference: scores are judgment-based].

**Example**

```python
WEIGHTS = {
    "strategic": 0.10, "legal": 0.20, "data": 0.20, "operational": 0.15,
    "supply_chain": 0.10, "technology": 0.10, "security": 0.10,
    "sustainability": 0.05,
}
assert abs(sum(WEIGHTS.values()) - 1.0) < 1e-9

# Minimum score per dimension required for each data class
REQUIREMENTS = {
    "general": {},
    "sensitive": {"legal": 2, "data": 3},
    "restricted": {"legal": 3, "data": 3, "operational": 3},
}

# name: (scores on 0-4 scale, relative annual cost index)
OPTIONS = {
    "Standard global region": (
        {"strategic": 1, "legal": 1, "data": 2, "operational": 1,
         "supply_chain": 1, "technology": 2, "security": 3, "sustainability": 2},
        100),
    "Global cloud with sovereign controls": (
        {"strategic": 1, "legal": 2, "data": 3, "operational": 2,
         "supply_chain": 1, "technology": 2, "security": 3, "sustainability": 2},
        115),
    "Local sovereign cloud": (
        {"strategic": 3, "legal": 4, "data": 4, "operational": 3,
         "supply_chain": 2, "technology": 2, "security": 3, "sustainability": 2},
        135),
    "Private open-source stack": (
        {"strategic": 4, "legal": 4, "data": 4, "operational": 4,
         "supply_chain": 3, "technology": 4, "security": 2, "sustainability": 2},
        160),
}


def weighted(scores: dict) -> float:
    return sum(WEIGHTS[d] * scores[d] for d in WEIGHTS)


def eligible(scores: dict, data_class: str) -> bool:
    return all(scores[d] >= minimum
               for d, minimum in REQUIREMENTS[data_class].items())


for name, (scores, cost) in OPTIONS.items():
    flags = " ".join(
        f"{c}={'yes' if eligible(scores, c) else 'no'}" for c in REQUIREMENTS
    )
    print(name)
    print(f"  weighted score : {weighted(scores):.2f} / 4.00")
    print(f"  weakest link   : {min(scores.values())}")
    print(f"  cost index     : {cost}")
    print(f"  eligible       : {flags}")
    print()

print("Cheapest eligible option per data class")
for data_class in REQUIREMENTS:
    candidates = [(cost, name) for name, (scores, cost) in OPTIONS.items()
                  if eligible(scores, data_class)]
    cost, name = min(candidates)
    print(f"  {data_class:<10} : {name} (cost index {cost})")
```

**Output**

```text
Standard global region
  weighted score : 1.55 / 4.00
  weakest link   : 1
  cost index     : 100
  eligible       : general=yes sensitive=no restricted=no

Global cloud with sovereign controls
  weighted score : 2.10 / 4.00
  weakest link   : 1
  cost index     : 115
  eligible       : general=yes sensitive=yes restricted=no

Local sovereign cloud
  weighted score : 3.15 / 4.00
  weakest link   : 2
  cost index     : 135
  eligible       : general=yes sensitive=yes restricted=yes

Private open-source stack
  weighted score : 3.60 / 4.00
  weakest link   : 2
  cost index     : 160
  eligible       : general=yes sensitive=yes restricted=yes

Cheapest eligible option per data class
  general    : Standard global region (cost index 100)
  sensitive  : Global cloud with sovereign controls (cost index 115)
  restricted : Local sovereign cloud (cost index 135)
```

**Interpretation**

- The private stack has the highest weighted sovereignty score but costs 60% more than the baseline and scores lowest on security in this example, because the organization must operate and secure the platform itself. A high sovereignty score is not the only objective.
- **Gates** prevent a high average from hiding a critical weakness. An option with strong security and sustainability scores still fails the restricted class if its legal or operational scores are low.
- Choosing the **cheapest eligible option per data class** produces a mixed portfolio, which is usually more realistic than a single sovereign or non-sovereign decision for the whole estate.

### Procurement and Contract Requirements

| Requirement | Purpose |
| --- | --- |
| Disclosure of ownership, parent entities, and ultimate controlling jurisdictions | Makes jurisdictional exposure assessable |
| Applicable law and dispute-resolution clause in the customer's jurisdiction where feasible | Preserves legal recourse |
| Commitment on government-access requests (notification, challenge, minimization, transparency reporting) | Defines provider behavior when a request arrives |
| Data location commitments covering primary data, backups, logs, telemetry, support data, and metadata | Closes the metadata gap |
| Personnel and operations commitments (location, vetting, privileged-access approval, customer lockbox) | Controls administrator access |
| Key custody options, including customer-held external keys and confidential computing | Technical enforcement of data control |
| Sub-processor and subcontractor transparency with change notification and objection rights | Prevents silent changes in the control chain |
| Audit rights and independent certification (national or sector schemes) | Enables verification beyond marketing claims |
| Continuity commitments: escrow, disconnected-operation capability, termination assistance, defined transition period | Mitigates kill switch and supplier failure risk |
| Open standards and data export requirements | Reduces vendor lock-in |
| Price protection, egress transparency, and switching terms | Limits exploitation of switching cost |
| Sustainability reporting (energy, carbon, hardware lifecycle) | Makes environmental impact comparable |
| Verification evidence: attestation reports, configuration evidence, audit logs on request | Converts promises into testable facts |

**Procurement practices:** score sovereignty dimensions as tender criteria with minimum thresholds, require proof-of-concept migrations and exit tests, demand evidence and not only declarations, and re-assess when provider ownership, legal environment, or service architecture changes.

### Operations, Verification, and Measurement

| Metric | Definition |
| --- | --- |
| Workloads by sovereignty level | Share of critical workloads at each assurance level vs. the required level for their data class |
| Residency compliance rate | Share of resources, backups, and telemetry stores in approved locations |
| Key custody coverage | Share of restricted data protected by customer-held external keys |
| Privileged-access events | Count and approval status of provider administrator access to customer environments |
| Provider concentration | Share of critical workloads or spend with the largest provider, and by controlling jurisdiction |
| Exit-test success | Whether a sample migration or recovery was completed within the target time |
| Policy violation rate | Denials and exceptions per month from policy-as-code checks |
| Time to remediate residency drift | Mean time from detection of an out-of-policy resource to correction |
| Dependency map coverage | Share of systems with documented control-plane, license, and update dependencies |

**Concentration** can be measured with a Herfindahl-Hirschman Index over provider shares $s_j$:

$$HHI = \sum_{j} s_j^{2}$$

**Example:** shares of 0.60, 0.30, and 0.10 give $HHI = 0.36 + 0.09 + 0.01 = 0.46$. Compute the same index across the **jurisdictions of control** behind the providers, because several brands may share one parent or one legal regime. Interpretation thresholds are a management heuristic [Inference].

**Verification practices**

- **Continuous policy checks** on deployments, configuration, keys, and data flows, with the same infrastructure-as-code and policy-as-code discipline used for security.
- **Egress and flow monitoring** to detect data leaving approved regions.
- **Independent audits and attestations** of provider claims.
- **Exit and failover drills** for critical services, in the way that backup restoration is tested.
- **Event-driven reassessment** after acquisitions, new laws, sanctions, major outages, or service changes.

### Digital Maturity Perspective

| Level | Stage | Sovereignty capability |
| --- | --- | --- |
| 1 | Initial / ad hoc | Provider and region chosen for convenience, no data classification, no knowledge of provider jurisdiction or sub-processors |
| 2 | Developing | Basic residency awareness, data location documented for some systems, provider-managed keys by default |
| 3 | Defined | Data classification with placement rules, register of providers and sub-processors, transfer assessments, customer-managed keys for sensitive data |
| 4 | Managed | Sovereignty levels defined per dimension and data class, policy as code, external key custody for restricted data, in-jurisdiction backup and operations controls, concentration monitoring, tested exit plans |
| 5 | Optimizing | Mixed portfolio placed by measured risk, confidential computing and attestation, continuous verification, regular exit drills, local skills and open platform capability, sovereignty and sustainability metrics in procurement and architecture decisions |

Maturity depends on **classification, governance, verification, and tested exit capability** more than on buying a product labeled "sovereign." An organization that places each workload deliberately, with evidence, is generally more mature than one that moves everything to a sovereign label without understanding its controls.

### Sustainability Considerations

#### Environmental

- **Efficiency and scale:** smaller regional or private facilities often have lower utilization and worse Power Usage Effectiveness than hyperscale facilities, which can raise energy per unit of work [Inference: varies by facility and workload]. Operational emissions follow:

$$CO_2e = E \times PUE \times CI$$

where $E$ is IT equipment energy, $PUE$ is total facility energy divided by IT energy, and $CI$ is grid carbon intensity.

**Example (illustrative):** 1,000 MWh (1,000,000 kWh) of annual IT energy at a PUE of 1.3 on a grid with $CI = 0.25$ kg CO2e/kWh gives $1{,}000{,}000 \times 1.3 \times 0.25 = 325{,}000$ kg, or 325 tonnes CO2e. The same load on a grid with $CI = 0.60$ gives 780,000 kg, or 780 tonnes. A residency requirement that fixes the region therefore also fixes much of the carbon outcome, which makes **local grid decarbonization, renewable sourcing, and efficient facility design** central to sovereign cloud sustainability.

- **Duplicated infrastructure:** replicating regions or building separate sovereign partitions increases embodied carbon and idle capacity. Shared national or community clouds, consolidation of workloads, and right-sizing reduce duplication.
- **Hardware lifecycle:** annualized footprint of equipment follows:

$$F_{year} = \frac{E_{embodied}}{L_{years}} + E_{op,year} \times CI$$

Extending service life $L_{years}$ lowers the amortized embodied term. Open firmware, open standards, and repairable hardware support longer life and reuse.

- **Heat reuse and siting:** data centers in sovereign programs can be sited and designed for waste-heat reuse (district heating, for example) and for renewable power availability.
- **Confidential computing and encryption overhead:** cryptographic and attestation overhead consumes some additional energy, usually modest relative to total workload energy [Inference: depends on workload and hardware].
- **Data minimization:** keeping less data, with tiered retention, reduces storage energy and the exposure surface at the same time.
- **Verify reporting:** obtain measured energy, PUE, and carbon data from the facility operator instead of relying on generic estimates [Unverified for any specific provider].

#### Social and Economic

- **Local capacity and skills:** sovereign options can build local engineering, operations, and security expertise and support local suppliers, which strengthens long-term resilience.
- **Public trust and accountability:** transparent control of citizen and customer data supports trust, especially for government, health, education, and financial services.
- **Affordability:** the sovereignty premium can strain smaller governments and organizations. Shared and community clouds, pooled procurement, and tiered placement (sovereign only where required) keep costs manageable.
- **Inclusion:** sovereign platforms should support local languages, accessibility standards, and low-bandwidth users, in the same way as other public digital services.
- **Resilience of essential services:** in-jurisdiction operations, disconnected-operation capability, and tested continuity plans protect services during outages, disputes, or disruptions in international connectivity.
- **Risk of fragmentation:** excessive localization can fragment markets, reduce economies of scale, and limit access to innovation. Balance sovereignty goals against interoperability and openness, and avoid treating autarky as the objective.
- **Workforce:** invest in training so that organizations can operate and evaluate their own platforms, and avoid dependence on a small number of specialists.
- **Open source sustainability:** sovereign strategies built on open source depend on healthy communities, so contribute code, funding, or staff time to critical components.
- **Data protection:** the Philippines Data Privacy Act of 2012, the GDPR, and similar laws set expectations for security, accountability, and transfers that sovereign architectures help demonstrate. Requirements vary by jurisdiction and change over time. This is not legal advice.

### Implementation Roadmap

1. **Define objectives and scope:** clarify whether the driver is legal compliance, risk reduction, strategic autonomy, or public trust, and which services are in scope.
2. **Inventory and classify:** list systems, data stores, providers, sub-processors, and data flows, and classify data by sensitivity and legal constraint.
3. **Map dependencies and jurisdictions:** record ownership, controlling jurisdictions, control-plane dependencies, license servers, update channels, and hidden metadata flows.
4. **Set sovereignty requirements per data class:** define minimum assurance levels for each dimension, with explicit gates.
5. **Assess options against requirements:** use a scoring model with gates, expected-loss analysis, and cost-premium comparison, and choose a mixed portfolio.
6. **Establish foundations:** customer-held identity provider, key management hierarchy with external or split-knowledge custody for restricted data, in-jurisdiction backup and DR, local observability.
7. **Encode policy as code:** region restrictions, key custody rules, telemetry residency, and tagging, enforced in pipelines and at organization level.
8. **Strengthen procurement:** adopt the contract requirements above, require evidence and exit tests, and include sustainability reporting.
9. **Pilot with a restricted workload:** validate operations controls, key availability, performance, and cost before scaling.
10. **Migrate in phases:** use staged moves with parallel running and rollback, and keep data in open formats.
11. **Verify continuously:** monitor residency, key use, privileged access, and policy violations, and run exit and recovery drills.
12. **Build skills and community ties:** train staff, contribute to open components, and participate in relevant standards and data-space initiatives.
13. **Review on a cadence and on events:** revisit classifications, provider structures, and legal analysis at least annually and after acquisitions, new laws, sanctions, or major incidents.

### Common Pitfalls

- Equating data residency with data sovereignty, and ignoring provider ownership and the law that can compel it.
- Accepting "sovereign" branding without evidence of operational, legal, and key-custody controls (sovereignty washing).
- Forgetting metadata: logs, telemetry, support tickets, billing data, and diagnostics that leave the approved region.
- Placing the primary system in-jurisdiction while backups, disaster recovery, or monitoring sit elsewhere.
- Using customer-managed keys inside a provider's key service and assuming the provider can never decrypt.
- Deploying an external key manager without redundancy, creating an availability single point of failure.
- Treating confidential computing as proof against all access, while ignoring the hardware vendor's role and side-channel risks.
- Ignoring control-plane, license-server, and update-channel dependencies that could act as kill switches.
- Treating sovereignty as binary and applying maximum controls to all workloads, creating unnecessary cost and operational burden.
- Choosing a local or private option without the skills to operate and secure it, which can lower actual security.
- Estimating sovereignty benefit purely on expected loss, or ignoring legal mandates that override cost-benefit analysis.
- Neglecting exit planning, so the sovereign provider itself becomes a new lock-in.
- Overlooking AI workloads: prompts, embeddings, fine-tuned models, and inference location.
- Failing to recheck after provider acquisitions, restructuring, or changes in law.
- Ignoring the carbon impact of fixed regions and duplicated infrastructure.
- Treating sovereignty as a purely technical project and excluding legal, procurement, finance, risk, and business owners.

**Key Points**

- Digital sovereignty is the ability to control and obtain recourse over data, infrastructure, software, and operations, not isolation from global technology.
- Residency, jurisdiction, and operational control are different questions, and data location alone does not determine which laws can compel access.
- Sovereignty is a spectrum across eight dimensions (strategic, legal, data and AI, operational, supply chain, technology, security and compliance, sustainability), and requirements should be set as minimum assurance levels per data class.
- Sovereign cloud models range from standard regions with commitments to hyperscaler sovereign regions, trusted-operator models, local providers, private open-source stacks, and air-gapped enclaves, with trade-offs in strength, features, cost, and burden.
- Key custody is the most concrete technical lever. External keys, split knowledge, and confidential computing reduce provider access, but add availability dependencies and do not remove hardware-vendor trust.
- Policy as code, continuous verification, and tested exit and recovery plans turn sovereignty claims into evidence.
- Procurement should demand ownership transparency, government-access commitments, metadata residency, operations controls, escrow and continuity terms, and sustainability reporting.
- The sovereignty premium is often not justified by expected loss alone, so mandates, mission criticality, and trust drive decisions, and a mixed portfolio typically fits better than a uniform choice.
- Sustainability depends on grid carbon intensity, facility efficiency, avoiding duplicated capacity, hardware longevity, and local skills, and sovereignty should be balanced against interoperability, cost, and openness.

**Conclusion**

Digital sovereignty and sovereign cloud address a practical question: under changing legal, commercial, and geopolitical conditions, who controls the data and services an organization depends on, and what can it do about it. The strongest approaches classify data, define explicit assurance levels across legal, operational, data, technical, and supply-chain dimensions, and place each workload with the cheapest option that meets its requirements, backed by customer-held keys, controlled operations, policy as code, and tested exit plans. Organizations at higher digital maturity treat sovereignty as a measured, evidence-based risk and capability program, balancing control against cost, interoperability, security, and environmental impact, and investing in local skills and open technology so that control remains real after the contract is signed.

**Related Topics**

- Data Protection Law, Cross-Border Transfers, and Transfer Impact Assessments
- Extraterritorial Access Laws and Provider Jurisdiction Analysis
- EU Cloud Sovereignty Framework, EUCS, and National Cloud Certification Schemes
- Gaia-X, Data Spaces, and Usage-Control Connectors
- Key Management, HSMs, External Key Managers, and Threshold Cryptography
- Confidential Computing, Trusted Execution Environments, and Remote Attestation
- Open Standards, Open Source, and Vendor Lock-In
- Sovereign Cloud Stack, OpenStack, and Open Infrastructure Platforms
- Policy as Code and Continuous Compliance
- Sovereign AI: In-Jurisdiction Inference, Open-Weight Models, and Data Governance
- Supply Chain Security, SBOMs, and Hardware Provenance
- Public Sector Cloud Policy and Cloud First Programs
- Resilience, Disaster Recovery, and Disconnected Operation
- Green Data Centers, Carbon-Aware Computing, and Hardware Lifecycle Management