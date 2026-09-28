## System Dynamics Models of Supply Chains


### Overview

System dynamics (SD) models supply chains as continuous, interconnected feedback systems using stocks (accumulations, such as inventory or backlog), flows (rates of change, such as order rate or shipment rate), and feedback loops that connect them, capturing how a supply chain's aggregate behavior evolves over time due to the structure of its information and material flows, particularly delays and feedback, rather than through discrete individual entities or agents. System dynamics is the methodological origin of the bullwhip effect concept and remains the primary framework for understanding why supply chains oscillate, amplify, and exhibit counter-intuitive aggregate behavior even when every individual participant behaves in a locally reasonable way.

### Core Concepts

**Stocks and Flows**

A stock is an accumulation that exists at a point in time, measured independent of any flow rate (inventory level, backlog quantity, workforce headcount). A flow is a rate of change that adds to or drains a stock over time (order rate, production rate, shipment rate). The fundamental relationship between them is an integral/differential equation:

$$\text{Stock}(t) = \text{Stock}(0) + \int_0^t \big[\text{Inflow}(\tau) - \text{Outflow}(\tau)\big] \, d\tau$$

Or in discrete-time simulation form (commonly used in practical SD software implementations):

$$\text{Stock}(t) = \text{Stock}(t - \Delta t) + \big[\text{Inflow}(t) - \text{Outflow}(t)\big] \cdot \Delta t$$

**Feedback Loops**

A feedback loop exists when a system's output eventually influences its own future input, either reinforcing the original direction of change (a "positive" or reinforcing feedback loop, amplifying deviations) or counteracting it (a "negative" or balancing feedback loop, tending to stabilize the system around a goal or equilibrium). Supply chains contain numerous interacting feedback loops, an inventory-ordering feedback loop is a common balancing loop (low inventory triggers more ordering, which eventually replenishes inventory), but when combined with delays, this same balancing loop can produce oscillation rather than smooth stabilization.

**Time Delays**

SD places central emphasis on time delays, the lag between an action (placing an order) and its full effect (inventory actually replenished), as a primary structural cause of oscillation and instability in feedback systems. A balancing feedback loop that would smoothly correct a deviation with no delay can instead overshoot, correct in the opposite direction, overshoot again, and oscillate, purely as a consequence of delay length relative to the loop's natural correction dynamics, independent of any irrational behavior by the people managing the system.

**Key Points**

- The core SD insight, that oscillation and amplification can emerge purely from feedback structure and delay, without requiring any assumption of irrational or poorly-informed decision-making by participants, is foundational to understanding why the bullwhip effect occurs even among well-intentioned, reasonably skilled supply chain managers, reframing it as substantially a structural phenomenon rather than purely a managerial competence problem
- SD models operate at an aggregate level (total inventory, total order rate) rather than tracking individual discrete entities or agents, distinguishing it methodologically from both discrete event simulation (which tracks individual entities moving through processes) and agent-based modeling (which tracks individual heterogeneous agents), making SD particularly well suited to understanding aggregate, systemic dynamics rather than individual-level or entity-level detail

### The Bullwhip Effect Through a System Dynamics Lens

**Structural Origin**

The bullwhip effect, the amplification of demand variability as orders move upstream through a multi-echelon supply chain, is most classically explained and demonstrated through system dynamics modeling, most famously via the "Beer Distribution Game," a simulation exercise (originally developed at MIT) in which participants managing different echelons of a simple supply chain, using only locally available information and simple, individually reasonable ordering rules, reliably produce substantial demand amplification and oscillation purely from the structure of delays and feedback in the system, without any single participant behaving foolishly or irrationally.

**Contributing Structural Causes (Modeled via SD)**

- **Demand signal processing**: each echelon's ordering decision responds to its own immediate downstream order pattern rather than true end-consumer demand, and this local response, combined with common forecasting and safety-stock practices, amplifies variability at each successive upstream stage
- **Order batching**: periodic (rather than continuous) ordering, driven by fixed order cycles or minimum order quantities, converts a smooth downstream demand pattern into a lumpier, more variable upstream order pattern
- **Price fluctuation and forward buying**: promotional pricing or expected future price increases drive customers to order in advance of actual need, distorting the true underlying demand signal observed upstream
- **Rationing and shortage gaming**: during a perceived shortage, downstream parties may inflate orders beyond genuine need, anticipating that the upstream supplier will only partially fulfill orders (a rationing response), further amplifying the apparent demand signal

**Key Points**

- System dynamics modeling of the bullwhip effect demonstrates that each of these contributing causes can independently produce amplification, and that they compound when present simultaneously, providing a structural, quantifiable explanation for a phenomenon that might otherwise be attributed vaguely to "poor communication" or "bad forecasting" without identifying the specific structural mechanisms responsible
- The Beer Distribution Game and its SD-modeled variants remain widely used as both a research tool (for studying bullwhip magnitude under different structural and information-sharing conditions) and an educational tool (for demonstrating to supply chain practitioners, experientially, how feedback and delay produce amplification even under reasonable individual decision-making)

### Feedback Loop Diagram: Inventory-Ordering Dynamics (svg_diagram)

```mermaid
flowchart TD
    A["Perceived Inventory Gap
    (Desired minus Actual Inventory)"] -->|"Balancing loop:
    gap drives ordering"| B["Order Rate"]
    B -->|"Order/shipment
    delay"| C["Incoming Shipments
    (delayed effect)"]
    C -->|"Increases"| D["Actual Inventory Level"]
    D -->|"Reduces"| A
    E["Downstream Demand
    Variability"] -->|"Observed and
    responded to"| B
    B -.->|"Amplified order
    signal passed upstream"| F["Next Echelon's
    Perceived Demand"]
    F -.->|"Repeats same
    dynamic, one tier
    further upstream"| A
```

### System Dynamics Modeling Methodology

**Causal Loop Diagrams**

A qualitative modeling step, typically performed before building a full quantitative simulation, that maps the hypothesized feedback structure of a system using causal loop diagrams: variables connected by arrows indicating causal influence, with each connection labeled as either reinforcing (same-direction effect) or balancing (opposite-direction effect), collectively used to identify and communicate the dominant feedback loops believed to drive the system's behavior.

**Stock-and-Flow Diagrams**

The quantitative modeling structure that translates a causal loop diagram's qualitative structure into an explicit mathematical model, defining specific stocks, the flows that increase or decrease them, and the decision rules (often themselves influenced by other stocks, creating the feedback structure) governing flow rates.

**Simulation and Policy Testing**

Once built, an SD model is simulated forward over time (typically using specialized SD software, such as Vensim, Stella, or AnyLogic's SD modeling capability) to observe how the modeled system behaves, and used specifically to test the effect of alternative policies (a different ordering rule, a different information-sharing arrangement, a different lead time) on system-level outcomes such as oscillation magnitude, inventory cost, or service level, comparing modeled behavior under different structural or policy assumptions.

**Key Points**

- Causal loop diagramming is a valuable standalone qualitative analysis step even without proceeding to full quantitative simulation, since the process of explicitly mapping feedback structure frequently surfaces previously unrecognized or underappreciated feedback loops that inform strategic thinking about a supply chain's dynamic behavior, independent of whether a full quantitative model is subsequently built
- SD's primary practical value in supply chain policy testing lies in comparing the relative direction and magnitude of different structural interventions (e.g., "does reducing lead time by half meaningfully reduce bullwhip amplification, and by how much relative to improving demand信息-sharing instead") rather than in producing precise point forecasts of future system state, reflecting SD's traditional emphasis on understanding structural behavior patterns over precise quantitative prediction

### Comparing System Dynamics to Discrete Event Simulation and Agent-Based Modeling

| Dimension | System Dynamics | Discrete Event Simulation | Agent-Based Modeling |
| --- | --- | --- | --- |
| Level of representation | Aggregate stocks and flows | Individual entities moving through processes | Individual heterogeneous, decision-making agents |
| Time representation | Continuous (or fine discrete time steps) | Event-driven, jumps to next event | Typically discrete time steps or event-driven |
| Primary strength | Understanding feedback, delay, and oscillation at the aggregate/systemic level | Modeling queuing, congestion, and resource utilization in detailed operational processes | Modeling emergent behavior from heterogeneous, adaptive individual decision-making |
| Typical supply chain use | Bullwhip effect analysis, policy comparison, strategic behavior over time | Warehouse/production line design, congestion and throughput analysis | Supplier behavior, market dynamics, strategic/competitive interaction |

**Key Points**

- These three methodologies are complementary rather than strictly competing, and some modern simulation platforms (such as AnyLogic) explicitly support building hybrid models combining system dynamics, discrete event, and agent-based elements within a single model, reflecting that real supply chain phenomena frequently benefit from multiple modeling perspectives simultaneously
- Choosing among these three approaches (or a hybrid) should be driven by the specific nature of the question being asked: aggregate feedback and oscillation questions favor system dynamics, detailed operational process and congestion questions favor discrete event simulation, and heterogeneous individual decision-making and emergent competitive dynamics questions favor agent-based modeling

### Common Pitfalls

- Attributing bullwhip-effect-driven demand amplification purely to poor forecasting or inadequate managerial skill, missing the structural, delay-and-feedback-driven origin that system dynamics analysis reveals and that would persist even with well-executed forecasting under the same structural conditions
- Building a highly detailed, entity-level model when the actual question concerns aggregate feedback and oscillation dynamics, better and more efficiently addressed through a system dynamics approach at the aggregate stock-and-flow level
- Treating SD simulation output as a precise point forecast of future system state rather than as a tool for comparing the relative direction and magnitude of different structural or policy interventions, which is SD's primary methodological strength
- Skipping the qualitative causal loop diagramming step and proceeding directly to quantitative stock-and-flow modeling, missing the valuable structural insight and stakeholder alignment that the qualitative mapping process frequently provides

**Related Topics**

- Bullwhip effect and demand signal distortion across echelons
- Discrete Event Simulation of Supply Networks
- Agent-Based Modeling of Supplier Behavior
- Multi-echelon inventory models: Clark-Scarf, METRIC, and Guaranteed Service
- Multi-tier performance visibility and cascading KPIs
- The Beer Distribution Game and experiential bullwhip research