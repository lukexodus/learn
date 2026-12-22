## Scenario Planning and War Gaming


### Introduction and Scope

**Scenario planning** is a structured way to explore several plausible futures, so that strategies, buffers, and playbooks can be tested against more than one expected outcome. **War gaming** is the interactive, human-in-the-loop counterpart. Participants make decisions in a simulated disruption, opposing or independent actors respond, and the results show how decisions, communication, and behavior play out under pressure.

The two disciplines address different gaps in resilience design:

- **Scenario planning** asks *what could happen, and which strategies hold up across the possibilities?* It is analytical and often quantitative.
- **War gaming** asks *what will we actually do when it happens, and how will others react?* It is behavioral and tests people, information flow, and decision rights.

Models alone miss several things that games expose: delayed detection, ambiguous information, competing priorities, competitors bidding for the same scarce capacity, and plans that exist on paper but are not followed.

A **tiered supply structure** organizes suppliers by contractual distance from the focal firm (the OEM or brand owner). Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on down to raw materials. Scenarios and games must reach below Tier-1, because the binding disruption is often a sole-source Tier-2 or Tier-3 node that the focal firm cannot see directly. Evidence for those tiers comes from Tier-1 attestations, bill-of-materials tracing, trade data, and directed-buy relationships.

### Foundational Concepts

#### Forecasts, Scenarios, and Deep Uncertainty

| Concept | Purpose | Treats uncertainty as |
| --- | --- | --- |
| Forecast | Predict the most likely value of a variable | A band around one expected path |
| Scenario | Describe a coherent, plausible alternative future | A set of distinct paths, none of them "the prediction" |
| Stress test | Check whether performance stays within tolerance under a severe case | A pass or fail threshold |
| Wargame | Observe decisions and interactions during a simulated event | A live, adaptive environment |

Disruption planning faces **deep uncertainty**: probabilities of rare events are poorly known, the system changes while being studied, and the drivers interact. Scenarios do not try to remove this uncertainty. They aim to make decisions that perform acceptably across a range of futures. A scenario set is not a probability distribution, and scenarios should not be treated as forecasts.

#### Two Time Quantities (Refresher)

- **Time-to-Recover (TTR):** the time a failed node (supplier site, lane, or facility) takes to return to full function.
- **Time-to-Survive (TTS):** the time the focal firm can keep meeting demand after a node fails, given buffers and alternates.

Exposure exists when $TTR > TTS$. Scenarios supply the distribution of TTR across plausible events, and war games measure how much of the theoretical TTS the organization actually realizes once detection and decision delays are included.

#### Technique Comparison

| Technique | Question answered | Human decisions | Typical output |
| --- | --- | --- | --- |
| Horizon scanning | What signals are emerging? | No | Driver and signal list |
| Scenario planning | Which plausible futures should we prepare for? | Workshop-based | Scenario narratives and implications |
| Sensitivity analysis | How much does one input change the result? | No | Tornado charts, elasticities |
| Stress test | Do we stay within tolerance under severe cases? | No | Pass or fail, breaking points |
| Monte Carlo simulation | What is the distribution of outcomes? | No | Loss distributions, tail measures |
| Tabletop exercise | Do people and playbooks work? | Discussion-based | Gaps in roles and procedures |
| Wargame | How do decisions and adversary or market responses interact? | Adaptive, adjudicated | Decision logs, behavioral insights |
| Red team or pre-mortem | Why might our plan fail? | Challenge-based | Failure hypotheses, hidden assumptions |
| Live drill | Can we really switch, ramp, and ship? | Operational | Measured ramp and switching times |

Terminology varies across organizations and standards. For example, the US Homeland Security Exercise and Evaluation Program separates discussion-based exercises (seminars, workshops, tabletops, games) from operations-based exercises (drills, functional and full-scale exercises). Business continuity standards such as ISO 22301 also expect organizations to exercise their plans, with exact requirements depending on the edition.

#### Where These Methods Sit in the Resilience Cycle

| Phase | Scenario planning contribution | War gaming contribution |
| --- | --- | --- |
| Anticipate | Identify drivers, signposts, and scenarios | Test whether early signals reach decision-makers |
| Absorb | Size buffers and alternates against scenarios | Test whether buffers are released as planned |
| Adapt | Evaluate reconfiguration options | Test decision speed and coordination |
| Recover | Explore long recovery paths | Test rebuild and prioritization choices |
| Learn | Revise scenarios after real events | Capture lessons through structured debriefs |

### Scenario Planning Methodology

#### Process Overview

```mermaid
flowchart TD
    A["Define focal question and horizon"] --> B["Scan drivers across STEEPLE categories and tiers"]
    B --> C["Separate predetermined elements from critical uncertainties"]
    C --> D["Rank uncertainties by impact and by uncertainty"]
    D --> E["Select axes or driver combinations"]
    E --> F["Build and name scenario narratives"]
    F --> G["Check consistency, plausibility, divergence"]
    G --> H["Translate to node-level quantified scenarios"]
    H --> I["Test strategies: payoff, regret, robustness"]
    I --> J["Define signposts and triggers"]
    J --> K["Run war games on selected scenarios"]
    K --> L["Update playbooks and investments"]
    L --> M["Review on cadence and after real events"]
    M --> B
```

#### Steps in Detail

| Step | Activity | Output |
| --- | --- | --- |
| 1. Focal question | State the decision the scenarios must inform, such as "How resilient is our network for Product Family X over the next 5 years?" | Scope and horizon |
| 2. Driver identification | List forces that shape the answer: supply, demand, technology, regulation, geopolitics, climate, finance, labor | Long list of drivers |
| 3. Classification | Mark each driver as predetermined (near-certain direction) or uncertain | Predetermined elements and uncertainty list |
| 4. Prioritization | Rank uncertain drivers by impact on the focal question and by degree of uncertainty | Critical uncertainties |
| 5. Scenario logic | Choose two to three axes or a combination logic that yields distinct worlds | Scenario skeleton |
| 6. Narratives | Write each scenario as a coherent story with a timeline, actors, and supply-chain consequences | Named scenarios |
| 7. Implications | Derive consequences at each tier and node | Impact maps |
| 8. Strategy testing | Evaluate current and candidate strategies in each scenario | Robustness findings |
| 9. Signposts | Define observable indicators that show which scenario is unfolding | Monitoring plan |
| 10. Embedding | Link to playbooks, budgets, and governance | Decisions and owners |

The sequence resembles the intuitive-logics approach associated with Shell's scenario work in the 1970s and later popularized in management literature. Organizations adapt the steps to their needs.

#### Drivers to Scan

| STEEPLE category | Supply-chain examples |
| --- | --- |
| Social | Labor availability, demographic shifts, consumer preferences |
| Technological | Automation, new materials, cyber exposure, additive manufacturing |
| Economic | Input prices, currency swings, interest rates, demand volatility |
| Environmental | Physical climate hazards, water stress, resource scarcity, decarbonization rules |
| Political | Tariffs, export controls, sanctions, conflict, industrial policy |
| Legal and regulatory | Forced-labor import rules, product regulation, data localization |
| Ethical and reputational | Supplier conduct, public scrutiny of sourcing |

Add tier-specific drivers, such as processing concentration of a key mineral at Tier-3, port capacity at a logistics node, or financial health of a sole-source Tier-2.

#### Predetermined Elements vs. Critical Uncertainties

- **Predetermined elements** are developments that are largely locked in, such as demographic trends or installed capacity timelines. They appear in all scenarios.
- **Critical uncertainties** are drivers with high impact and genuinely unknown outcomes. They form the axes along which scenarios differ.

Misclassifying a critical uncertainty as predetermined is a common failure, and it produces scenarios that are too similar.

(svg_diagram) A scenario matrix built from two critical uncertainties:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" font-family="sans-serif" font-size="12">
<title>Scenario Matrix from Two Critical Uncertainties (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Scenario Matrix from Two Critical Uncertainties (svg_diagram)</text>
<rect x="100" y="45" width="300" height="160" fill="#f0ad4e" fill-opacity="0.2" stroke="currentColor" />
<rect x="400" y="45" width="300" height="160" fill="#d9534f" fill-opacity="0.2" stroke="currentColor" />
<rect x="100" y="205" width="300" height="160" fill="#5cb85c" fill-opacity="0.2" stroke="currentColor" />
<rect x="400" y="205" width="300" height="160" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="250" y="100" text-anchor="middle" font-weight="bold" fill="currentColor">Stormy Seas</text>
<text x="250" y="122" text-anchor="middle" fill="currentColor">Open trade, frequent physical shocks</text>
<text x="250" y="140" text-anchor="middle" fill="currentColor">Hazards dominate; global network intact</text>
<text x="250" y="164" text-anchor="middle" fill="currentColor">Test: regional loss, sub-tier chokepoints</text>
<text x="550" y="100" text-anchor="middle" font-weight="bold" fill="currentColor">Fractured and Stormy</text>
<text x="550" y="122" text-anchor="middle" fill="currentColor">Fragmented blocs, frequent shocks</text>
<text x="550" y="140" text-anchor="middle" fill="currentColor">Policy and physical events compound</text>
<text x="550" y="164" text-anchor="middle" fill="currentColor">Test: simultaneous multi-tier loss</text>
<text x="250" y="260" text-anchor="middle" font-weight="bold" fill="currentColor">Smooth Globalization</text>
<text x="250" y="282" text-anchor="middle" fill="currentColor">Open trade, few shocks</text>
<text x="250" y="300" text-anchor="middle" fill="currentColor">Cost pressure erodes buffers</text>
<text x="250" y="324" text-anchor="middle" fill="currentColor">Test: complacency, thin buffers</text>
<text x="550" y="260" text-anchor="middle" font-weight="bold" fill="currentColor">Fortress Blocs</text>
<text x="550" y="282" text-anchor="middle" fill="currentColor">Fragmented blocs, few shocks</text>
<text x="550" y="300" text-anchor="middle" fill="currentColor">Regional loops, duplicated assets</text>
<text x="550" y="324" text-anchor="middle" fill="currentColor">Test: tariffs, export controls, content rules</text>
<text x="95" y="62" text-anchor="end" fill="currentColor">High</text>
<text x="95" y="360" text-anchor="end" fill="currentColor">Low</text>
<text x="30" y="205" transform="rotate(-90 30 205)" text-anchor="middle" font-weight="bold" fill="currentColor">Uncertainty 2: Frequency of physical shocks</text>
<text x="100" y="382" text-anchor="start" fill="currentColor">Open trade regime</text>
<text x="700" y="382" text-anchor="end" fill="currentColor">Fragmented blocs and controls</text>
<text x="400" y="408" text-anchor="middle" font-weight="bold" fill="currentColor">Uncertainty 1: Trade and policy regime</text>
</svg>

The 2x2 matrix is a communication device and a starting point, not a rule. Many programs use three or more drivers with a consistency screen (see below), then select a handful of internally coherent combinations.

#### Alternative and Complementary Methods

| Method | Idea | Strength | Limitation |
| --- | --- | --- | --- |
| Intuitive logics (2x2 matrix) | Workshop-built narratives from two critical uncertainties | Easy to communicate | Limited to two axes; can oversimplify |
| Morphological analysis | Enumerate states of each driver and screen combinations for consistency | Systematic coverage | Combinatorial growth |
| Cross-impact analysis | Estimate how one driver's state changes the likelihood of another | Captures interactions | Requires many judgments |
| Backcasting | Start from a defined end state (such as network failure) and work backward to causes | Finds breaking paths | Depends on the chosen end state |
| Delphi technique | Iterative anonymous expert estimates with feedback | Reduces dominance by senior voices | Time-consuming |
| Horizon scanning | Continuous search for weak signals | Early warning | Signal-to-noise problems |
| Scenario discovery (RDM) | Simulate many futures, then identify the conditions under which a strategy fails | Data-driven, rigorous | Needs a usable model |
| Quantitative scenario trees | Branching events with probabilities and costs | Links to financial metrics | Probabilities are uncertain |

#### Scenario Quality Criteria

| Criterion | Test |
| --- | --- |
| Plausibility | Could it happen, given known mechanisms? |
| Internal consistency | Do the driver states logically coexist? |
| Relevance | Does it bear on the focal decisions? |
| Divergence | Are the scenarios meaningfully different from each other? |
| Challenge | Does it strain current assumptions and strategy? |
| Traceability | Can each element be linked to evidence or an explicit assumption? |

#### Consistency Screening

With $k$ drivers each having $n$ possible states, the number of combinations is $n^k$. For five drivers with three states each, that gives $3^5 = 243$ combinations. A **consistency matrix** rates every pair of driver states as consistent, neutral, or contradictory. Combinations containing contradictory pairs are removed. The remaining set is clustered into a small number of distinct, coherent scenarios, often three to five, because more than that becomes hard for decision-makers to use.

### Supply Chain Scenario Design

#### Anatomy of an Operational Scenario

Narrative scenarios must be translated into specifications that models and games can use.

| Element | Description |
| --- | --- |
| Trigger and scope | Which nodes, lanes, regions, or tiers are affected |
| Severity | Capacity loss fraction (partial or total) |
| Duration | A fixed value for a deterministic test, or a distribution |
| Onset | Sudden or progressive |
| Correlation | Whether several nodes fail together through a shared hazard, grid, or sub-tier source |
| Concurrent shocks | Demand surges, logistics delays, cyber events, and policy changes that coincide |
| Response assumptions | Which mitigations are assumed to work, and after what delay |
| Information conditions | What the focal firm knows, and when |
| Success criteria | Impact tolerance against which the result is judged |

#### Scenario Library

| Scenario class | Example | Tier focus |
| --- | --- | --- |
| Single-node loss | Fire at a sole-source component plant | Tier-1 to Tier-3 |
| Regional loss | Earthquake or flood affecting all sites in one region | All tiers |
| Sub-tier chokepoint | Loss of a shared Tier-2 or Tier-3 processing site | Tier-2 and below |
| Logistics disruption | Port closure, strait or canal blockage, carrier failure | Cross-tier |
| Policy shock | Export controls, tariffs, sanctions | Country-level |
| Supplier insolvency | Financial failure of a critical supplier | Tier-1, Tier-2 |
| Cyber event | Ransomware halting a supplier's production or data systems | Any tier |
| Demand shock | Sudden surge or collapse in demand | Focal firm |
| Compound | Supply loss coincident with demand surge or transport delay | Multi-tier |
| Slow-burn | Multi-month capacity constraint or input scarcity | Raw materials |
| Systemic or "unknown unknown" | A novel event type with no historical analogue | Network-wide |

#### Calibrating Severity

"Severe but plausible" can be anchored in several ways:

- **Hazard return periods.** An event with return period $T_r$ years has annual exceedance probability $p = 1/T_r$. Over $n$ years, the chance of at least one occurrence is $1 - (1-p)^n$. For a "100-year" event, $p = 0.01$, and over 30 years the chance is $1 - 0.99^{30} \approx 26\%$. That is not remote on the horizon of a long-lived facility or contract.
- **Historical analogues** from the firm and its industry.
- **Expert elicitation**, preferably structured, such as a Delphi process with documented ranges.
- **Demonstrated supplier data**, such as recovery times observed in drills, rather than self-reported figures alone.

Return periods from hazard models are estimates, and climate trends can shift them, so scenario probabilities are uncertain [Inference].

#### Compound and Cascading Scenarios

Events often come together. For two shocks $A$ and $B$ with probabilities $p_A$ and $p_B$ and correlation $\rho$ between their occurrence indicators, the joint probability is:

$$P(A \cap B) = p_A p_B + \rho\sqrt{p_A(1-p_A)\,p_B(1-p_B)}$$

At $\rho = 0$ the shocks are independent. At positive $\rho$, the joint probability is higher than independence suggests.

**Example: Joint Shocks**

Let $p_A = 0.05$ (regional outage) and $p_B = 0.05$ (port delay).

- Independent: $P = 0.0025$.
- With $\rho = 0.4$: $P = 0.0025 + 0.4 \times 0.0475 = 0.0215$.

The compound event is about 8.6 times more likely than the independence assumption suggests. The parameters are illustrative [Inference]. Scenario sets that include only single events can therefore understate exposure.

#### Mapping Scenarios to the Tiered Network

A scenario is useful only when it is attached to specific nodes.

1. List the critical products and their multi-tier bills of materials.
2. Geocode each supplier site and logistics node.
3. Assign each scenario's trigger to concrete nodes or node groups, including sub-tier sites.
4. Compute downstream effects using flow models (such as maximum flow and flow retention) and inventory dynamics.
5. Record which assumptions about sub-tier data are verified and which are inferred.

#### Time Horizons

| Horizon | Typical span | Typical use |
| --- | --- | --- |
| Operational | Weeks to months | Playbook drills, buffer release rules |
| Tactical | One to two years | Sourcing, inventory, and capacity decisions |
| Strategic | Five to ten years | Footprint, supplier development, product architecture |

### Quantitative Evaluation of Scenarios

#### Strategy-by-Scenario Payoff Matrix

Evaluate each candidate strategy $i$ in each scenario $s$ to obtain a cost $c_{is}$ (standing cost plus disruption loss). Common decision criteria include:

| Criterion | Rule | Attitude |
| --- | --- | --- |
| Expected cost | $\min_i \sum_s \pi_s c_{is}$ | Risk-neutral; requires probabilities |
| Minimax cost | $\min_i \max_s c_{is}$ | Protect against the worst case |
| Minimax regret | $\min_i \max_s r_{is}$ | Avoid large "should have done" gaps |
| Satisficing robustness | Choose the strategy that meets a cost threshold in the largest share of scenarios | Meet tolerance broadly |

**Regret** is the extra cost compared with the best strategy in that scenario:

$$r_{is} = c_{is} - \min_j c_{js}$$

**Example: Different Criteria, Different Answers**

|  | Scenario $S_a$ | Scenario $S_b$ |
| --- | --- | --- |
| Strategy X | 100 | 500 |
| Strategy Y | 200 | 300 |

Minimum costs by scenario are 100 and 300. Regrets are $(0, 200)$ for X and $(100, 0)$ for Y, so the maximum regret is 200 for X and 100 for Y. Minimax regret selects Y.

If $P(S_a) = 0.8$, the expected costs are $0.8\times100 + 0.2\times500 = 180$ for X and $0.8\times200 + 0.2\times300 = 220$ for Y, so expected cost selects X.

The **break-even probability** $p^*$ at which the two are equal satisfies $100p + 500(1-p) = 200p + 300(1-p)$, which gives $p^* = 2/3$. When the probability of $S_a$ is below about 0.67, Y is preferred. Reporting the break-even probability is often more useful than debating a single probability estimate, because decision-makers can judge whether the threshold is plausible.

#### Handling Probabilities Responsibly

| Approach | Description | Caution |
| --- | --- | --- |
| No probabilities | Treat scenarios as equally important stress cases | Hides large differences in likelihood |
| Probability ranges | Use low, central, and high values and check sensitivity | More honest; adds complexity |
| Break-even analysis | Find the probability at which the decision flips | Requires a decision-relevant pair of options |
| Tail measures | Report worst-case cost or CVaR alongside expectations | Choice of tail depends on risk appetite |

Scenario probabilities are judgments, not measurements. Documenting who assigned them, on what evidence, and with what range helps reviewers challenge them.

#### Robustness and Flexibility

A strategy is **robust** if it performs acceptably across many scenarios, not necessarily optimally in any one. A strategy is **flexible** if it keeps options open. Staged commitments, such as paying for an option on capacity instead of building it, can be valued as real options: the standing cost is the option premium, and the avoided loss in adverse scenarios is the payoff. Flexibility has the highest value when uncertainty is high and commitments are costly to reverse.

#### Signposts and Triggers

A **signpost** is an observable indicator that suggests which scenario is unfolding. A **trigger** is a predefined threshold that authorizes a specific action.

| Signpost type | Examples |
| --- | --- |
| Supplier behavior | Lead-time creep, delayed acknowledgments, rising defect rates |
| Financial | Credit downgrades, payment delays, covenant news |
| Geopolitical or regulatory | Draft export-control rules, tariff announcements |
| Physical | Hazard warnings at site coordinates, port congestion indices |
| Market | Spot-price spikes, allocation notices from suppliers |
| Cyber | Public breach reports at a supplier |

**Decision budget.** If a mitigation needs time to take effect, the trigger must fire early enough. Let $C$ be inventory cover in days and $\tau_{ramp}$ the time an alternate needs to start shipping once ordered. To avoid a shortfall before the alternate ramps, detection and decision together must satisfy:

$$\tau_{detect} + \tau_{decide} \le C - \tau_{ramp}$$

**Example: Decision Budget**

With 30 days of cover and a 14-day ramp, the budget is 16 days. If detection takes 5 days and the decision takes 4 days, 7 days of slack remain. If either delay doubles, the slack disappears. Signpost thresholds should therefore be set from the decision budget, not from convenience.

### War Gaming

#### Definition and Purpose

A **wargame** is a structured exercise in which participants take roles, make decisions in response to an evolving situation, and receive consequences determined by rules, models, or expert adjudicators. In supply chain resilience, its purposes include:

- Test decision-making speed and quality under time pressure and incomplete information.
- Surface hidden assumptions in playbooks and scenarios.
- Reveal interactions with other actors, such as competitors seeking the same scarce capacity or suppliers allocating among customers.
- Build shared mental models and relationships across procurement, planning, logistics, finance, communications, and suppliers.
- Generate observations that can calibrate quantitative models, such as realistic detection and decision delays.

#### Game Types

| Type | Format | Best for | Limitation |
| --- | --- | --- | --- |
| Seminar or discussion tabletop | Facilitated talk-through of a scenario | Plan review, role clarity | Little time pressure; low realism |
| Matrix game | Players propose arguments; adjudicator assigns success chances | Exploring multi-actor dynamics quickly | Dependent on adjudicator quality |
| Red team vs. blue team | Opposing teams make alternating moves | Adversarial or competitive settings | Needs good red-team realism |
| Rigid, model-adjudicated game | A simulation model computes consequences | Quantitative consistency | Limited by model scope |
| Free-form, expert-adjudicated game | Experts decide outcomes based on judgment | Complex or novel situations | Subjective; harder to replicate |
| Serious or simulation game | A designed game with scoring (for example, supply chain "beer game" variants) | Teaching dynamics such as the bullwhip effect | Simplified relative to real networks |
| Functional exercise | Real systems and people operate under simulated conditions | Testing communication and tools | Resource-intensive |
| Live drill | Real operations, such as an alternate activation | Measuring true ramp and switching times | Operational disruption; narrow scope |

The "beer game" originated at MIT in the context of system dynamics research and is widely used to show how ordering delays and limited information amplify demand swings up a chain.

#### Roles

| Role | Function |
| --- | --- |
| Blue team | The focal firm's crisis or resilience team, making operational and strategic decisions |
| Red team | Plays disruptors, adversaries, or competitors, and challenges assumptions |
| Green players | Supplier, logistics, regulator, customer, or media roles, responding in character |
| White cell (control) | Runs the game: briefs, injects events, adjudicates outcomes, keeps time |
| Evaluators or observers | Record decisions, delays, and information gaps without interfering |
| Facilitator | Guides discussion in seminar-style formats |

Including actual supplier representatives, rather than internal staff playing suppliers, gives more realistic responses when confidentiality terms allow.

#### Game Design Components

| Component | Design question |
| --- | --- |
| Objectives | Which decisions, plans, or assumptions are being tested? |
| Scope | Which products, tiers, regions, and time span? |
| Participants | Who has decision rights in a real event? |
| Scenario | Which scenario, and what is the opening situation? |
| Information model | What does each team know at each stage (fog of war)? |
| Master scenario events list (MSEL) | Which injects arrive when, and with what intended decision? |
| Turn structure | How does simulated time advance relative to real time? |
| Rules and constraints | Which resources, budgets, and authorities apply? |
| Adjudication | How are consequences determined? |
| Data capture | What will be recorded, and by whom? |
| Debrief | How will lessons be extracted and converted to actions? |

#### Inject Design

Injects are scripted events or pieces of information that move the game forward and force decisions.

**Example: Illustrative Inject Schedule**

| Game time | Inject | Intended decision or test |
| --- | --- | --- |
| Day 0 | Tier-1 supplier reports an unconfirmed fire at its plant | Does the team escalate on weak information? |
| Day 2 | Supplier confirms severe damage; estimated restart in 8 to 12 weeks | Authorize buffer release and alternate activation? |
| Day 5 | Alternate supplier says its surge capacity is half of what the contract states | How does the team react to capacity shortfall? |
| Day 7 | A competitor reportedly secures the alternate's remaining capacity | Does the team lock in capacity, and at what price? |
| Day 10 | Key customer demands a delivery commitment | Which customers get priority, and how is it communicated? |
| Day 14 | Port delay affects the alternate's inbound materials | Compound-shock handling; reroute or accept delay |
| Day 20 | Media inquiry on supply shortages | Communication coordination |

Good injects are ambiguous enough to require judgment, realistic in format (emails, alerts, calls), and tied to a specific learning objective.

#### Game Flow

```mermaid
sequenceDiagram
    participant WC as White Cell
    participant BT as Blue Team
    participant RT as Red Team
    participant GP as Green Players
    participant EV as Evaluators
    WC->>BT: Situation brief and opening inject
    WC->>RT: Disruptor or market-force brief
    BT->>WC: Decisions for the turn
    RT->>WC: Counter-moves and competing demands
    GP->>WC: Supplier and partner responses
    WC->>WC: Adjudicate outcomes by model or expert judgment
    WC->>BT: Updated situation with partial information
    EV-->>WC: Observations on decisions and delays
    WC->>BT: Next inject
```

#### Adjudication Methods

| Method | How outcomes are decided | Notes |
| --- | --- | --- |
| Rigid (model-based) | A simulation or spreadsheet computes the consequences | Consistent and repeatable; limited to modeled effects |
| Free (expert judgment) | Senior experts agree on likely consequences | Flexible; subject to bias |
| Matrix-game style | A player states an action and supporting reasons; the adjudicator assigns a success likelihood, then a die roll or equivalent resolves it | Quick; encourages argumentation |
| Hybrid | Model for quantities, experts for behaviors | Common in practice |

Whatever the method, the adjudication logic should be written down before play so participants cannot reverse-engineer outcomes, and so results can be explained afterward.

#### Strategic Interaction: A Rationing Game

Many shortages become worse because buyers react to the shortage. When total orders exceed supplier capacity $K$, a supplier often allocates pro rata:

$$a_i = K\,\frac{q_i}{\sum_j q_j}$$

where $q_i$ is buyer $i$'s order quantity.

**Example: Over-Ordering**

Capacity is $K = 100$. Each of two buyers truly needs 50 units. Each chooses to order normally ($q = 50$) or over-order ($q = 80$). Service level is units received, capped at need, divided by need.

|  | Buyer B orders normally | Buyer B over-orders |
| --- | --- | --- |
| Buyer A orders normally | A: 100%, B: 100% | A: 76.9%, B: 100% |
| Buyer A over-orders | A: 100%, B: 76.9% | A: 100%, B: 100% |

Check one cell: if A over-orders (80) and B orders normally (50), total orders are 130, so A receives $100\times80/130 = 61.5$ (more than needed) and B receives $100\times50/130 = 38.5$, which is 76.9% of B's need.

Over-ordering weakly dominates. It never lowers a buyer's own service and protects against the other buyer's over-ordering. If both over-order, each still receives only 50 units while the supplier sees apparent demand of 160 against a true 100. This is the demand-inflation mechanism behind shortage-gaming and bullwhip effects, and it can mislead the supplier's capacity decisions. War games can show whether the team's response worsens the shortage, and whether allocation rules (such as history-based allocation) change behavior. Real allocation rules vary by supplier and contract, and rationing may attract legal scrutiny in some jurisdictions [Inference].

#### Red-Team Techniques

| Technique | Description |
| --- | --- |
| Pre-mortem | Assume the plan has failed, then ask the team to explain why |
| Devil's advocate | A designated member argues against the preferred course |
| Assumption busting | List the plan's assumptions and attack each one |
| Competitor role-play | Play a rival bidding for the same scarce capacity |
| Supplier role-play | Play a supplier deciding which customers to prioritize |
| Adversary emulation | Simulate the tactics of a cyber attacker or a policy actor |

#### Measuring Decision Latency

Detection and decision delays reduce the effective survival time, and games can measure them directly. Let an alternate supply a share $r$ of demand after a ramp time $\tau$, and let the team's delay before ordering be $\delta$ (detection plus decision). The effective ramp becomes $\tau_{eff} = \tau + \delta$, and the effective survival time with inventory cover $C$ is:

$$TTS_{eff}(\delta) = \begin{cases} C & C \le \tau + \delta \\ (\tau+\delta) + \dfrac{C - (\tau+\delta)}{1 - r} & C > \tau + \delta,\; r < 1 \end{cases}$$

**Example: Cost of Delay**

With $C = 30$ days, $r = 0.6$, and $\tau = 14$ days:

- No delay: $TTS_{eff} = 14 + (30-14)/0.4 = 54$ days.
- Delay of 9 days (detect 5, decide 4): $\tau_{eff} = 23$, so $TTS_{eff} = 23 + (30-23)/0.4 = 40.5$ days.

Nine days of delay cost 13.5 days of survival. Once a post-ramp shortfall exists, each additional day of delay also adds loss at the rate $r\,\bar d\,m$ units-value per day, where $\bar d$ is daily demand and $m$ is margin per unit. With $\bar d = 500$, $m = \$40$, and $r = 0.6$, that is $12,000 per day.

#### Cognitive Biases That Games Surface

| Bias | Game symptom | Countermeasure |
| --- | --- | --- |
| Normalcy bias | Team assumes the event will resolve quickly | Inject escalating evidence |
| Anchoring | Team sticks to the first estimate of recovery time | Provide revisions that contradict the anchor |
| Groupthink | Fast consensus without dissent | Assign a devil's advocate; use anonymous inputs |
| Optimism bias | Assume alternates deliver full claimed capacity | Inject capacity shortfalls |
| Sunk-cost escalation | Continue a failing plan | Include reversal decision points |
| Authority bias | Junior staff withhold concerns | Run rounds where seniors speak last |
| Information hoarding | Teams do not share critical data across functions | Require cross-functional status updates |

#### Debrief and After-Action Review

| Step | Content |
| --- | --- |
| Hot wash | Immediate reactions while memory is fresh |
| Structured after-action review | What was planned? What happened? Why the difference? What will we change? |
| Observation analysis | Evaluator notes on decisions, delays, information gaps |
| Findings classification | Structural (no capability exists), readiness (capability untested), behavioral (people did not follow the plan) |
| Action register | Named owner, due date, verification evidence |
| Retest | Confirm closure in the next game or drill |

A **no-fault culture** matters. If participants fear blame, they will play safe and hide weak points, which defeats the purpose.

### Linking Scenario Planning and War Gaming

| Direction | How it works |
| --- | --- |
| Scenarios feed games | Select scenarios that stress key assumptions, then convert them into injects and rules |
| Games refine scenarios | Observed behaviors reveal missing branches, such as competitor responses, and update the scenario set |
| Games calibrate models | Measured delays and decision patterns replace assumed values in quantitative simulations |
| Games test signposts | Check whether signals reach the right decision-makers in time |
| Models inform adjudication | Quantitative flow and inventory models determine physical consequences in the game |

### Reference Architecture and Operating Model

#### Program Components

| Component | Content |
| --- | --- |
| Scenario library | Narratives, quantified specifications, version history |
| Network model | Multi-tier graph, capacities, lead times, inventory positions |
| Scenario engine | Flow, inventory, and cost simulation by scenario |
| Signpost dashboard | Indicators, thresholds, owners |
| Playbook repository | Response procedures linked to triggers |
| Game kit | Scenario packs, injects, role cards, adjudication guides, data capture forms |
| Action tracker | Findings, owners, due dates, closure evidence |

#### Core Data Model

| Entity | Key attributes |
| --- | --- |
| Scenario | ID, class, narrative, severity, duration distribution, correlated effects, version |
| Node assignment | Scenario, node, tier depth, assumed capacity loss |
| Strategy | ID, cover days, alternate share, ramp time, standing cost |
| Evaluation result | Scenario, strategy, units lost, total cost, regret |
| Signpost | Indicator, threshold, data source, linked scenario, response owner |
| Game record | Date, scenario, participants, injects, decisions, timings, findings |
| Finding | Classification, owner, due date, closure evidence |

#### Example Scenario Specification

```yaml
scenario_id: SCN-EXAMPLE-014
name: "Shared Tier-2 plant loss with logistics delay"
class: compound
horizon_days: 120
trigger:
  node: "Tier2-Plant-X"
  mode: "fire_total_loss"
severity:
  capacity_loss_fraction: 1.0
  duration_days:
    distribution: lognormal
    median: 60
    sigma: 0.6
correlated_effects:
  - node_group: "Inbound-Port-North"
    lead_time_multiplier: 1.5
    duration_days: 20
concurrent_shocks:
  - type: demand_surge
    multiplier: 1.2
    duration_days: 30
information_conditions:
  first_report_delay_days: 2
  restart_estimate_revisions: [28, 56, 84]
mitigation_assumptions:
  alternate_ramp_days: 14
  alternate_share_of_demand: 0.6
  strategic_cover_days: 20
success_criteria:
  min_service_level: 0.90
  max_days_below_min: 7
signposts:
  - "supplier_acknowledgment_delay_days > 3"
  - "tier2_site_hazard_alert == true"
review_date: "2027-06-30"
```

#### Cadence

| Activity | Typical frequency |
| --- | --- |
| Scenario library review | Annually, and after material network or environment changes |
| Signpost monitoring | Continuous, with scheduled review |
| Discussion tabletops | At least annually for critical product families |
| Wargames with suppliers | Periodically, scoped by criticality |
| Live drills (alternate activation, reserved capacity) | Periodically, scoped to limit operational disruption |
| After-action closure review | Quarterly |

These are common practices rather than universal requirements, and the cadence should reflect criticality and the rate of network change.

### Worked Example: Strategy Testing Across Scenarios

The script below compares four strategies across five scenarios using a deterministic inventory-and-alternate model. It computes total annual cost (standing cost plus disruption loss), regret, expected cost, worst-case cost, and maximum regret, then shows how decision latency changes the loss in one scenario. All parameters are illustrative.

**Example**

```python
from dataclasses import dataclass

# ---- Illustrative parameters; replace with real data ----
D = 500.0            # base demand, units/day
MARGIN = 40.0        # lost margin per unit short (USD)
UNIT_COST = 25.0     # landed unit cost (USD)
HOLD = 0.20          # annual carrying rate
LEAN_COVER = 5.0     # baseline cover in days (not charged as standing cost)


@dataclass
class Strategy:
    name: str
    cover_days: float
    alt_share: float   # share of base demand the alternate can supply once ramped
    ramp: float        # days from order to first alternate shipment
    alt_cost: float    # annual cost of keeping the alternate qualified (USD)

    @property
    def inventory(self):
        return self.cover_days * D

    @property
    def standing_cost(self):
        extra = max(0.0, self.cover_days - LEAN_COVER) * D * UNIT_COST * HOLD
        return extra + self.alt_cost


@dataclass
class Scenario:
    name: str
    prob: float          # annual probability (illustrative, mutually exclusive)
    outage_days: float   # primary supply fully lost for this many days
    alt_down: bool       # True if the alternate is also unavailable (common cause)
    demand_mult: float   # demand multiplier during the event


def units_lost(st, sc, extra_delay=0.0):
    """Units of unmet demand in one event, with timing of inventory and ramp."""
    if sc.outage_days <= 0:
        return 0.0
    d = D * sc.demand_mult
    T = sc.outage_days
    inv = st.inventory
    if st.alt_share <= 0 or sc.alt_down:
        return max(0.0, T * d - inv)
    ramp = st.ramp + extra_delay
    t1 = min(T, ramp)                              # phase 1: no alternate yet
    pre_short = max(0.0, t1 * d - inv)
    inv_left = max(0.0, inv - t1 * d)
    net = max(0.0, d - st.alt_share * D)           # phase 2: net draw rate
    post_short = max(0.0, (T - t1) * net - inv_left)
    return pre_short + post_short


STRATEGIES = [
    Strategy("A lean",        5.0, 0.0,  0.0,      0.0),
    Strategy("B inventory",  30.0, 0.0,  0.0,      0.0),
    Strategy("C dual source", 5.0, 0.6, 14.0, 90_000.0),
    Strategy("D combined",   20.0, 0.6, 14.0, 90_000.0),
]

SCENARIOS = [
    Scenario("S1 baseline",          0.70,  0.0, False, 1.0),
    Scenario("S2 T2 plant loss 60d", 0.10, 60.0, False, 1.0),
    Scenario("S3 regional 45d",      0.05, 45.0, True,  1.0),
    Scenario("S4 outage+surge 30d",  0.08, 30.0, False, 1.3),
    Scenario("S5 lane closure 20d",  0.07, 20.0, True,  1.0),
]


def analyze():
    cost = {s.name: {c.name: s.standing_cost + units_lost(s, c) * MARGIN
                     for c in SCENARIOS} for s in STRATEGIES}
    best = {c.name: min(cost[s.name][c.name] for s in STRATEGIES) for c in SCENARIOS}
    regret = {s.name: {c.name: cost[s.name][c.name] - best[c.name]
                       for c in SCENARIOS} for s in STRATEGIES}

    print("Total annual cost by scenario (USD)")
    print(f"{'scenario':<24}{'prob':>6}" + "".join(f"{s.name:>16}" for s in STRATEGIES))
    for c in SCENARIOS:
        print(f"{c.name:<24}{c.prob:>6.2f}" +
              "".join(f"{cost[s.name][c.name]:>16,.0f}" for s in STRATEGIES))

    print("\nSummary")
    print(f"{'strategy':<16}{'expected':>14}{'worst_case':>14}{'max_regret':>14}")
    for s in STRATEGIES:
        exp_cost = sum(c.prob * cost[s.name][c.name] for c in SCENARIOS)
        worst = max(cost[s.name].values())
        mr = max(regret[s.name].values())
        print(f"{s.name:<16}{exp_cost:>14,.0f}{worst:>14,.0f}{mr:>14,.0f}")

    by_exp = min(STRATEGIES, key=lambda s: sum(c.prob * cost[s.name][c.name] for c in SCENARIOS))
    by_worst = min(STRATEGIES, key=lambda s: max(cost[s.name].values()))
    by_regret = min(STRATEGIES, key=lambda s: max(regret[s.name].values()))
    print(f"\nBest by expected cost: {by_exp.name}")
    print(f"Best by worst-case cost: {by_worst.name}")
    print(f"Best by minimax regret: {by_regret.name}")


def latency_sensitivity():
    d_strategy = next(s for s in STRATEGIES if s.name == "D combined")
    s2 = next(c for c in SCENARIOS if c.name.startswith("S2"))
    print("\nDecision latency in S2 for strategy D")
    print(f"{'delay_days':>10}{'units_lost':>12}{'loss_usd':>12}")
    for delay in (0, 5, 10, 15):
        u = units_lost(d_strategy, s2, extra_delay=delay)
        print(f"{delay:>10}{u:>12,.0f}{u * MARGIN:>12,.0f}")


if __name__ == "__main__":
    analyze()
    latency_sensitivity()
```

**Output**

The script prints a cost table by scenario, a summary of expected cost, worst-case cost, and maximum regret per strategy, the winner under each criterion, and a decision-latency table. With these illustrative inputs the results can be checked by hand. Spacing in the printed output differs from the table below.

| Strategy | Expected cost (USD) | Worst-case cost (USD) | Maximum regret (USD) |
| --- | --- | --- | --- |
| A lean | 225,400 | 1,100,000 | 724,500 |
| B inventory | 151,900 | 662,500 | 287,000 |
| C dual source | 244,840 | 890,000 | 527,500 |
| D combined | 192,340 | 627,500 | 265,000 |

The winners are:

- **Expected cost:** B inventory
- **Worst-case cost:** D combined
- **Minimax regret:** D combined

Observations:

1. **Criteria disagree.** The cheapest strategy on expected cost is not the one that limits the worst case or the regret. This illustrates why scenario evaluation reports several criteria instead of one.
2. **Dual sourcing alone performs poorly here.** Strategy C has the highest expected cost, because the regional and lane-closure scenarios (S3 and S5) disable the alternate. The lesson is that an alternate sharing the same hazard offers no protection, so scenario sets must include common-cause events.
3. **The combination wins on tail criteria.** Strategy D loses to B on expected cost mainly because it carries a higher standing cost in the 70% of years with no event. It gains in S2 (the independent-alternate case), where it has zero regret.
4. **Decision latency is costly.** In S2 for strategy D, units lost rise from 6,200 at zero delay to 7,700, 9,200, and 10,700 at 5, 10, and 15 days of delay. Each day of delay adds 300 units ($12,000), which equals $r\bar d$ times the margin per unit.

The model uses a single outage per scenario, deterministic daily dynamics, a single alternate with a step ramp, lost sales instead of backorders, and illustrative probabilities and costs. Changing the scenario probabilities can change the expected-cost ranking, so the sensitivity of the ranking to those probabilities should be examined before acting on it.

### Sector Patterns

| Sector | Typical scenario focus | Typical gaming focus |
| --- | --- | --- |
| Automotive | Sub-tier component shortages, plant-level hazards, logistics delays | Allocation decisions among models and customers |
| Semiconductors and electronics | Fabrication site loss, equipment and material constraints, export controls | Competing for scarce capacity; long-lead decisions |
| Pharmaceuticals and medical products | Single-site manufacturing failure, regulatory action, ingredient concentration | Prioritization among patients or customers; regulatory communication |
| Retail and consumer goods | Port and carrier disruption, demand spikes, seasonal peaks | Inventory positioning and customer prioritization |
| Energy and utilities | Fuel supply interruption, equipment failure, extreme weather | Coordination across operators and regulators |
| Food and agriculture | Crop failure, contamination, cold-chain failure | Recall coordination, alternate ingredient decisions |
| Aerospace and defense | Specialty alloy and process bottlenecks, export controls | Customer and authority coordination |

These are general patterns. Practices and regulatory requirements vary by organization and jurisdiction.

### Governance, Metrics, and Risks

#### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Scenario coverage | Share of critical product families with a scenario suite tested within the review period |
| Compound-scenario share | Share of tested scenarios that include correlated or concurrent shocks |
| Tier-depth coverage | Share of scenarios that include Tier-2 or deeper nodes |
| Signpost hit rate | Share of signposts that fired before real events; also false-positive rate |
| Demonstrated decision latency | Measured time from first signal to authorized response in games and drills |
| Decision budget compliance | Share of games in which detection plus decision stayed within the decision budget |
| Plan adherence | Share of playbook steps followed in games |
| Information completeness | Share of required data available to decision-makers when needed |
| Supplier participation | Share of critical suppliers taking part in games or drills within the period |
| Finding closure rate | Findings closed on time with verified evidence |
| Assumption validation rate | Share of model assumptions confirmed by drills or real events |

#### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Scenarios as forecasts | Treating one scenario as the prediction | State clearly that scenarios are not predictions; use ranges |
| Too-similar scenarios | Insufficient divergence | Require distinct axes; check divergence criterion |
| Single-event bias | No compound or cascading cases | Include correlated shocks and concurrent events |
| Recency anchoring | Scenarios replay the last crisis | Add novel and reverse-engineered cases |
| Tier-1-only scope | Sub-tier chokepoints ignored | Map scenarios to Tier-2 and Tier-3 nodes |
| Unfalsifiable probabilities | Numbers assigned without evidence | Document sources; use break-even analysis |
| Game theater | Scripted games that confirm the plan | Include ambiguous injects, red-team challenge, and independent evaluators |
| Wrong participants | Decision-makers absent | Require real decision-holders; name alternates |
| Unrealistic adjudication | Outcomes too favorable | Use independent adjudicators; calibrate with drill data |
| No follow-through | Findings logged but not acted on | Named owners, due dates, escalation, retest |
| Psychological unsafety | Fear of blame hides weaknesses | No-fault ground rules; focus on systems, not individuals |
| Confidentiality and legal risk | Sharing sensitive data or coordinating with competitors | Confidentiality terms; legal review of joint exercises and information sharing |
| Exercise fatigue | Too many overlapping exercises | Consolidate; scale depth to criticality |
| Stale library | Scenarios not updated after network change | Scheduled review; event-triggered updates |

#### Governance Practices

- Assign a cross-functional owner group spanning risk, procurement, supply planning, logistics, finance, quality, and communications.
- Keep scenarios, parameters, and adjudication rules under version control, with documented rationale for changes.
- Use independent reviewers to challenge scenario sets and game results.
- Define decision rights and escalation paths before games, and test them during games.
- Protect game records as sensitive material, because they reveal vulnerabilities.
- Review the program after every real disruption and compare actual events with the scenarios and games that preceded them.

### Implementation Roadmap

1. **Define the focal question.** Identify the critical products, decisions, and horizon the program should inform.
2. **Map the network.** Build a multi-tier graph for critical products, with capacities, lead times, and inventory positions.
3. **Scan and prioritize drivers.** Separate predetermined elements from critical uncertainties.
4. **Build the scenario set.** Create three to five coherent narratives and a library of operational scenarios, including compound and sub-tier cases.
5. **Quantify.** Translate scenarios into node-level specifications and evaluate strategies using expected cost, worst case, regret, and break-even probabilities.
6. **Define signposts and triggers.** Set thresholds using the decision budget.
7. **Design the first game.** Choose a scenario that stresses a known weakness, write injects, assign roles, and define adjudication.
8. **Run and observe.** Record decisions, timings, information gaps, and behaviors.
9. **Debrief and act.** Classify findings, assign owners, and update playbooks, models, and investments.
10. **Verify and repeat.** Retest closures through drills, calibrate models with measured delays, and refresh scenarios and games on a fixed cadence and after real events.

**Key Points**

- Scenarios are plausible alternative futures, not forecasts. Their value lies in testing strategies for robustness across many futures.
- Separate predetermined elements from critical uncertainties, and check scenario sets for consistency, divergence, and relevance.
- Include compound and correlated events. Single-event scenarios understate exposure, and alternates that share a hazard provide no protection.
- Evaluate strategies with several criteria (expected cost, worst case, regret), and report break-even probabilities, because criteria and probability assumptions can change the answer.
- Signposts and triggers must be set from a decision budget, $\tau_{detect} + \tau_{decide} \le C - \tau_{ramp}$, so that mitigation can take effect in time.
- War games reveal what models do not: decision delays, information gaps, cross-functional coordination, and interactions with competitors and suppliers.
- Detection and decision delays directly reduce effective time-to-survive, and games are a practical way to measure them.
- Over-ordering and similar self-protective behavior can amplify shortages, which war games can expose and test countermeasures against.
- Games succeed through ambiguous injects, realistic adjudication, independent evaluators, a no-fault culture, and tracked follow-through.

**Conclusion**

Scenario planning and war gaming make resilience decisions testable under uncertainty. Scenario planning builds a disciplined set of plausible futures, translates them into node-level specifications across the tiers of the supply network, and compares strategies for robustness instead of optimizing for a single forecast. War gaming then tests whether the organization can actually carry out those strategies when information is incomplete, time is short, and other actors respond. Together, they connect the structure of the network to the speed and quality of human decisions. The limits are practical: scenario probabilities are judgments, models simplify behavior, deep-tier data is incomplete, and games capture only a slice of reality. Programs that document assumptions, include compound and sub-tier cases, measure decision latency, and track findings to verified closure keep these methods credible as the network and its environment change.

**Related Topics**

- Resilience metrics and stress testing
- Time-to-Survive and Time-to-Recover analysis
- Multi-tier supply chain visibility and mapping
- Strategic inventory and capacity reservation
- Dual sourcing and prequalified alternates
- Resilient topology design and reconfigurability
- Supplier resilience assessment
- Business continuity exercises and crisis governance
- Monte Carlo simulation and digital twins for supply networks
- Decision-making under deep uncertainty and robust decision methods