## Risk and Resilience Stress Test Project


### Project Purpose and Outcomes

This capstone lab teaches participants to stress test a multi-tier supply chain end to end. Participants map a network, design severe-but-plausible disruption scenarios, quantify exposure, test the result against a stated risk appetite, and design and prioritize mitigations. They finish by building the playbooks and governance that keep the analysis alive. The lab uses a fictional case, **Tideline Home Climate**, a maker of smart dehumidifiers with a three-tier supplier network.

**Key Points**

- A stress test asks "what happens if this fails, how long can we cope, and is that acceptable?" It does not try to predict which failure will occur.
- Exposure depends on two clocks: how long a node takes to recover (TTR) and how long the network can keep serving demand without it (TTS). Loss only occurs when recovery is slower than survival.
- Severity ranking and expected-loss ranking can disagree, so both views are needed.
- The nodes that bind the network are often sub-tier suppliers or shared locations that a Tier 1-only view cannot see.
- Mitigations are not additive when they act on the same node, and fixing the worst node reveals the next binding constraint.
- A stress test is only valuable if it ends in decisions: funded actions, owners, early-warning triggers and a refresh cadence.

**Learning Objectives**

By the end of the project, participants can:

1. Write a risk appetite statement with measurable thresholds.
2. Build a node-level network map with Time-to-Recover, Time-to-Survive and margin-at-risk data, including confidence ratings.
3. Design a scenario catalog covering single-node, regional, logistics, policy, cyber and demand disruptions at multiple severity levels.
4. Compute performance impact, the Risk Exposure Index (REI) and expected annual loss, and flag appetite breaches.
5. Run common-cause (regional) and reverse stress tests.
6. Extend the deterministic model with a Monte Carlo simulation and interpret Value-at-Risk (VaR) and Conditional VaR (CVaR).
7. Evaluate mitigations with cost-benefit and break-even analysis, and sequence them as a portfolio.
8. Produce playbooks, early-warning indicators, a tabletop exercise and a governance plan.

### Foundational Refresher

**Supply chain tiers.** Tier 1 suppliers sell directly to the buying company (the OEM). Tier 2 suppliers sell to Tier 1 suppliers, and Tier 3 suppliers sell to Tier 2. The OEM typically has no contract beyond Tier 1, so deeper exposure is invisible unless it is mapped on purpose.

**Stress test.** A structured "what-if" analysis that applies severe but plausible shocks to a system and measures the consequences against defined tolerances. The practice is borrowed from financial-sector stress testing and applied here to physical and information flows.

**Resilience.** The ability of a supply network to resist, absorb, adapt to and recover from disruption while maintaining acceptable service. In this lab it is measured through recovery time, performance loss and coverage of recovery time by survival time.

**Time-to-Recover (TTR).** Weeks needed for a node to return to full function after a disruption. TTR is a property of the node (rebuild, requalification, ramp-up).

**Time-to-Survive (TTS).** Weeks the network can keep matching supply to demand after a node stops. With usable inventory $I$ (units), weekly demand $d$ and weekly alternative supply $a$ available during the disruption (with $a<d$):

$$TTS = \frac{I}{d-a}$$

If $a \ge d$, there is no shortfall and TTS is effectively unbounded.

**Performance Impact (PI).** The financial loss from a single disruption at node $i$, adapted here from the TTR/TTS exposure framework associated with Simchi-Levi and colleagues:

$$PI_i = \max(0,\; TTR_i - TTS_i)\times m_i$$

where $m_i$ is the weekly contribution margin that depends on node $i$.

**Risk Exposure Index (REI).** The largest single-node impact in the network:

$$REI = \max_i PI_i$$

**Expected annual loss (EAL).** With event frequency $\lambda_i$ (expected events per year) for node $i$:

$$EAL = \sum_i \lambda_i \, PI_i$$

This approximation treats events as independent and rare. For small $\lambda$, the probability of at least one event per year is $1-e^{-\lambda}$, which is close to $\lambda$.

**VaR and CVaR.** For an annual loss distribution $L$, $VaR_\alpha$ is the $\alpha$-quantile of $L$. $CVaR_\alpha$ (expected shortfall) is the average loss in the tail beyond that quantile:

$$CVaR_\alpha = E\left[L \mid L \ge VaR_\alpha\right]$$

**Risk appetite.** The amount and type of loss the organization is willing to accept, expressed as thresholds that can be tested.

### Project Charter, Team and Timeline

**Roles**

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Owns risk appetite, approves funding, receives readout |
| Project lead | Runs plan, scope and quality of the analysis |
| Supply chain analyst | Builds the model, runs scenarios and simulation |
| Procurement lead | Supplier data, contracts, alternate-source options |
| Logistics lead | Lanes, ports, warehouses, inventory positions |
| Finance partner | Margin, carrying cost, mitigation costing |
| IT and cyber representative | System dependencies and cyber scenarios |
| Risk and compliance | Appetite wording, governance, audit trail |

**Six-Week Plan**

| Week | Phase | Main activities | Outputs |
| --- | --- | --- | --- |
| 1 | Scope and appetite | Charter, boundaries, appetite thresholds | Approved charter |
| 2 | Map and data | Node map, TTR, TTS, margin, frequency data | Network register |
| 3 | Scenario design | Catalog, severity ladder, validation workshop | Scenario cards |
| 4 | Quantify | PI, REI, EAL, common-cause, reverse and Monte Carlo | Exposure report |
| 5 | Mitigate | Option design, cost-benefit, portfolio selection | Mitigation plan |
| 6 | Operationalize | Playbooks, tabletop exercise, governance, readout | Executive pack |

Project workflow:

```mermaid
flowchart TD
    A["1 Scope and risk appetite"] --> B["2 Map network and collect data"]
    B --> C["3 Design scenarios"]
    C --> D["4 Quantify TTR TTS PI REI"]
    D --> E["5 Common-cause and reverse stress tests"]
    E --> F["6 Stochastic simulation"]
    F --> G["7 Design and prioritize mitigations"]
    G --> H["8 Playbooks and tabletop exercise"]
    H --> I["9 Governance and monitoring"]
    I -.->|"annual refresh and trigger events"| A
```

### Case Scenario: Tideline Home Climate

Tideline Home Climate builds smart dehumidifiers. Each unit needs a compressor, a control board, a sensor module and a plastic housing. Total contribution margin is assumed at 1,200 USD thousand per week (about 62.4 USD million per year). All data are fictional teaching assumptions, with money in USD thousands and time in weeks.

| ID | Node | Tier | TTR | TTS | Weekly margin at risk | Events per year |
| --- | --- | --- | --- | --- | --- | --- |
| N1 | Compressor plant | T1 | 14 | 4 | 900 | 0.05 |
| N2 | Magnet supplier (feeds N1) | T2 | 20 | 6 | 900 | 0.03 |
| N3 | Control board maker | T1 | 10 | 8 | 1,200 | 0.06 |
| N4 | MCU vendor (feeds N3 and N5) | T2 | 26 | 3 | 1,200 | 0.04 |
| N5 | Sensor module maker | T1 | 8 | 5 | 600 | 0.05 |
| N6 | Origin port cluster | Logistics | 3 | 2 | 1,200 | 0.10 |
| N7 | Final assembly plant | OEM | 12 | 2 | 1,200 | 0.02 |
| N8 | Regional distribution center | DC | 6 | 2 | 700 | 0.03 |
| N9 | Plastics molder | T1 | 4 | 6 | 1,200 | 0.08 |

The compressor plant (N1) and the magnet supplier (N2) are co-located in a single geographic region, called Region X in this lab. The microcontroller (MCU) vendor (N4) supplies both the control board and the sensor module, which creates a shared upstream dependency.

```mermaid
flowchart LR
    subgraph RX["Region X co-location"]
        N2["N2 Magnet supplier T2"]
        N1["N1 Compressor plant T1"]
    end
    N4["N4 MCU vendor T2"]
    N3["N3 Control board maker T1"]
    N5["N5 Sensor module maker T1"]
    N9["N9 Plastics molder T1"]
    N6["N6 Origin port cluster"]
    N7["N7 Final assembly plant"]
    N8["N8 Regional DC"]
    C["Customers"]
    N2 --> N1 --> N6
    N4 --> N3 --> N6
    N4 --> N5 --> N6
    N6 --> N7
    N9 --> N7
    N7 --> N8 --> C
```

### Phase 1: Scope and Risk Appetite

**Scoping decisions**

- **Products in scope:** all dehumidifier models. The margin stream is 1,200 USD thousand per week.
- **Network depth:** Tier 1 plus Tier 2 for critical inputs, plus logistics and distribution.
- **Time horizon:** a 12-month risk view and a 52-week recovery window.
- **Out of scope:** pricing strategy and demand forecasting accuracy. Demand shocks are covered as scenarios only.

**Risk appetite statement (workshop thresholds)**

| Metric | Threshold | Rationale |
| --- | --- | --- |
| Maximum single-event loss | 10,000 USD thousand | About 8.3 weeks of total margin (10,000 / 1,200) |
| Maximum expected annual loss | 1,500 USD thousand | Board-approved ceiling for disruption cost |
| Maximum recovery coverage gap for any single node | Review required when TTR exceeds TTS by more than 8 weeks | Escalation trigger |

These thresholds are illustrative. Real programs set them with executive and finance input and revisit them when the business changes.

### Phase 2: Network Mapping and Data Collection

**Data dictionary**

| Field | Definition | Typical source | Confidence rating |
| --- | --- | --- | --- |
| TTR (weeks) | Time for the node to resume full output | Supplier questionnaire, past incidents, expert elicitation | A (documented), B (estimated), C (guess) |
| TTS (weeks) | Network survival time from usable inventory and alternates | Inventory system, in-transit records, alternate-source contracts | A, B or C |
| Weekly margin at risk | Contribution margin that depends on the node | Finance, bill of materials | A or B |
| Events per year | Annual frequency of a disruption lasting at least the base TTR | History, industry data, expert judgment | Usually B or C |
| Location | Site or region | Supplier master data | A |
| Shared dependencies | Upstream nodes that feed several suppliers | Multi-tier mapping | B |

**Estimating TTR from three-point estimates.** With optimistic $a$, most likely $m$ and pessimistic $b$ estimates, the PERT mean is:

$$TTR = \frac{a+4m+b}{6}$$

For the MCU vendor, $(20 + 4\times 24 + 40)/6 = 26$ weeks.

**Estimating TTS.** The MCU vendor has 36,000 usable chips in stock, weekly demand of 12,000 and no alternate supply during a disruption. Then $TTS = 36{,}000/12{,}000 = 3$ weeks.

**Data quality rules**

- Record the source and confidence rating of every number. Low-confidence inputs (C) must be stress tested in a sensitivity run.
- Count only usable inventory. Inventory that is quarantined, obsolete or reserved for other products is excluded.
- Use margin, not revenue, because lost revenue overstates loss when materials costs are avoided.

### Phase 3: Scenario Design

**Principles**

- **Severe but plausible.** Scenarios should hurt, yet be defensible as possible within the planning horizon.
- **Specific.** Each scenario names the nodes hit, the mechanism, the duration and what is assumed unaffected.
- **Includes correlated events.** Single-node failures are insufficient because real shocks often hit several nodes together.
- **Includes non-physical shocks.** Cyber, policy and financial failure can stop a supplier as effectively as a fire.

**Scenario catalog**

| Category | Example scenario | Nodes affected | Key assumption to document |
| --- | --- | --- | --- |
| Single-node failure | Fire or insolvency at the MCU vendor | N4 | Time to qualify an alternate source |
| Regional hazard | Earthquake or flood in Region X | N1, N2 | Recovery of both sites |
| Logistics | Origin port closure or container shortage | N6 | Availability of alternate ports and lead-time penalty |
| Policy and trade | Export control on magnet materials | N2 | Duration, exemptions, substitute materials |
| Cyber | Ransomware at the final assembly plant | N7 | Systems restoration time, manual workaround |
| Labor and pandemic | Multi-week site shutdown | Several | Workforce availability |
| Demand surge | Demand rises beyond planned levels | Whole network | Capacity headroom, allocation rules |

**Scenario card template**

| Field | Content |
| --- | --- |
| Name and ID | e.g., S-04 "MCU allocation crisis" |
| Narrative | One paragraph on the trigger and its mechanism |
| Nodes and tiers affected | List with locations |
| Severity level and duration | Moderate, severe or extreme, with a basis |
| Assumptions | Inventory, alternate supply, demand |
| Quantified impact | PI and share of annual margin |
| Existing controls | What already limits the loss |
| Owner | Named executive |

**Severity ladder.** Scale the node's base TTR by a multiplier to produce moderate (0.5×), severe (1.0×) and extreme (1.5×) cases. For the MCU vendor (base TTR 26, TTS 3, margin 1,200):

| Severity | TTR (weeks) | Gap (weeks) | PI (USD thousand) |
| --- | --- | --- | --- |
| Moderate (0.5×) | 13 | 10 | 12,000 |
| Severe (1.0×) | 26 | 23 | 27,600 |
| Extreme (1.5×) | 39 | 36 | 43,200 |

The relationship is linear in the gap, but the gap grows faster than TTR because TTS is fixed. A severity sweep therefore shows which nodes cross the appetite threshold even at moderate severity.

### Phase 4: Quantifying Exposure

Apply the performance impact, REI and EAL formulas to every node.

**Example**

The script below is pure Python with no external dependencies. It computes node-level exposure, the REI and the EAL, runs the common-cause scenario and the reverse stress test, and evaluates the mitigation options and mitigation programs described in Phase 8.

```python
"""Supply chain stress test: exposure, expected loss, reverse test and mitigation what-if.

All data are fictional workshop assumptions (money in USD thousand, time in weeks).
"""

# id, name, tier, TTR, TTS, weekly margin at risk, events per year
NODES = [
    ("N1", "Compressor plant",     "T1",  14, 4,  900, 0.05),
    ("N2", "Magnet supplier",      "T2",  20, 6,  900, 0.03),
    ("N3", "Control board maker",  "T1",  10, 8, 1200, 0.06),
    ("N4", "MCU vendor",           "T2",  26, 3, 1200, 0.04),
    ("N5", "Sensor module maker",  "T1",   8, 5,  600, 0.05),
    ("N6", "Origin port cluster",  "LOG",  3, 2, 1200, 0.10),
    ("N7", "Final assembly plant", "OEM", 12, 2, 1200, 0.02),
    ("N8", "Regional DC",          "DC",   6, 2,  700, 0.03),
    ("N9", "Plastics molder",      "T1",   4, 6, 1200, 0.08),
]

EVENT_APPETITE_K = 10_000  # maximum tolerable single-event loss
EAL_APPETITE_K = 1_500     # maximum tolerable expected annual loss

# label, node, new TTR, new TTS, annual cost (USD thousand)
MITIGATIONS = [
    ("A   MCU buffer to 12 weeks",      "N4", None, 12, 108),
    ("B   Second MCU source",           "N4", 8, None, 300),
    ("A+B Buffer plus second source",   "N4", 8, 12, 408),
    ("C   Magnet buffer to 12 weeks",   "N2", None, 12, 30),
    ("D   Standby contract assembler",  "N7", 6, None, 250),
]

# label, list of (node, new TTR, new TTS), total annual cost
PROGRAMS = [
    ("Baseline", [], 0),
    ("A+B+C", [("N4", 8, 12), ("N2", None, 12)], 438),
    ("A+B+C+D", [("N4", 8, 12), ("N2", None, 12), ("N7", 6, None)], 688),
]


def impact(ttr, tts, margin_k):
    """Performance impact: weeks of unmet demand multiplied by weekly margin."""
    return max(0.0, ttr - tts) * margin_k


def evaluate(nodes):
    rows = []
    for nid, name, tier, ttr, tts, margin, freq in nodes:
        pi = impact(ttr, tts, margin)
        rows.append({"id": nid, "name": name, "tier": tier, "ttr": ttr, "tts": tts,
                     "gap": max(0, ttr - tts), "margin": margin, "pi": pi,
                     "freq": freq, "el": freq * pi})
    return sorted(rows, key=lambda r: -r["pi"])


def summary(nodes):
    rows = evaluate(nodes)
    eal = sum(r["el"] for r in rows)
    breaches = sum(1 for r in rows if r["pi"] > EVENT_APPETITE_K)
    return rows[0], eal, breaches


def apply(nodes, changes):
    """changes: list of (node_id, new_ttr or None, new_tts or None)."""
    updated = {n[0]: list(n) for n in nodes}
    for nid, ttr, tts in changes:
        if ttr is not None:
            updated[nid][3] = ttr
        if tts is not None:
            updated[nid][4] = tts
    return [tuple(v) for v in updated.values()]


def joint_scenario(nodes, ids, margin_k):
    """Conservative convention: slowest recovery, shortest survival, one margin stream."""
    sel = [n for n in nodes if n[0] in ids]
    ttr = max(n[3] for n in sel)
    tts = min(n[4] for n in sel)
    return ttr, tts, impact(ttr, tts, margin_k)


def main():
    rows = evaluate(NODES)
    print(f"{'ID':<4}{'Node':<22}{'Tier':<6}{'TTR':>3}{'TTS':>5}{'Gap':>5}"
          f"{'PI':>10}{'Freq':>6}{'EL':>8}  Breach")
    for r in rows:
        flag = "YES" if r["pi"] > EVENT_APPETITE_K else "no"
        print(f"{r['id']:<4}{r['name']:<22}{r['tier']:<6}{r['ttr']:>3}{r['tts']:>5}"
              f"{r['gap']:>5}{r['pi']:>10,.0f}{r['freq']:>6.2f}{r['el']:>8,.0f}  {flag}")

    rei, eal, breaches = summary(NODES)
    print(f"\nREI: {rei['pi']:,.0f} at {rei['id']} ({rei['name']})")
    print(f"EAL: {eal:,.0f} vs appetite {EAL_APPETITE_K:,}")
    print(f"Nodes breaching single-event appetite: {breaches}")

    ttr, tts, pi = joint_scenario(NODES, {"N1", "N2"}, 900)
    print(f"\nRegion X (N1+N2): TTR {ttr}, TTS {tts}, PI {pi:,.0f}")

    print("\nReverse stress test (largest TTR that stays within appetite):")
    for r in rows:
        if r["pi"] > EVENT_APPETITE_K:
            limit = r["tts"] + EVENT_APPETITE_K / r["margin"]
            print(f"{r['id']} {r['name']:<22} needs TTR <= {limit:4.1f} wks (actual {r['ttr']})")

    print(f"\n{'Option':<32}{'PI0':>8}{'PI1':>8}{'Avoided':>9}{'Cost':>7}{'Ratio':>7}{'Net':>8}")
    base = {r["id"]: r for r in rows}
    for label, nid, ttr_new, tts_new, cost in MITIGATIONS:
        b = base[nid]
        new_pi = impact(ttr_new if ttr_new is not None else b["ttr"],
                        tts_new if tts_new is not None else b["tts"], b["margin"])
        avoided = b["freq"] * (b["pi"] - new_pi)
        print(f"{label:<32}{b['pi']:>8,.0f}{new_pi:>8,.0f}{avoided:>9,.0f}"
              f"{cost:>7,}{avoided / cost:>7.2f}{avoided - cost:>8,.0f}")

    print()
    base_eal = summary(NODES)[1]
    for label, changes, cost in PROGRAMS:
        rei_p, eal_p, breaches_p = summary(apply(NODES, changes))
        avoided = base_eal - eal_p
        print(f"{label:<10} REI {rei_p['pi']:>7,.0f} ({rei_p['id']})  EAL {eal_p:>6,.0f}"
              f"  cost {cost:>4}  net {avoided - cost:>5,.0f}  breaches {breaches_p}")


if __name__ == "__main__":
    main()
```

**Output**

Expected result for the dataset above. Column spacing can vary slightly with formatting choices and Python version.

```text
ID  Node                  Tier  TTR  TTS  Gap        PI  Freq      EL  Breach
N4  MCU vendor            T2     26    3   23    27,600  0.04   1,104  YES
N2  Magnet supplier       T2     20    6   14    12,600  0.03     378  YES
N7  Final assembly plant  OEM    12    2   10    12,000  0.02     240  YES
N1  Compressor plant      T1     14    4   10     9,000  0.05     450  no
N8  Regional DC           DC      6    2    4     2,800  0.03      84  no
N3  Control board maker   T1     10    8    2     2,400  0.06     144  no
N5  Sensor module maker   T1      8    5    3     1,800  0.05      90  no
N6  Origin port cluster   LOG     3    2    1     1,200  0.10     120  no
N9  Plastics molder       T1      4    6    0         0  0.08       0  no

REI: 27,600 at N4 (MCU vendor)
EAL: 2,610 vs appetite 1,500
Nodes breaching single-event appetite: 3

Region X (N1+N2): TTR 20, TTS 4, PI 14,400

Reverse stress test (largest TTR that stays within appetite):
N4 MCU vendor             needs TTR <= 11.3 wks (actual 26)
N2 Magnet supplier        needs TTR <= 17.1 wks (actual 20)
N7 Final assembly plant   needs TTR <= 10.3 wks (actual 12)

Option                                PI0     PI1  Avoided   Cost  Ratio     Net
A   MCU buffer to 12 weeks        27,600  16,800      432    108   4.00     324
B   Second MCU source             27,600   6,000      864    300   2.88     564
A+B Buffer plus second source     27,600       0    1,104    408   2.71     696
C   Magnet buffer to 12 weeks     12,600   7,200      162     30   5.40     132
D   Standby contract assembler    12,000   4,800      144    250   0.58    -106

Baseline   REI  27,600 (N4)  EAL  2,610  cost    0  net     0  breaches 3
A+B+C      REI  12,000 (N7)  EAL  1,344  cost  438  net   828  breaches 1
A+B+C+D    REI   9,000 (N1)  EAL  1,200  cost  688  net   722  breaches 0
```

**Reading the results**

- The most severe single event is an MCU vendor failure (27,600 USD thousand). The MCU vendor is a Tier 2 node, so a Tier 1-only analysis would not have found it.
- Ranking by severity (PI) and by expected loss (EL) differ. The compressor plant (N1) ranks fourth by PI but second by EL, because it fails more often than N2 or N7.
- Three nodes (N4, N2, N7) breach the 10,000 single-event appetite, and the EAL of 2,610 exceeds the 1,500 ceiling.
- The plastics molder (N9) has zero impact because its TTS exceeds its TTR. This is an example of a node that is well covered and needs no mitigation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 410" width="700" height="410" role="img" aria-label="Single-Event Performance Impact by Node (svg_diagram)">
<title>Single-Event Performance Impact by Node (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Single-Event Performance Impact by Node (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<text x="130" y="71" text-anchor="end">N4 MCU vendor</text>
<text x="130" y="103" text-anchor="end">N2 Magnet supplier</text>
<text x="130" y="135" text-anchor="end">N7 Final assembly</text>
<text x="130" y="167" text-anchor="end">N1 Compressor plant</text>
<text x="130" y="199" text-anchor="end">N8 Regional DC</text>
<text x="130" y="231" text-anchor="end">N3 Control board</text>
<text x="130" y="263" text-anchor="end">N5 Sensor module</text>
<text x="130" y="295" text-anchor="end">N6 Origin port</text>
<text x="130" y="327" text-anchor="end">N9 Plastics molder</text>
</g>
<rect x="140" y="56" width="441.6" height="20" fill="#dc2626" />
<rect x="140" y="88" width="201.6" height="20" fill="#dc2626" />
<rect x="140" y="120" width="192" height="20" fill="#dc2626" />
<rect x="140" y="152" width="144" height="20" fill="#2563eb" />
<rect x="140" y="184" width="44.8" height="20" fill="#2563eb" />
<rect x="140" y="216" width="38.4" height="20" fill="#2563eb" />
<rect x="140" y="248" width="28.8" height="20" fill="#2563eb" />
<rect x="140" y="280" width="19.2" height="20" fill="#2563eb" />
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="587.6" y="71">27,600</text>
<text x="347.6" y="103">12,600</text>
<text x="338" y="135">12,000</text>
<text x="290" y="167">9,000</text>
<text x="190.8" y="199">2,800</text>
<text x="184.4" y="231">2,400</text>
<text x="174.8" y="263">1,800</text>
<text x="165.2" y="295">1,200</text>
<text x="146" y="327">0</text>
</g>
<line x1="300" y1="46" x2="300" y2="336" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="300" y="42" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Appetite 10,000</text>
<line x1="140" y1="336" x2="620" y2="336" stroke="currentColor" stroke-width="1.5" />
<g stroke="currentColor" stroke-width="1">
<line x1="140" y1="336" x2="140" y2="341" />
<line x1="300" y1="336" x2="300" y2="341" />
<line x1="460" y1="336" x2="460" y2="341" />
<line x1="620" y1="336" x2="620" y2="341" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">
<text x="140" y="356">0</text>
<text x="300" y="356">10,000</text>
<text x="460" y="356">20,000</text>
<text x="620" y="356">30,000</text>
</g>
<text x="380" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Performance impact (USD thousand)</text>
<rect x="140" y="390" width="12" height="12" fill="#dc2626" />
<text x="158" y="400" font-family="sans-serif" font-size="11" fill="currentColor">Exceeds appetite</text>
<rect x="300" y="390" width="12" height="12" fill="#2563eb" />
<text x="318" y="400" font-family="sans-serif" font-size="11" fill="currentColor">Within appetite</text>
</svg>

### Phase 5: Common-Cause Scenarios

Single-node analysis understates risk when nodes share a location, a supplier, a port, a software platform or a financing source. A common-cause scenario disrupts several nodes at once.

**Modeling convention (conservative).** For nodes that fail together and feed the same margin stream, use the slowest recovery and the shortest survival time:

$$TTR_{joint}=\max_j TTR_j, \qquad TTS_{joint}=\min_j TTS_j$$

For Region X (N1 and N2, margin stream 900): $TTR_{joint}=20$, $TTS_{joint}=4$, so $PI = (20-4)\times 900 = 14{,}400$ USD thousand. This exceeds both single-node impacts of N1 (9,000) and N2 (12,600).

With an assumed regional event frequency of 0.01 per year, the expected loss from this scenario is 144 USD thousand. That figure is separate from the EAL of 2,610, which covers independent single-node events only.

**Implications**

- Buffers held at a node do not help when that node's whole region is down. Mitigation here means geographic diversification (a second compressor source outside Region X) or holding finished-component stock outside the region.
- Common-cause exposure is a design problem. It is addressed by network structure, not by adding inventory on top of a concentrated design.
- The same logic applies to the MCU vendor, which is a common cause for the control board maker (N3) and the sensor module maker (N5). The N4 scenario already captures this because its margin at risk covers both products.

### Phase 6: Reverse Stress Testing

A reverse stress test starts from an unacceptable outcome and works backward to find the conditions that cause it.

For a node with weekly margin $m_i$ and appetite $L_{max}$, the largest tolerable gap is $g^{*}=L_{max}/m_i$, so the required recovery time is:

$$TTR_i \le TTS_i + \frac{L_{max}}{m_i}$$

| Node | Margin | Tolerable gap | Required TTR | Actual TTR | Status |
| --- | --- | --- | --- | --- | --- |
| N4 MCU vendor | 1,200 | 8.3 weeks | 11.3 weeks | 26 | Breach |
| N2 Magnet supplier | 900 | 11.1 weeks | 17.1 weeks | 20 | Breach |
| N7 Final assembly plant | 1,200 | 8.3 weeks | 10.3 weeks | 12 | Breach |
| N1 Compressor plant | 900 | 11.1 weeks | 15.1 weeks | 14 | Within, thin margin |

The reverse view turns appetite into engineering targets: "recover in under 11.3 weeks or hold more cover." It also highlights N1, which passes by only about one week.

### Phase 7: Stochastic Extension

The deterministic model uses one TTR per node. Real recovery times vary, and several events can occur in one year. A Monte Carlo simulation estimates the annual loss distribution.

**Model**

- The number of events at node $i$ in a year follows a Poisson distribution with mean $\lambda_i$.
- Each event has an uncertain duration: $TTR_{sampled} = TTR_i \times U(0.5, 1.5)$, which keeps the mean multiplier at 1.0.
- Event loss is $\max(0, TTR_{sampled} - TTS_i)\times m_i$.

**Example**

```python
import math
import random


def poisson(lam, rng):
    """Knuth's algorithm; adequate for the small rates used here."""
    limit, k, p = math.exp(-lam), 0, 1.0
    while True:
        p *= rng.random()
        if p <= limit:
            return k
        k += 1


def simulate(nodes, years=100_000, seed=42, low=0.5, high=1.5):
    rng = random.Random(seed)
    losses = []
    for _ in range(years):
        total = 0.0
        for nid, name, tier, ttr, tts, margin, freq in nodes:
            for _ in range(poisson(freq, rng)):
                sampled = ttr * rng.uniform(low, high)
                total += max(0.0, sampled - tts) * margin
        losses.append(total)
    losses.sort()
    n = len(losses)
    mean = sum(losses) / n
    var95 = losses[int(0.95 * n)]
    tail = losses[int(0.95 * n):]
    cvar95 = sum(tail) / len(tail)
    return mean, var95, cvar95


# Usage with the NODES list from the previous script:
# mean, var95, cvar95 = simulate(NODES)
# print(f"mean {mean:,.0f}  VaR95 {var95:,.0f}  CVaR95 {cvar95:,.0f}")
```

**Interpreting the simulation**

- Results depend on the random seed and the number of simulated years. Report them as estimates, and check stability by changing the seed.
- Total event frequency across the nine nodes is 0.46 per year, so roughly 63% of simulated years contain no event at all ($e^{-0.46}\approx 0.631$). The loss distribution therefore has a large mass at zero and a heavy right tail, which is why mean, VaR and CVaR can differ greatly.
- By Jensen's inequality, because $\max(0,x)$ is convex and the duration multiplier has mean 1, the simulated mean should be at least the deterministic EAL, apart from sampling error.
- CVaR is the more informative tail measure. It reports the average loss in the worst 5% of years rather than only the threshold.
- The simulation treats nodes as independent. To include common-cause events, add joint scenarios as extra event types with their own frequencies.

### Phase 8: Mitigation Design and Prioritization

**Mitigation levers**

| Lever | Mechanism | Effect | Typical cost profile |
| --- | --- | --- | --- |
| Strategic buffer inventory | Hold extra usable stock | Raises TTS | Carrying cost, obsolescence risk |
| Second source | Qualify an alternate supplier | Shortens effective TTR | Qualification, tooling, split-volume premium |
| Geographic diversification | Move or add capacity outside the shared region | Breaks common-cause exposure | Capital, dual overhead |
| Design flexibility | Pin-compatible or alternate components | Shortens effective TTR | Engineering and validation |
| Capacity reservation or standby contract | Pre-agreed surge or backup capacity | Shortens effective TTR | Retainer fees |
| Visibility and early warning | Sub-tier mapping, monitoring | Earlier reaction | Data and analyst cost |
| Risk transfer | Contingent business interruption insurance | Offsets financial loss, does not shorten TTR | Premium; terms and exclusions vary, so verify policy conditions |

**Option evaluation.** For a mitigation that reduces a node's impact by $\Delta PI$ at annual cost $C$, the expected avoided loss is $\lambda\,\Delta PI$. Evaluate it with the benefit-cost ratio $\lambda\,\Delta PI / C$ and the net benefit $\lambda\,\Delta PI - C$. Assumptions for the case:

- **Option A (MCU buffer):** 9 additional weeks of cover is 108,000 chips at 5 USD each, which is 540 USD thousand of inventory. At a 20% carrying rate, the cost is 108 USD thousand per year.
- **Option B (second MCU source):** 900 USD thousand qualification cost amortized over three years gives 300 USD thousand per year. The alternate source cuts effective TTR from 26 to 8 weeks.
- **Option C (magnet buffer):** 6 additional weeks at 25 USD thousand per week is 150 USD thousand of inventory, or 30 USD thousand per year at 20%.
- **Option D (standby contract assembler):** a 250 USD thousand annual retainer cuts effective TTR at the final assembly plant from 12 to 6 weeks.

The results are in the Option table from the Phase 4 output. Summary:

| Option | Avoided EL | Annual cost | Ratio | Break-even frequency $\lambda^{*}$ | Decision |
| --- | --- | --- | --- | --- | --- |
| A MCU buffer | 432 | 108 | 4.00 | 1.00% per year | Adopt |
| B Second MCU source | 864 | 300 | 2.88 | 1.39% per year | Adopt |
| A+B combined | 1,104 | 408 | 2.71 | 1.48% per year | Adopt (non-additive) |
| C Magnet buffer | 162 | 30 | 5.40 | 0.56% per year | Adopt |
| D Standby assembler | 144 | 250 | 0.58 | 3.47% per year | Adopt only on appetite grounds |

The break-even frequency is $\lambda^{*}=C/\Delta PI$. It is the event frequency at which expected avoided loss equals cost. It is a useful sensitivity measure because event frequencies are usually the least reliable inputs. Options A, B and C remain worthwhile even if the assumed frequency were cut in half, while D needs a frequency well above its assumed 2%.

**Non-additivity.** Options A and B together avoid 1,104, not the sum of 432 and 864 (1,296), because both act on the same node and the same loss. Evaluating mitigations in isolation and summing them overstates the benefit.

**Portfolio selection.** For a budget $B$ with candidate mitigations $j$, benefit $b_j$ and cost $c_j$, a simple selection model is:

$$\max \sum_j b_j x_j \quad \text{s.t.} \quad \sum_j c_j x_j \le B,\; x_j\in\{0,1\}$$

Options that act on the same node must be modeled as mutually exclusive alternatives, or evaluated as combined packages (such as A+B), so benefits are not double counted.

**Program results and the shifting bottleneck**

| Program | REI after | EAL after | Annual cost | Net benefit | Appetite breaches |
| --- | --- | --- | --- | --- | --- |
| Baseline | 27,600 (N4) | 2,610 | 0 | 0 | 3 nodes |
| A+B+C | 12,000 (N7) | 1,344 | 438 | 828 | 1 node |
| A+B+C+D | 9,000 (N1) | 1,200 | 688 | 722 | 0 nodes |

- A+B+C meets the EAL ceiling of 1,500 but leaves the final assembly plant above the single-event appetite. Option D has a benefit-cost ratio below 1, yet it is the only listed option that closes the remaining single-event breach. This is a decision about risk appetite, not expected value, and it should be made and documented by the executive sponsor.
- After A+B+C+D, the binding constraint moves to the compressor plant (9,000), which now sits only 1,000 below the appetite. This is a natural next candidate for diversification, together with the Region X common-cause exposure.

### Phase 9: Measuring Resilience as a Recovery Curve

Performance over time during a disruption can be drawn as a recovery curve. The area between full performance and the actual curve is the resilience loss (the "resilience triangle" concept associated with Bruneau and colleagues):

$$R_L=\int_{t_0}^{t_1}\left[100-Q(t)\right]dt$$

where $Q(t)$ is service performance in percent. Converting to money, $Loss = (R_L/100)\times m$.

**Example.** Performance drops from 100% to 40% when a disruption starts and recovers linearly over 10 weeks. The loss area is $\tfrac{1}{2}\times 60\times 10 = 300$ percentage-point-weeks, equal to 3.0 weeks of full output. At 1,200 USD thousand per week of margin, the loss is 3,600 USD thousand.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" role="img" aria-label="Resilience Triangle for a 10-Week Recovery (svg_diagram)">
<title>Resilience Triangle for a 10-Week Recovery (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Resilience Triangle for a 10-Week Recovery (svg_diagram)</text>
<polygon points="107,60 107,180 473,60" fill="#dc2626" fill-opacity="0.25" />
<polyline points="70,60 107,60 107,180 473,60 510,60" fill="none" stroke="#2563eb" stroke-width="2.5" />
<line x1="70" y1="260" x2="510" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="60" x2="510" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" stroke-opacity="0.5" />
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="62" y="264" text-anchor="end">0</text>
<text x="62" y="184" text-anchor="end">40</text>
<text x="62" y="64" text-anchor="end">100</text>
<text x="70" y="278" text-anchor="middle">0</text>
<text x="143" y="278" text-anchor="middle">2</text>
<text x="217" y="278" text-anchor="middle">4</text>
<text x="290" y="278" text-anchor="middle">6</text>
<text x="363" y="278" text-anchor="middle">8</text>
<text x="437" y="278" text-anchor="middle">10</text>
<text x="510" y="278" text-anchor="middle">12</text>
</g>
<text x="290" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Time (weeks)</text>
<text transform="translate(18 155) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Performance Q(t), %</text>
<text x="290" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Loss area = 300 percentage-point-weeks</text>
<text x="115" y="200" font-family="sans-serif" font-size="11" fill="currentColor">Disruption at week 1, drop to 40%</text>
<text x="480" y="52" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">Full recovery at week 11</text>
</svg>

**Resilience KPIs**

| KPI | Definition | Use |
| --- | --- | --- |
| Coverage ratio | $TTS/TTR$ per node; a value of 1.0 or more means no gap | Screening; N4 is 0.12, N2 0.30, N7 0.17, N1 0.29, N9 1.50 |
| Recovery time | Weeks to return to a defined service level | Tracked in exercises and real events |
| Maximum performance drop | Lowest $Q(t)$ reached | Customer impact |
| Resilience loss | $R_L$ in percentage-point-weeks or USD | Comparing scenarios and mitigations |
| Single-source share | Share of spend or margin that depends on one source | Concentration monitoring |
| Mapped sub-tier coverage | Share of critical parts with Tier 2 or Tier 3 mapped | Visibility progress |

### Phase 10: Early Warning, Playbooks and Tabletop Exercise

**Key risk indicators and triggers**

| Indicator | Example trigger | Linked node | Pre-approved response |
| --- | --- | --- | --- |
| Supplier lead time drift | Quoted MCU lead time rises beyond 12 weeks | N4 | Place forward orders, raise buffer to target |
| Inventory cover | Cover falls below 8 weeks for a critical part | N4, N2 | Expedite, authorize air freight |
| Supplier financial stress | Rating downgrade or late-payment signals | Any Tier 1 | Contingency sourcing review |
| Port dwell time | Dwell time exceeds an agreed threshold | N6 | Reroute to alternate port |
| Regional hazard alert | Official warning for Region X | N1, N2 | Activate finished-component stock transfer |
| Policy announcement | New export control proposal | N2 | Legal review, substitute-material trial |

**Playbook structure.** Each playbook contains the trigger, decision owner, first-24-hour actions, escalation path, communication templates (customers, suppliers, finance), pre-approved spending limits and the exit criteria for returning to normal.

**Tabletop exercise (90 minutes)**

| Time | Activity |
| --- | --- |
| 0 to 10 min | Brief and role assignment |
| 10 to 30 min | Inject 1: MCU vendor declares allocation; lead times jump from 8 to 30 weeks |
| 30 to 50 min | Inject 2: spot-market quotes at a high price premium appear; retail partner asks for volume commitments |
| 50 to 70 min | Inject 3: finance requests a revised outlook; a second supplier reports the same chip shortage |
| 70 to 90 min | Debrief: decision log, time to decision, playbook gaps |

**Allocation rule for scarce components.** When a scarce component limits output, allocate it to products in descending order of contribution margin per unit of the scarce component, $m_p/u_p$ (unit margin divided by units of the scarce part per product), subject to contractual commitments. Document exceptions.

**Exercise scoring.** Time to first decision, correctness of trigger interpretation, clarity of ownership, quality of customer communication and number of playbook gaps found.

### Phase 11: Governance and Reporting

| Element | Practice |
| --- | --- |
| Ownership | A named risk owner for every node and every funded mitigation |
| Cadence | Full re-run annually; KPI refresh quarterly; ad hoc re-run on trigger events |
| Trigger events | New supplier or site, design change, acquisition, major disruption, appetite change, large demand shift |
| Model validation | Back-test against past disruptions, peer review of assumptions, version-controlled model and data |
| Assumption register | Every low-confidence input (rating C) listed with owner and planned improvement |
| Reporting | One-page dashboard: REI, EAL against appetite, top-five exposures, mitigation status, open breaches |
| Audit trail | Records of scenario approvals, appetite decisions and exceptions, including accepted breaches |

### Deliverables and Templates

**Network register (one row per node):** ID, name, tier, location, TTR, TTS, margin at risk, frequency, data confidence ratings, shared dependencies, owner.

**Risk register fields:** scenario, nodes affected, PI, EL, existing controls, mitigation, residual PI, early-warning trigger, owner, review date, appetite status.

**Executive summary structure:**

1. The headline: REI, EAL and appetite status.
2. The three largest exposures and why (including any sub-tier or common-cause findings).
3. Recommended mitigation program, cost, expected benefit and residual risk.
4. Decisions required from the sponsor, such as accepting or closing the single-event breach.
5. Roadmap with owners and the next refresh date.

### Assessment Rubric

| Criterion | Weight | Exemplary | Developing |
| --- | --- | --- | --- |
| Scoping and appetite | 10% | Measurable thresholds with rationale | Vague or missing thresholds |
| Data quality and confidence | 15% | Sources and confidence ratings recorded; sensitivity on weak inputs | Unsourced numbers |
| Scenario design | 20% | Single, regional, logistics, policy and cyber scenarios; severity ladder | Only single-node failures |
| Quantitative analysis | 20% | Correct PI, REI, EAL; common-cause, reverse and stochastic tests | Only one ranking, no tail view |
| Mitigation evaluation | 20% | Non-additivity handled; break-even analysis; appetite-based decisions explained | Options summed in isolation |
| Operationalization and governance | 15% | Triggers, playbooks, exercise results, owners and refresh cadence | Report with no follow-through |

### Common Pitfalls and Facilitation Tips

- **Tier 1 tunnel vision.** Sub-tier nodes (like the MCU vendor) often hold the largest exposure. Map critical parts to Tier 2 at least.
- **Optimistic TTS.** Counting quarantined, reserved or obsolete stock inflates survival time. Verify usable inventory.
- **Single-ranking bias.** Ranking only by severity or only by expected loss hides important nodes. Show both.
- **Ignoring common causes.** Independent-event totals understate risk where nodes share a region, supplier or system.
- **Summing mitigations.** Benefits of options acting on the same node overlap. Evaluate combinations.
- **Treating frequencies as facts.** [Inference] Event frequencies are usually the weakest inputs, so use break-even frequencies and sensitivity runs rather than a single point estimate.
- **Stopping at the report.** Without owners, triggers, playbooks and a refresh cadence, the analysis goes stale.
- **Fixing one bottleneck and declaring victory.** After a mitigation, re-run the model. The binding constraint typically moves, as it did from N4 to N7 to N1 in this case.
- **Treating the appetite as a wall for all decisions.** Some actions (like Option D) fail a pure expected-value test but close an appetite breach. Record the reasoning either way.

### Extensions

- **Graph analytics:** represent the multi-tier network as a graph and find shared upstream nodes, single points of failure and critical paths automatically.
- **Time-phased simulation:** model weekly inventory, production, backorders and recovery ramps rather than the TTR/TTS shortcut.
- **Optimization:** use mixed-integer programming for mitigation portfolio selection and network redesign under budget limits.
- **Financial and ESG overlays:** add supplier financial-distress scores, and sustainability and regulatory scenarios (such as forced-labor or due diligence rules). Regulatory requirements change, so verify current rules for the relevant markets.
- **Digital twin integration:** connect the model to live ERP, inventory and logistics data so exposure updates continuously.
- **Insurance and financing analysis:** compare insurance, supplier financing and self-insurance for the residual tail loss, using CVaR as the tail metric.

**Conclusion**

A supply chain stress test converts a vague concern about disruption into numbers a leadership team can act on: where the network is exposed, how much it would cost, and which actions reduce that cost most efficiently. The Tideline case shows several recurring lessons. The largest exposures often sit in Tier 2, severity and expected-loss rankings differ, and common-cause events exceed any single-node loss. Mitigations interact, so the bottleneck moves as each one is fixed. Some mitigations are justified by risk appetite rather than expected value, and the model's weakest inputs should be exposed through break-even and sensitivity analysis. The project is only complete when it leaves behind funded actions, named owners, early-warning triggers, tested playbooks and a refresh cadence. Results throughout this lab depend on the stated assumptions, and real-world outcomes will vary with data quality and conditions.

**Related Topics**

- Multi-tier supply chain mapping and sub-tier visibility
- Business continuity management and recovery objectives
- Safety stock and strategic buffer policy design
- Dual and multi-sourcing strategy and volume allocation
- Supply chain network design under disruption risk
- Monte Carlo and scenario-based risk quantification
- Supplier financial health monitoring and early-warning systems
- Contingent business interruption insurance and risk transfer
- Supply chain digital twins and control towers
- Crisis management, incident command and tabletop exercise design