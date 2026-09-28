## Game Theory in Behavior


### Overview and Theoretical Foundation

Game theory, originally formalized in economics, was adapted to evolutionary biology principally by John Maynard Smith and George Price to analyze behavioral strategies whose fitness payoff depends on the strategies adopted by other individuals in the population, rather than being fixed independent of social context. This framework provides formal tools for predicting which behavioral strategies are expected to persist and predominate under natural selection when frequency-dependent interactions are involved.

### The Evolutionarily Stable Strategy (ESS) Concept

The central solution concept in evolutionary game theory is the **Evolutionarily Stable Strategy (ESS)**, defined as a strategy that, if adopted by the majority of a population, cannot be successfully invaded by any rare alternative (mutant) strategy under the influence of natural selection.

$$E(S,S) > E(M,S) \quad \text{or} \quad \left[E(S,S) = E(M,S) \text{ and } E(S,M) > E(M,M)\right]$$

Where $E(X,Y)$ denotes the expected payoff to strategy $X$ when played against strategy $Y$, $S$ is the resident (established) strategy, and $M$ is a rare mutant strategy. This condition formalizes that a strategy is evolutionarily stable if it outperforms any mutant when both are common (first condition), or if payoffs are equal in that scenario but the resident strategy outperforms the mutant when the mutant is rare (second condition, addressing cases requiring the tie-breaking criterion).

**Key Points**

- An ESS need not be the strategy that would maximize average population fitness; ESS analysis identifies which strategy is stable against invasion by rare alternatives, which can differ from the strategy that would be socially optimal for the population as a whole.
- An ESS can be a single "pure" strategy uniformly adopted by all individuals, or a stable mixed strategy, either maintained as a consistent probabilistic mix of behaviors within each individual, or as a stable polymorphism of distinct pure-strategy individuals coexisting at a stable frequency within the population.
- ESS analysis assumes an asexually reproducing, effectively infinite population at evolutionary (not necessarily ecological) equilibrium in its simplest classical form; numerous extensions relax these assumptions to incorporate finite populations, spatial structure, and more complex genetic systems.

### The Hawk-Dove Game

The Hawk-Dove game, introduced by Maynard Smith and Price, remains the foundational illustrative model in behavioral game theory, examining competition over an indivisible resource between individuals adopting either an escalating, injury-risking "Hawk" strategy or a display-only, non-injurious "Dove" strategy that retreats if opposed by escalation.

```mermaid
flowchart TD
    A[Hawk-Dove Contest] --> B[Hawk vs Hawk: Escalate, Risk Injury Cost C]
    A --> C[Hawk vs Dove: Hawk Wins Resource V, Dove Retreats]
    A --> D[Dove vs Dove: Share/Display, No Injury Risk]
    B --> E{C > V?}
    E -->|Yes| F[Stable Mixed ESS: Hawk and Dove Coexist]
    E -->|No| G[Hawk Strategy Fixes in Population]
```

**Key Points**

- When the cost of injury ($C$) exceeds the value of the contested resource ($V$), the model predicts a stable evolutionary mix of Hawk and Dove strategies at an equilibrium frequency determined by the specific $V/C$ ratio, rather than fixation of either pure strategy.
- When resource value exceeds injury cost ($V > C$), the model predicts that pure Hawk strategy becomes the ESS, since escalation is favorable regardless of opponent strategy under these payoff conditions.
- The basic Hawk-Dove model has been extended with additional strategies (such as "Bourgeois," which conditions behavior on ownership status, playing Hawk if owner and Dove if intruder) to explore how asymmetries such as prior residence can resolve contests without requiring universal escalation, relevant to observed patterns of reduced conflict at established territory boundaries.

### Iterated Games and the Evolution of Cooperation

While the single-encounter Hawk-Dove framework addresses one-shot contests, the evolution of cooperation between individuals with repeated interaction opportunities is more commonly analyzed using the **Iterated Prisoner's Dilemma**, in which two individuals repeatedly choose to cooperate or defect, with mutual cooperation yielding a moderate payoff to both, mutual defection yielding a lower payoff to both, and unilateral defection yielding the highest payoff to the defector at the cooperator's expense.

$$Payoff\ ordering: \quad T > R > P > S$$

Where $T$ (temptation to defect against a cooperator) is the highest payoff, $R$ (mutual reward for cooperation) is second highest, $P$ (mutual punishment for defection) is third, and $S$ (sucker's payoff for cooperating against a defector) is lowest; this payoff ordering defines the canonical Prisoner's Dilemma structure, in which defection is the dominant strategy in a single encounter despite mutual cooperation yielding a higher combined payoff than mutual defection.

**Key Points**

- Robert Axelrod's computational tournaments demonstrated that the simple **tit-for-tat** strategy (cooperate on the first move, then replicate the opponent's previous move on subsequent moves) performed remarkably well against a wide range of competing strategies in the iterated context, popularizing this strategy as an influential model for reciprocity-based cooperation.
- Tit-for-tat and related strategies are generally characterized by being "nice" (never defecting first), "retaliatory" (responding to defection), and "forgiving" (returning to cooperation following the opponent's return to cooperative behavior), a combination of properties associated with robust performance across diverse iterated game environments.
- [Inference] The evolutionary stability of reciprocal cooperation strategies in iterated games is generally sensitive to the probability of future interaction (a sufficiently high probability of continued interaction is required to favor cooperative strategies over unconditional defection) and to the presence of errors or noise in strategy implementation, which can destabilize simple tit-for-tat-like strategies in some model variants, motivating more error-tolerant strategy refinements in subsequent theoretical work.

### Signaling Games and the War of Attrition

**War of Attrition Model**

The War of Attrition model addresses contests resolved not through direct injurious escalation but through a costly persistence or endurance contest (e.g., prolonged competitive displays), in which the contestant willing to persist longest wins the contested resource, while both contestants incur a cost proportional to the duration of the contest.

$$ESS: \quad \text{persistence time} \sim \text{Exponential distribution with mean} = V$$

The mixed-strategy ESS solution to the basic War of Attrition model predicts that persistence times should be drawn from a negative exponential probability distribution with a mean equal to the value of the contested resource, a counterintuitive result reflecting the requirement that no fixed persistence time can be a stable pure strategy (since any fixed time could be invaded by a strategy persisting marginally longer).

**Sequential Assessment and Signaling**

Extensions to basic contest models incorporate sequential, information-revealing signaling exchanges (such as repeated, escalating display bouts) prior to potential physical escalation, allowing contestants to assess relative resource holding potential and resolve many contests without reaching the costliest stage of conflict, connecting game-theoretic contest models to signaling theory and the honest signaling frameworks addressing display reliability.

### Applications Beyond Dyadic Contests

**Key Points**

- Game-theoretic frameworks extend to sex ratio theory (analyzing the evolutionarily stable sex ratio a parent should produce given the fitness returns of sons versus daughters under differing conditions, such as local mate competition scenarios), producer-scrounger foraging dynamics, and the evolution of dispersal strategies under varying kin-structured and resource-competition contexts.
- Multi-player and spatially structured game-theoretic models represent significant extensions beyond the classical two-player, well-mixed population assumptions, addressing more ecologically realistic scenarios including spatial population structure, finite population size effects, and interactions among more than two strategy types simultaneously.

**Related Topics**

- Evolutionarily Stable Strategy: Formal Conditions and Extensions
- The Iterated Prisoner's Dilemma and Tit-for-Tat Strategy Evolution
- War of Attrition and Sequential Assessment Contest Models
- Sex Ratio Theory and Local Mate Competition
- The Bourgeois Strategy and Ownership Asymmetry Resolution
- Kin Selection Integration with Game-Theoretic Cooperation Models
- Spatial and Finite-Population Extensions to Classical ESS Theory