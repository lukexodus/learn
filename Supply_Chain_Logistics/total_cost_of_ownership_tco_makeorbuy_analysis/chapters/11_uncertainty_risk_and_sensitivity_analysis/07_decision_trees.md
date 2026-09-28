## Decision Trees


### Definition and Purpose

A decision tree is a graphical and analytical structure that maps out a sequence of decisions and chance events over time, together with the probabilities and outcomes associated with each branch, to identify the choice that optimizes expected value. In Total Cost of Ownership (TCO) and make-or-buy analysis, decision trees are used when the decision is not a single one-time choice but involves **sequential decisions** — for example, an initial make-or-buy commitment followed by a later capacity-expansion or re-sourcing decision that depends on how demand or supplier performance actually unfolds.

Where expected value analysis computes a single weighted average across parallel outcome states, decision tree analysis is the formal structural tool for applying that same expected-value logic across a *sequence* of decision points and chance events, particularly when later decisions are contingent on the resolution of earlier uncertainty.

### Structural Components

A decision tree is composed of three node types and the branches connecting them:

- **Decision nodes** (conventionally drawn as squares): Points where the decision-maker chooses among a set of alternatives (e.g., Make vs. Buy). The decision-maker controls which branch is taken.
- **Chance nodes** (conventionally drawn as circles): Points where an uncertain event resolves according to assigned probabilities (e.g., demand turns out to be low, base, or high). The decision-maker does not control which branch is taken; nature does.
- **Terminal nodes / endpoints** (conventionally drawn as triangles or simply as end-of-branch values): The final outcome value (cost, NPV, or TCO) associated with a complete path through the tree.

Every chance node's outgoing branches must have probabilities that sum to 1, since they represent a complete, mutually exclusive set of possible states.

### Evaluation Method: Backward Induction (Rollback)

Decision trees are solved using **backward induction**, also called "folding back" or "rollback": starting from the terminal nodes at the right-hand end of the tree and working leftward toward the initial decision node.

1. At each chance node, compute the expected value by probability-weighting all outgoing branch values, exactly as in standard expected value analysis:



   $$E[C_{\text{node}}] = \sum_i p_i \cdot C_i$$
2. At each decision node, select the branch with the most favorable expected value (lowest expected cost, or highest expected value/NPV) and assign that branch's value to the decision node, discarding the non-chosen branches' values for the purpose of upstream computation (though they remain visible in the tree for documentation of what was considered).
3. Repeat leftward until the initial decision node is resolved, yielding both the optimal initial decision and its expected outcome.

### Worked Example: Sequential Make-or-Buy with a Capacity Decision

Consider a make-or-buy decision where the initial choice (Year 1) is followed, two years later, by a possible capacity-expansion decision if demand turns out to be high. All values are cumulative TCO in $000s over the relevant horizon (lower is better); demand resolves after Year 1 with the probabilities shown.

```mermaid
flowchart LR
    D1["Decision Node 1:
    Make or Buy?"] -->|Make| M["Chance Node:
    Demand Level"]
    D1 -->|Buy| B["Chance Node:
    Demand Level"]

    M -->|p=0.30 Low| M1["TCO: $920K"]
    M -->|p=0.45 Base| M2["TCO: $1,180K"]
    M -->|p=0.25 High| D2["Decision Node 2:
    Expand capacity?"]

    D2 -->|Expand| M3["TCO: $1,340K"]
    D2 -->|Do not expand| M4["TCO: $1,510K"]

    B -->|p=0.30 Low| B1["TCO: $780K"]
    B -->|p=0.45 Base| B2["TCO: $1,050K"]
    B -->|p=0.25 High| B3["TCO: $1,590K"]
```

**Step 1 — Resolve Decision Node 2 (rightmost decision):**

Under the High-demand branch of Make, the decision-maker would choose the cheaper option:

$$\min(1{,}340,\ 1{,}510) = \$1{,}340K \text{ (Expand)}$$

This value, $1,340K, replaces Decision Node 2 in the tree for further backward computation.

**Step 2 — Resolve the Make chance node:**

$$E[C_{Make}] = 0.30(920) + 0.45(1{,}180) + 0.25(1{,}340)$$



$$E[C_{Make}] = 276 + 531 + 335 = \$1{,}142K$$

**Step 3 — Resolve the Buy chance node:**

$$E[C_{Buy}] = 0.30(780) + 0.45(1{,}050) + 0.25(1{,}590)$$



$$E[C_{Buy}] = 234 + 472.5 + 397.5 = \$1{,}104K$$

**Step 4 — Resolve Decision Node 1:**

$$\min(E[C_{Make}],\ E[C_{Buy}]) = \min(1{,}142,\ 1{,}104) = \$1{,}104K \text{ (Buy)}$$

**Interpretation**: The optimal initial decision is Buy, with an expected TCO of $1,104K, even though the tree also reveals that *if* Make were chosen and demand turned out high, the optimal follow-up decision would be to expand capacity rather than hold steady. This is the specific analytical value decision trees add over single-stage expected value analysis: they correctly account for the fact that a rational decision-maker will make the best available choice at each future decision point, not just at the initial one, and that anticipated future flexibility feeds back into the value of the initial decision itself.

### Diagram: Solved Tree with Backward Induction Values (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Sequential Make-or-Buy Decision Tree (svg_diagram)</text>

<rect x="40" y="170" width="40" height="40" fill="#f0ad4e" stroke="#333" />
<text x="60" y="195" text-anchor="middle" font-size="10" fill="#1a1a1a">D1</text>
<text x="60" y="225" text-anchor="middle" font-size="10" fill="#1a1a1a">EV=$1,104K</text>

<line x1="80" y1="180" x2="220" y2="90" stroke="#4a7ba6" stroke-width="2" />
<text x="140" y="120" font-size="10" fill="#4a7ba6">Make</text>
<circle cx="230" cy="85" r="18" fill="#8fbc8f" stroke="#333" />
<text x="230" y="88" text-anchor="middle" font-size="9" fill="#1a1a1a">EV=1142</text>

<line x1="80" y1="195" x2="220" y2="270" stroke="#c0504d" stroke-width="3" />
<text x="140" y="245" font-size="10" fill="#c0504d" font-weight="bold">Buy (chosen)</text>
<circle cx="230" cy="275" r="18" fill="#8fbc8f" stroke="#333" />
<text x="230" y="278" text-anchor="middle" font-size="9" fill="#1a1a1a">EV=1104</text>

<line x1="248" y1="268" x2="400" y2="230" stroke="#555" stroke-width="1.5" />
<text x="310" y="240" font-size="9" fill="#333">p=0.30 Low</text>
<text x="410" y="234" font-size="10" fill="#1a1a1a">$780K</text>
<line x1="248" y1="278" x2="400" y2="280" stroke="#555" stroke-width="1.5" />
<text x="310" y="273" font-size="9" fill="#333">p=0.45 Base</text>
<text x="410" y="284" font-size="10" fill="#1a1a1a">$1,050K</text>
<line x1="248" y1="288" x2="400" y2="330" stroke="#555" stroke-width="1.5" />
<text x="310" y="320" font-size="9" fill="#333">p=0.25 High</text>
<text x="410" y="334" font-size="10" fill="#1a1a1a">$1,590K</text>

<line x1="248" y1="78" x2="400" y2="40" stroke="#999" stroke-width="1.5" />
<text x="410" y="44" font-size="10" fill="#777">$920K (Low)</text>
<line x1="248" y1="85" x2="400" y2="90" stroke="#999" stroke-width="1.5" />
<text x="410" y="94" font-size="10" fill="#777">$1,180K (Base)</text>
<line x1="248" y1="92" x2="400" y2="140" stroke="#999" stroke-width="1.5" />
<text x="410" y="144" font-size="10" fill="#777">D2: Expand → $1,340K</text>

<rect x="560" y="330" width="14" height="14" fill="#f0ad4e" stroke="#333" />
<text x="580" y="341" font-size="10" fill="#333">Decision node</text>
<circle cx="567" cy="360" r="7" fill="#8fbc8f" stroke="#333" />
<text x="580" y="364" font-size="10" fill="#333">Chance node</text>
</svg>

### Sensitivity of the Decision to Probability Assumptions

Because backward induction is entirely driven by the assigned probabilities, decision tree conclusions should be stress-tested against changes in those probabilities — conceptually a tornado-diagram-style sensitivity analysis applied to the probability inputs themselves rather than to cost inputs. In the worked example, if the probability of high demand were increased from 0.25 to 0.45 (holding low/base proportional), $E[C_{Make}]$ would rise toward its high-demand value of $1,340K while $E[C_{Buy}]$ would rise toward $1,590K; re-solving at each candidate probability reveals the **probability threshold** at which the optimal initial decision flips from Buy to Make — directly analogous to the indifference-point concept in break-even analysis, but applied to a probability rather than a cost input.

### Incorporating Real Options and Managerial Flexibility

Decision trees are the standard analytical vehicle for valuing **managerial flexibility** in make-or-buy decisions — the ability to defer, expand, contract, or abandon a sourcing commitment as uncertainty resolves. A make-or-buy decision that ignores this flexibility (by evaluating Make and Buy as static, irreversible commitments) will generally understate the value of whichever alternative preserves more future optionality. This connects decision tree analysis directly to **real options analysis**, which applies option-pricing concepts (drawn from financial options theory) to formally value this kind of flexibility, often as an extension or alternative to a simple decision-tree rollback when the underlying uncertainty is better modeled as a continuous stochastic process rather than a small number of discrete states.

### Handling Discounting in Multi-Period Decision Trees

When decision tree branches span multiple years, terminal-node values should generally be expressed as **Net Present Value (NPV)** rather than raw undiscounted cost, since cash flows or costs occurring at different points in time are not directly comparable. This requires discounting each terminal node's cost stream at an appropriate discount rate before backward induction is performed, ensuring the expected-value comparison at each node reflects time-adjusted rather than nominal cost figures. [Inference] Using undiscounted nominal values in a multi-year tree with materially different cost timing across branches can produce a misleading optimal decision, particularly when one branch defers costs later than another.

### Relationship to Other Sensitivity and Risk Techniques

- **Expected value analysis**: Decision trees are the structural, sequential generalization of single-stage expected value analysis; every chance node within a decision tree is itself an expected value calculation.
- **Scenario analysis**: A decision tree's chance-node branches are essentially a set of scenarios with formally assigned probabilities; scenario analysis without probabilities can be viewed as a simplified, unweighted decision tree.
- **Tornado diagrams and break-even analysis**: Used to identify which cost inputs and probability estimates most affect the tree's rollback conclusion, and to find threshold values (cost or probability) at which the optimal branch choice changes.
- **Monte Carlo simulation**: For decision problems with continuous rather than discrete uncertainty, or with many sequential stages, Monte Carlo simulation of the full decision process (sometimes called stochastic dynamic programming or simulation-based rollback) can supplement or replace a hand-built discrete decision tree.

### Strengths

- Explicitly values managerial flexibility and sequential decision-making, which static TCO comparisons and single-stage expected value analysis both omit by construction.
- Makes the logic of a complex, multi-stage decision fully transparent and auditable — every probability, cost, and branch choice is visible in the tree structure, supporting stakeholder review and debate over specific assumptions.
- Naturally produces the optimal *contingent strategy* (a full plan of what to do at every future decision point under every possible resolution of uncertainty), not just the optimal initial choice.

### Limitations

- **Combinatorial complexity**: The number of branches grows multiplicatively with the number of sequential decisions and chance states, making large or highly granular trees difficult to construct and audit by hand; software-based decision-tree tools are commonly used once trees exceed a small number of stages.
- **Probability estimation burden**: Every chance node requires an explicit probability estimate, compounding the general challenge (shared with expected value analysis) of obtaining credible subjective probabilities, especially several stages deep into the tree where compounding uncertainty is hardest to estimate reliably.
- **Risk-neutral by default**: Standard backward induction, like expected value analysis generally, selects branches by expected value alone and does not inherently penalize variance or downside risk unless a risk-adjusted utility function is substituted for raw cost at the terminal nodes.
- **Discrete approximation**: Chance nodes model uncertainty as a small number of discrete states; continuous underlying uncertainty (e.g., demand that could take any value in a range) is necessarily approximated, and the coarseness of that approximation can materially affect the computed expected values if too few states are used.

### Related Topics

- Expected Value Analysis and Expected Value of Perfect Information (EVPI)
- Scenario Analysis for Correlated Input Variables
- Real Options Analysis and Valuing Managerial Flexibility
- Net Present Value (NPV) and Discounted Cash Flow TCO Models
- Monte Carlo Simulation for Full-Distribution Risk Assessment
- Break-Even and Probability Threshold Analysis