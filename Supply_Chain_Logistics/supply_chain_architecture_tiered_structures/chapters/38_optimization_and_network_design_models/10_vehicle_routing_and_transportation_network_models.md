## Vehicle Routing and Transportation Network Models


### Overview

Vehicle routing and transportation network models optimize how vehicles (trucks, delivery vans, rail cars) move goods across a transportation network, determining routes, sequencing, load assignment, and mode selection to minimize cost or distance while satisfying capacity, time window, and service constraints. This extends beyond the network flow and facility location problems covered elsewhere by explicitly modeling the vehicle as a resource that must complete a full round-trip or sequenced route, rather than treating flow as a continuous quantity moving independently along network edges.

### The Vehicle Routing Problem (VRP)

**Problem Statement**

Given a single depot, a fleet of vehicles with defined capacity, and a set of customers each with a known demand, determine a set of vehicle routes (each starting and ending at the depot) that collectively serve all customers at minimum total cost (typically total distance or total time), without any vehicle exceeding its capacity.

**Relationship to the Traveling Salesman Problem**

VRP is a generalization of the classical Traveling Salesman Problem (TSP), which seeks the shortest possible route visiting a set of locations exactly once and returning to the start, using a single vehicle with no capacity constraint. VRP extends TSP to multiple vehicles, each with limited capacity, requiring the additional decision of which customers to assign to which vehicle's route (a partitioning decision) on top of the route-sequencing decision.

**Basic MILP Formulation**

$$\text{Minimize} \sum_{(i,j)} c_{ij} \cdot x_{ijk}$$

Subject to:

$$\sum_{k} \sum_{j} x_{ijk} = 1 \quad \forall i \quad \text{(each customer visited exactly once)}$$



$$\sum_{i} d_i \cdot \left(\sum_j x_{ijk}\right) \leq Q_k \quad \forall k \quad \text{(vehicle capacity not exceeded)}$$

Plus subtour elimination constraints (preventing the solution from forming disconnected small loops that don't actually connect back to the depot), where $x_{ijk}$ is a binary variable indicating vehicle $k$ travels directly from location $i$ to location $j$, $d_i$ is customer $i$'s demand, and $Q_k$ is vehicle $k$'s capacity.

**Key Points**

- Subtour elimination constraints are a critical and non-trivial part of VRP (and TSP) formulations; without them, a mathematically valid solution to the simplified constraints could consist of several small, disconnected loops among subsets of customers rather than a single connected route through the depot, and the number of potential subtours grows combinatorially with problem size, making naive formulation impractical for anything beyond small instances
- VRP belongs to the class of NP-hard combinatorial optimization problems, meaning the computational effort required to find the provably optimal solution grows extremely rapidly with the number of customers, and exact solution methods (branch-and-cut, similar in spirit to the MILP solution methods covered under Mixed-Integer Linear Programming) become impractical for realistically sized problems (hundreds or thousands of stops) within useful time limits
- Because exact optimal solutions are frequently computationally impractical at real-world scale, VRP is one of the clearest examples in supply chain optimization where heuristic and metaheuristic methods (covered below) are the dominant practical solution approach rather than exact MILP solving

### Common VRP Variants

**Capacitated VRP (CVRP)**

The base formulation above: vehicles have a fixed capacity limit, no other complicating constraints.

**VRP with Time Windows (VRPTW)**

Adds a requirement that each customer be visited within a specified time window (e.g., between 9 AM and 11 AM), substantially increasing problem complexity since the model must now track elapsed time along each route in addition to accumulated load.

**Multi-Depot VRP (MDVRP)**

Extends the problem to multiple depots, requiring the model to jointly decide which depot serves which customers in addition to routing and sequencing, directly connecting this problem back to the facility location and network design decisions covered elsewhere.

**Pickup and Delivery VRP (PDVRP)**

Requires each route to handle both pickups and deliveries, often with precedence constraints (a pickup must occur before its corresponding delivery on the same route), common in reverse logistics, less-than-truckload consolidation, and ride-sharing-style applications.

**Heterogeneous Fleet VRP**

Allows vehicles with different capacities, cost structures, and sometimes different allowed road types (e.g., a smaller vehicle required for urban center deliveries with size restrictions), reflecting the reality that most real fleets are not composed of identical vehicles.

**Key Points**

- Time window constraints (VRPTW) are frequently the most operationally important variant in practice, since real commercial and residential deliveries typically do have genuine time constraints (business hours, customer availability, dock scheduling appointments), and ignoring them in the model while enforcing them operationally produces a mismatch between the optimized plan and what is actually executable
- Combining multiple variants simultaneously (a multi-depot, heterogeneous-fleet, time-windowed pickup-and-delivery problem) is common in real logistics operations and compounds computational difficulty substantially, making heuristic solution methods essentially mandatory rather than optional at this level of real-world complexity

### Solution Methods

**Exact Methods**

Branch-and-cut and column generation-based exact methods can solve VRP instances to proven optimality, but are typically practical only for smaller problem instances (tens to low hundreds of customers, depending on problem complexity and time available), given the NP-hard nature of the problem.

**Construction Heuristics**

Fast, simple methods that build an initial feasible solution quickly without guaranteeing optimality, commonly used either as a standalone practical solution for very large or time-sensitive problems, or as a starting point for further improvement heuristics:

- **Nearest neighbor**: iteratively add the nearest unvisited customer to the current route
- **Savings algorithm (Clarke-Wright)**: starts with a separate route for each customer, then iteratively merges routes that produce the greatest "savings" in total distance, a classic and still widely used VRP construction heuristic

**Improvement Heuristics (Local Search)**

Starting from an initial feasible solution, these methods iteratively search for small modifications that improve the solution:

- **2-opt / 3-opt**: reverses or rearranges segments of a route to remove inefficient crossing paths
- **Or-opt**: relocates a small chain of consecutive customers to a different position in the same or a different route

**Metaheuristics**

More sophisticated search strategies designed to escape local optima that simple local search can become trapped in:

- **Simulated annealing**: probabilistically accepts some worse-performing moves (with decreasing probability over the search process) to escape local optima
- **Tabu search**: maintains a memory of recently visited solutions to avoid cycling back to them, forcing exploration of new regions of the solution space
- **Genetic algorithms**: maintains a population of candidate solutions, combining and mutating them across generations to evolve improved solutions
- **Large Neighborhood Search (LNS)**: iteratively destroys and repairs a substantial portion of the current solution, allowing larger, more impactful moves than simple local search

**Key Points**

- Construction heuristics alone typically produce solutions meaningfully worse than optimal (commonly estimated in the range of 10–20% above optimal for simple methods, though this varies substantially by problem instance and is not a fixed universal figure), which is why they are frequently paired with subsequent improvement heuristics or metaheuristics rather than used as a final solution in isolation for cost-sensitive applications
- Metaheuristics generally produce solutions substantially closer to optimal than simple construction or local search heuristics alone, at the cost of longer computation time, and modern commercial routing software typically combines several of these techniques (e.g., a construction heuristic followed by large neighborhood search) rather than relying on any single method exclusively
- The appropriate solution method depends heavily on the operational time budget available: strategic, less time-sensitive routing decisions can justify longer-running, higher-quality metaheuristic searches, while real-time dynamic routing (adjusting routes in response to same-day order changes) requires much faster, if less precisely optimal, methods

### VRP Solution Method Spectrum (svg_diagram)

```mermaid
flowchart LR
    A["Exact Methods
    Branch-and-Cut,
    Column Generation"] -->|"Guaranteed optimal,
    but slow / limited scale"| B["Small Problems
    (tens-low hundreds
    of stops)"]
    C["Construction Heuristics
    Nearest Neighbor,
    Clarke-Wright Savings"] -->|"Fast but
    typically 10-20%+
    above optimal"| D["Large / Time-Sensitive
    Problems"]
    E["Metaheuristics
    Simulated Annealing, Tabu Search,
    Genetic Algorithms, LNS"] -->|"Good balance:
    near-optimal, scalable"| F["Most Real-World
    Commercial Routing"]
    C --> E
```

### Transportation Network Models Beyond Single-Vehicle Routing

**Mode Selection and Multi-Modal Optimization**

Beyond routing a single mode's vehicles, transportation network models frequently must select among transportation modes (truckload, less-than-truckload, rail, intermodal, air) for each shipment or lane, trading off cost, transit time, and carbon emissions, often formulated as an extension of the min cost flow structure covered elsewhere with mode-specific cost and capacity parameters on each network edge.

**Load Consolidation and Less-Than-Truckload (LTL) Optimization**

Determines how to combine multiple smaller shipments into consolidated loads (full truckloads or optimized LTL routings) to reduce total transportation cost, a combinatorial problem related to but distinct from customer-level vehicle routing, often solved as a bin-packing or set-partitioning problem alongside the routing decision.

**Dynamic and Real-Time Routing**

Modern transportation management systems increasingly support dynamic re-routing in response to real-time conditions (traffic, new order arrivals, cancellations, weather disruption), requiring the underlying routing algorithms to produce solutions fast enough for near-real-time re-optimization, favoring faster heuristic methods over slower exact or exhaustive metaheuristic searches for this specific use case.

**Key Points**

- Mode selection optimization connects directly to the emissions and sustainability objectives covered under multi-objective optimization, since different modes carry substantially different carbon intensity per ton-mile, making mode selection a meaningful lever in supply chain emissions reduction strategy, not solely a cost and speed decision
- Load consolidation optimization can produce substantial cost savings independent of route sequencing improvements, since combining multiple partial loads into fewer, fuller shipments reduces total vehicle-miles and cost even before route sequencing is optimized, meaning consolidation and routing optimization are complementary levers rather than substitutes for each other

### Common Pitfalls

- Applying VRP models without accounting for genuine time window constraints when they exist operationally, producing a mathematically optimized but practically inexecutable route plan
- Relying solely on simple construction heuristics (nearest neighbor, basic savings algorithm) for cost-sensitive, high-volume routing operations without a subsequent improvement or metaheuristic refinement step, leaving meaningful cost savings unrealized
- Treating routing optimization as independent from mode selection and load consolidation decisions, missing cost and emissions savings available from jointly optimizing these related but distinct levers
- Applying a computationally intensive exact or metaheuristic solution method in a real-time dynamic routing context where the required response time does not accommodate the method's typical solve time

**Related Topics**

- Min Cost Flow, Max Flow, and Shortest Path Algorithms
- Mixed-Integer Linear Programming for network optimization
- Supply chain network design and facility location models
- Multi-objective optimization for cost, service, risk, and emissions
- Bin-packing and load consolidation optimization
- Real-time transportation management systems and dynamic re-optimization