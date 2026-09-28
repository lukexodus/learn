## Stackelberg and Nash Games in Buyer Supplier Settings


### Overview

Stackelberg and Nash game formulations apply game theory to model strategic interaction between buyers and suppliers, situations where each party's optimal decision (pricing, order quantity, capacity investment) depends on anticipating the other party's rational response, rather than treating the other party's behavior as a fixed, exogenous input. These two equilibrium concepts differ fundamentally in their assumed decision timing and information structure, Stackelberg games assume one party moves first and the other responds, while Nash games assume both parties choose simultaneously, and the choice between them materially affects both the predicted equilibrium outcome and the resulting supply chain performance.

### Why Game Theory Matters Beyond Standard Optimization

**The Limitation of Single-Party Optimization**

Standard optimization models (MILP-based supplier selection, network design) typically optimize decisions from a single decision-maker's perspective, treating other parties' behavior (a supplier's pricing, a buyer's order quantity) as a fixed input or parameter. This is adequate when the other party's behavior genuinely is fixed or exogenous, but is structurally incorrect when the other party is also a rational, strategically responsive decision-maker whose choices depend on anticipating the first party's decisions. Game theory exists specifically to correctly model this interdependent, mutually-anticipating strategic structure.

**The Concept of Equilibrium**

Rather than seeking a single party's optimal decision, game-theoretic analysis seeks an equilibrium, a set of strategies (one for each player) such that no player can improve their own outcome by unilaterally deviating, given the strategies chosen by the other players. This is a fundamentally different solution concept from optimization's single-objective best solution, and correctly captures situations where the "best" decision for one party genuinely depends on what the other party does.

### Nash Equilibrium in Buyer-Supplier Settings

**Core Concept**

A Nash equilibrium describes a situation where both buyer and supplier choose their strategies simultaneously (or, functionally equivalently, without knowledge of the other's specific choice), and each party's chosen strategy is a best response to the other's strategy, such that neither party has an incentive to unilaterally change their decision.

**Formal Structure**

$$\big(x_B^*, x_S^*\big) \text{ is a Nash Equilibrium if:} \quad \pi_B(x_B^*, x_S^*) \geq \pi_B(x_B, x_S^*) \, \forall x_B, \quad \pi_S(x_B^*, x_S^*) \geq \pi_S(x_B^*, x_S) \, \forall x_S$$

Where $\pi_B$ and $\pi_S$ are the buyer's and supplier's respective profit/payoff functions, and $x_B^*, x_S^*$ are the equilibrium strategies.

**Classic Example: The Newsvendor Game Between Buyer and Supplier**

In a common formulation, a buyer chooses an order quantity facing uncertain demand, while a supplier simultaneously chooses a production/capacity level, each trying to maximize their own expected profit given a belief about what the other party will choose. The Nash equilibrium of this game frequently produces a total supply chain outcome (combined buyer and supplier profit) that is lower than what a centrally coordinated, single-decision-maker solution would achieve, a phenomenon commonly termed "double marginalization," each party independently marks up their own decision to protect their own profit, without accounting for how this reduces the other party's profit or the total pie available to both.

**Key Points**

- Double marginalization is one of the most important and widely cited findings from applying Nash equilibrium analysis to buyer-supplier settings, since it demonstrates a general structural reason why decentralized, independently optimizing supply chain parties tend to produce worse aggregate outcomes than a hypothetical centrally coordinated supply chain would, providing formal justification for supply chain coordination mechanisms (discussed below) as a response
- Nash equilibrium is the appropriate framework specifically when neither party has a genuine first-mover informational or decision-timing advantage over the other, a reasonably fair characterization of many arm's-length, roughly balanced-power buyer-supplier relationships, though many real relationships instead exhibit a genuine power or information asymmetry better modeled with the Stackelberg framework below

### Stackelberg Equilibrium in Buyer-Supplier Settings

**Core Concept**

A Stackelberg game assumes sequential rather than simultaneous decision-making: one party (the "leader") moves first and commits to a strategy, and the other party (the "follower") observes the leader's committed strategy and then chooses their own best response to it. The leader, anticipating the follower's optimal response function, chooses their own strategy to maximize their own outcome given that anticipated response, rather than treating the follower's behavior as fixed.

**Formal Structure**

$$\text{Leader's Problem: } \max_{x_L} \; \pi_L\big(x_L, \, x_F^*(x_L)\big)$$



$$\text{Follower's Best Response: } x_F^*(x_L) = \arg\max_{x_F} \; \pi_F(x_L, x_F)$$

The leader solves their optimization problem "backward," incorporating the follower's best-response function directly into their own decision, a solution technique commonly termed backward induction.

**Common Supply Chain Stackelberg Applications**

- **Supplier as leader, buyer as follower**: a dominant supplier sets wholesale price first, anticipating how the buyer will optimally respond by choosing an order quantity, common in settings with a concentrated or powerful supplier base (connecting to the network concentration dynamics covered under network-level metrics)
- **Buyer/retailer as leader, supplier as follower**: a large, powerful retailer sets terms (price, required service level, penalty clauses) first, anticipating how suppliers will respond, common in retail categories with concentrated buying power
- **Sequential capacity and pricing decisions**: a supplier commits to a capacity level first (a longer-lead-time, harder-to-reverse decision), and the buyer subsequently makes ordering decisions in response to the now-fixed capacity constraint

**Key Points**

- Which party is modeled as the leader versus follower should reflect the genuine real-world power and information structure of the relationship (who genuinely commits first and is observed by the other, and who has the negotiating leverage to act as a first mover), rather than being an arbitrary modeling choice, since reversing the leader/follower assignment can produce a materially different equilibrium outcome and misrepresent the actual relationship dynamic
- The leader in a Stackelberg game generally achieves an outcome at least as good as they would in the corresponding Nash (simultaneous-move) game, and often strictly better, reflecting the genuine strategic value of credibly committing first and shaping the follower's optimal response, which is why powerful supply chain parties (dominant retailers, sole-source suppliers) frequently do behave in a manner more consistent with Stackelberg leadership than simultaneous Nash competition

### Comparing Nash and Stackelberg Frameworks

| Dimension | Nash Equilibrium | Stackelberg Equilibrium |
| --- | --- | --- |
| Decision timing | Simultaneous (or effectively simultaneous) | Sequential: leader commits first, follower responds |
| Information structure | Neither party observes the other's choice before deciding | Follower observes leader's committed strategy |
| Typical relationship fit | Roughly balanced power, arm's-length relationships | Clear power asymmetry or genuine first-mover commitment |
| Typical solution technique | Simultaneous best-response equations solved jointly | Backward induction (solve follower's problem first, substitute into leader's) |
| Common finding | Double marginalization, suboptimal total supply chain profit versus centralized coordination | Leader generally achieves outcome at least as good as under Nash; follower's outcome depends on leader's strategic choice |

### Stackelberg and Nash Game Structures (svg_diagram)

```mermaid
flowchart TD
    A["Buyer-Supplier
    Strategic Interaction"] --> B{"Decision Timing
    and Power Structure?"}
    B -->|"Simultaneous,
    balanced power"| C["Nash Equilibrium
    Both choose strategy
    simultaneously, mutual
    best response"]
    B -->|"Sequential, clear
    leader/follower"| D["Stackelberg Equilibrium
    Leader commits first,
    Follower observes and
    responds optimally"]
    C --> E["Common Finding:
    Double Marginalization
    (Total profit below
    centralized optimum)"]
    D --> F["Leader anticipates
    Follower's best response
    via backward induction"]
    E --> G["Motivates Supply Chain
    Coordination Mechanisms"]
    F --> G
```

### Supply Chain Coordination Mechanisms as a Response

**Why Coordination Mechanisms Exist**

Because both Nash and (to a lesser extent) Stackelberg equilibria in a decentralized supply chain frequently produce a total supply chain profit below what a hypothetical centrally coordinated (single-decision-maker) solution would achieve, a substantial body of supply chain contracting literature focuses on designing coordination mechanisms, specifically structured contracts, that realign each party's individual incentive with the overall supply chain's joint interest, effectively "coordinating" the decentralized game to achieve (or approach) the centralized optimal outcome while still allowing each party to independently optimize their own profit under the new contract structure.

**Common Coordination Contract Types**

- **Buyback/returns contracts**: the supplier agrees to buy back unsold inventory from the buyer at a defined price, reducing the buyer's downside risk from over-ordering and thereby incentivizing a larger, more supply-chain-optimal order quantity than the buyer would otherwise choose
- **Revenue-sharing contracts**: the buyer pays a lower upfront wholesale price in exchange for sharing a portion of realized revenue with the supplier, aligning both parties' incentives around actual realized sales performance rather than just the initial order transaction
- **Quantity flexibility contracts**: allow the buyer some contractually defined flexibility to adjust order quantity after an initial commitment, based on better information that becomes available closer to the actual demand realization, reducing the cost of committing to an order quantity under high uncertainty
- **Two-part tariffs**: combine a fixed fee (unrelated to quantity) with a lower per-unit wholesale price, allowing the supplier to still capture desired total profit while setting a per-unit price that induces a supply-chain-optimal order quantity from the buyer

**Key Points**

- The general design principle behind most coordination contracts is to shift the effective marginal cost or marginal risk faced by the ordering party (the buyer) closer to the true marginal cost faced by the overall supply chain, correcting the double marginalization distortion that occurs when each party only considers their own private marginal cost or risk
- Coordination contracts require a degree of trust, information sharing, and contractual sophistication that not every buyer-supplier relationship has developed, meaning the choice of whether and which coordination mechanism to pursue is itself a strategic relationship-management decision, not simply a mechanical mathematical output of the game-theoretic analysis

### Practical Considerations and Limitations

**Information and Rationality Assumptions**

Both Nash and Stackelberg equilibrium concepts assume each party has reasonably accurate knowledge of the other party's payoff structure (cost function, demand information) and behaves according to rational, profit-maximizing logic. Real buyer-supplier relationships frequently involve incomplete or asymmetric information about the other party's true costs or constraints, and behavioral factors (relationship history, trust, non-purely-economic motivations) that pure game-theoretic equilibrium analysis does not directly capture. [Inference: the practical predictive accuracy of a specific game-theoretic model for any given real relationship depends on how closely that relationship's actual information structure and behavioral dynamics match the model's assumptions, and should be validated against observed behavior where possible rather than assumed.]

**Complementary Use with Other Methods**

Game-theoretic equilibrium analysis is frequently used to inform the design of behavioral rules within agent-based models (as covered under agent-based modeling of supplier behavior), providing a rationality benchmark against which observed or simulated boundedly-rational behavior can be compared, rather than being used as a standalone predictive tool in isolation from other analytical approaches.

**Key Points**

- Game-theoretic models are most valuable as a structural diagnostic tool, revealing why a given contract or relationship structure produces the incentive misalignment it does, and as a design tool for evaluating whether a proposed coordination contract genuinely realigns incentives, rather than as a precise predictive tool guaranteed to match real-world negotiated outcomes exactly
- The choice of Nash versus Stackelberg framing for a specific real buyer-supplier relationship should be grounded in genuine, verifiable understanding of that relationship's actual decision sequencing and power dynamic, since applying the wrong framework (assuming simultaneous decision-making in a relationship that actually has a clear first-mover, or vice versa) will produce a mismatched and potentially misleading equilibrium prediction

### Common Pitfalls

- Applying a standard single-party optimization model to a genuinely strategic, interdependent buyer-supplier decision, missing the equilibrium effects that would emerge from the other party's own rational, anticipatory response
- Selecting Nash or Stackelberg framing arbitrarily rather than based on the genuine decision-timing and power structure of the actual relationship being modeled
- Designing or recommending a coordination contract without accounting for the trust, information-sharing, and contractual sophistication genuinely present (or absent) in the specific relationship, risking a theoretically sound but practically unimplementable recommendation
- Treating game-theoretic equilibrium predictions as precise forecasts of real-world negotiated outcomes without acknowledging the simplifying rationality and information assumptions the underlying models depend on

**Related Topics**

- Agent-Based Modeling of Supplier Behavior
- Sourcing portfolio optimization under risk
- Supplier selection and order allocation optimization
- Network-level metrics: resilience, complexity, and concentration
- The Newsvendor Model and inventory decisions under uncertainty
- Supply chain contract design and incentive alignment