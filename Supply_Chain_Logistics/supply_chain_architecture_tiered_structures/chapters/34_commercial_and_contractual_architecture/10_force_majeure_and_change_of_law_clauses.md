## Force Majeure and Change of Law Clauses


### Overview

Force Majeure and Change of Law clauses allocate risk for events that lie outside either contracting party's control and that could not reasonably have been prevented through normal commercial diligence. Both clause types excuse or modify contractual performance obligations when specified external events occur, but they address different categories of disruption: Force Majeure covers extraordinary, typically unforeseeable events (natural disasters, war, pandemic), while Change of Law addresses a narrower, more specific risk — that a government action after contract signing alters the legal or regulatory environment in a way that makes performance illegal, materially more expensive, or otherwise different from what the parties bargained for.

### Force Majeure Clauses

**Definition and Purpose**

A Force Majeure clause excuses a party from liability for failure or delay in performance when that failure results from an event beyond its reasonable control, provided the event meets the contract's specific definition and the affected party follows the clause's required notice and mitigation procedures. Without such a clause, a party unable to perform due to an extraordinary event could still be held in breach under strict contract law in many jurisdictions — Force Majeure exists specifically to override that default outcome for genuinely uncontrollable events.

**Typical Enumerated Events**

Force Majeure clauses are typically drafted as a specific list of qualifying events rather than a vague general standard, because courts in many jurisdictions interpret Force Majeure narrowly and will not excuse performance for an event not reasonably encompassed by the clause's actual language:

- Natural disasters (earthquake, flood, typhoon/hurricane, wildfire)
- War, armed conflict, terrorism, civil unrest
- Government action (embargo, export/import ban, expropriation)
- Pandemic or epidemic, and associated government-ordered lockdowns
- Labor disputes (strikes, though this is sometimes separately negotiated or excluded)
- Major supply disruption at a level beyond the supplier's reasonable control (sometimes narrowly defined to avoid becoming a general excuse for ordinary supply-chain difficulty)

**Structural Requirements Within the Clause**

- **Causation requirement**: the qualifying event must actually be the cause of the non-performance, not merely coincide with it — a party cannot invoke Force Majeure for a delay that would have occurred regardless of the qualifying event.
- **Notice obligation**: the affected party must notify the other party within a defined timeframe of the event and its expected impact, since delayed notice undermines the counterparty's ability to plan mitigation on its own side.
- **Mitigation obligation**: the affected party is generally required to use reasonable efforts to minimize the impact and resume performance as soon as practicable — Force Majeure excuses the failure to perform on schedule, not an indefinite abandonment of the obligation to eventually perform.
- **Duration and termination trigger**: many clauses specify that if the Force Majeure event persists beyond a defined period, either party gains the right to terminate the affected obligation or the entire agreement, since an indefinite excuse from performance is commercially unworkable for the counterparty.

```mermaid
flowchart TD
    A["Qualifying event occurs
(per the contract's specific list)"] --> B["Affected party issues notice
within required timeframe"]
    B --> C["Affected party demonstrates
causation: event actually
prevented performance"]
    C --> D["Affected party takes
reasonable mitigation steps"]
    D --> E{"Event duration"}
    E -->|"Resolves within
defined period"| F["Performance resumes;
no breach liability for the delay period"]
    E -->|"Persists beyond
defined threshold"| G["Either party may gain
termination right"]
```

### Change of Law Clauses

**Definition and Purpose**

A Change of Law clause addresses the risk that new legislation, regulation, or government policy enacted after contract signing alters either party's cost or ability to perform — a narrower and more specific risk category than general Force Majeure, since it does not require an extraordinary or catastrophic event, only a legal/regulatory change with material contractual impact.

**Common Triggering Changes in Tiered Supply Chains**

- **New tariffs or trade restrictions**: a change materially altering the landed cost of cross-border shipments (see Incoterms and Transfer of Risk; Total Cost of Ownership and Landed Cost), potentially shifting a previously negotiated price outside its viable range.
- **New environmental or safety regulation**: a requirement mandating a material substitution, process change, or additional testing/certification not contemplated when the original price and specification were agreed.
- **Export control changes**: new restrictions on technology transfer or export licensing that affect the legal ability to ship a product or share technical data across the specific tier boundary or jurisdiction involved.
- **Sanctions and denied-party changes**: a party or jurisdiction becoming subject to sanctions after contract signing, potentially making continued performance illegal rather than merely more expensive.

**Typical Remedies Under a Change of Law Clause**

Unlike Force Majeure (which typically excuses non-performance entirely for the disruption period), Change of Law clauses more commonly provide for **equitable adjustment** — a renegotiation mechanism rather than an outright excuse:

- **Price adjustment**: the parties renegotiate price to reflect the new legally-mandated cost, often with a defined process and timeline for reaching agreement, and sometimes with a fallback (arbitration, an independent expert determination) if negotiation fails.
- **Specification/scope adjustment**: modification of the contracted deliverable to reflect the new legal requirement, potentially requiring an Engineering Change (see Change Notification and Engineering Change Control) alongside the commercial adjustment.
- **Termination right**: if the change of law makes performance illegal or commercially unviable and no adjustment can restore workability, either party may gain a termination right specific to the affected scope.

### Distinguishing the Two Clause Types

| Aspect | Force Majeure | Change of Law |
| --- | --- | --- |
| Triggering event | Extraordinary, typically unforeseeable event | Government/regulatory action, may be foreseeable in general terms |
| Typical remedy | Excuse from performance during the event | Equitable price/scope adjustment |
| Duration | Often temporary, tied to event duration | Often permanent (the law remains in effect) |
| Foreseeability standard | Generally must be beyond reasonable anticipation | Can apply even to changes within a generally anticipated regulatory trend |

[Inference] Some contracts merge Change of Law considerations into a broader Force Majeure definition rather than drafting a separate clause; the distinction presented here reflects the more precise drafting practice increasingly common in sophisticated commercial agreements, not a universally applied convention.

### Interaction Across Tiers

**Key Points**

- Force Majeure and Change of Law protection should generally be flow-down consistent across tiers in the same manner as warranty and indemnification (see Liability, Warranty, and Indemnity Flow Down): a Tier 1 supplier granted Force Majeure relief from the OEM for a qualifying event should verify its own agreements with Tier 2 suppliers provide compatible relief, or the Tier 1 may find itself contractually excused toward the OEM while still fully obligated (and in breach) toward penalties it owes a Tier 2 supplier for a related disruption, or vice versa.
- A Force Majeure event affecting a lower tier (a Tier 3 raw material supplier's facility damaged by a natural disaster) propagates upward as a supply disruption the OEM ultimately experiences, even though the OEM's own contract is with Tier 1 — the OEM's practical relief typically depends on whether its Tier 1 agreement's Force Majeure clause recognizes disruption at the Tier 1's own upstream suppliers as a qualifying, causation-satisfying event, which requires specific drafting attention rather than being automatic.
- Change of Law risk is frequently asymmetric across tiers operating in different jurisdictions: a multinational supply chain spanning several countries means a single Change of Law event (a new tariff, an export control change) may affect only one specific tier boundary crossing a particular border, requiring the flow-down analysis to be jurisdiction-specific rather than uniformly applied across the entire chain.

### Common Failure Modes

- **Force Majeure clause drafted too narrowly or too broadly**: a narrow enumerated list that fails to cover a genuinely qualifying novel event (a clause drafted before a global pandemic that does not clearly enumerate "pandemic" or "epidemic"), or conversely a vague clause so broad it becomes a general excuse for ordinary commercial difficulty, undermining the certainty the clause is meant to provide.
- **Mitigation and notice obligations not actually followed**: a party experiencing a genuine qualifying event but failing to provide timely notice or demonstrate reasonable mitigation efforts, potentially forfeiting the Force Majeure defense on procedural grounds even where the underlying event would otherwise qualify.
- **Flow-down misalignment leaving an intermediate tier exposed**: relief granted at one tier boundary not mirrored at the adjacent boundary, converting what should be a shared, cascading excuse into a one-sided cost absorbed entirely by the intermediate tier.
- **Change of Law clause silent on the adjustment mechanism**: a clause acknowledging that a change of law may warrant price adjustment but failing to specify a defined process, timeline, or fallback dispute resolution mechanism, leaving the parties without a clear path to actually implement the adjustment when the triggering event occurs.

### Related Topics

- Liability, Warranty, and Indemnity Flow Down
- Incoterms and Transfer of Risk
- Total Cost of Ownership and Landed Cost (tariff and Change of Law cost impact)
- Contract termination rights and equitable adjustment processes
- Export control and sanctions compliance across multi-jurisdiction supply chains
- Supply chain risk management and multi-tier disruption visibility