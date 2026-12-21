## Table of Contents: Network Optimization & Linear Programming (Logistics, Transport, Supply Chain Context)

### Optimization Modeling Foundations for Logistics and Supply Chains

- Role of optimization in logistics, transportation, and supply chain decisions
- Strategic, tactical, and operational planning levels
- Descriptive, predictive, and prescriptive analytics
- Anatomy of an optimization model: variables, objective, constraints, parameters
- Taxonomy of optimization problems: LP, IP, MIP, NLP, stochastic, robust
- Linear programming assumptions: proportionality, additivity, divisibility, certainty
- Supply chain structure and flows from suppliers to customers
- Translating business problems into mathematical models
- Optimization modeling lifecycle from problem definition to deployment
- Model validation, verification, and sanity checking
- Common modeling pitfalls and good modeling practice

### Mathematical and Computational Foundations

- Vectors, matrices, and matrix operations
- Linear independence, rank, and basis
- Systems of linear equations and Gaussian elimination
- Convex sets, convex functions, and convex combinations
- Hyperplanes, halfspaces, polyhedra, and extreme points
- Gradients, Hessians, and unconstrained optimality conditions
- Probability and expectation for planning under uncertainty
- Algorithm analysis and Big O notation
- Computational complexity: P, NP, NP hard, NP complete
- Problem reductions and the hardness of logistics problems
- Data structures for algorithms: arrays, heaps, queues, hash tables
- Numerical precision, floating point error, and tolerances

### Modeling Languages and Optimization Software

- Spreadsheet modeling and Excel Solver
- Algebraic modeling languages: AMPL, GAMS, AIMMS
- Python modeling: Pyomo, PuLP, Gurobipy, CVXPY, linopy
- JuMP and the Julia optimization ecosystem
- Google OR Tools modeling
- Commercial solvers: Gurobi, CPLEX, Xpress, COPT, MOSEK
- Open source solvers: HiGHS, SCIP, CBC, GLPK
- Solver selection and licensing considerations
- Separation of model and data
- Network and graph libraries: NetworkX, igraph, OR Tools graph
- Routing tools: OSRM, Valhalla, VROOM, PyVRP
- Benchmark libraries: MIPLIB, TSPLIB, CVRPLIB, OR Library
- Version control, testing, and reproducibility for models

### Linear Programming Formulation Techniques

- Decision variables, objective function, and constraint design
- Standard form and canonical form
- Slack, surplus, and artificial variables
- Free variables and variable bounds
- Graphical solution method for two variables
- Feasible region, optimal vertex, and alternative optima
- Infeasibility and unboundedness
- Flow balance and inventory balance constraints
- Capacity and linking constraints
- Linearizing absolute values
- Minimax and maximin objectives
- Piecewise linear convex cost functions
- Fractional objectives and the Charnes Cooper transformation
- Goal programming and deviation variables

### Classic Linear Programming Models in Logistics and Supply Chains

- Product mix and resource allocation
- Blending and diet problems
- Multi period production and inventory planning
- Aggregate planning with workforce, overtime, and subcontracting
- Distribution and allocation models
- Capacity allocation across plants, warehouses, and carriers
- Fleet allocation and relaxed vehicle assignment
- Workforce and shift scheduling relaxations
- Data envelopment analysis for depot and carrier efficiency
- Two person zero sum games as linear programs
- Least absolute deviation and Chebyshev regression as linear programs

### Geometry and Theory of Linear Programming

- Fundamental theorem of linear programming
- Basic solutions and basic feasible solutions
- Equivalence of vertices, extreme points, and basic feasible solutions
- Degeneracy and its geometric meaning
- Adjacent vertices and edges of polyhedra
- Representation theorem for polyhedra
- Recession cones and unbounded directions
- Farkas lemma and theorems of the alternative
- Optimality conditions for linear programs
- Existence of optimal solutions

### Simplex Method

- Basic and nonbasic variables
- Simplex tableau and dictionary forms
- Entering variable selection and reduced costs
- Minimum ratio test and leaving variable selection
- Pivoting operations
- Big M method
- Two phase simplex method
- Degeneracy, stalling, and cycling
- Bland's rule and lexicographic anti cycling rules
- Revised simplex method
- Bounded variable simplex method
- Basis factorization and update schemes
- Pricing strategies: Dantzig, steepest edge, devex
- Warm starts and basis reuse
- Worst case versus practical performance of simplex

### Duality Theory

- Constructing the dual from the primal
- Primal dual conversion rules
- Weak duality theorem
- Strong duality theorem
- Complementary slackness conditions
- Economic interpretation of dual variables
- Shadow prices and reduced costs
- Dual simplex method
- Primal dual algorithms
- Certificates of infeasibility and unboundedness
- Duality in shortest path, maximum flow, and minimum cost flow
- Lagrangian view of LP duality
- Dual prices for lane, capacity, and resource valuation

### Sensitivity Analysis and Parametric Programming

- Allowable ranges for objective coefficients
- Allowable ranges for right hand sides
- Changes in constraint matrix coefficients
- Adding new variables and new constraints
- Simultaneous changes and the hundred percent rule
- Parametric objective and right hand side analysis
- Interpreting solver sensitivity reports
- Degeneracy caveats for shadow prices
- Scenario and what if analysis
- Capacity expansion evaluation using dual values

### Interior Point Methods and Modern LP Algorithms

- Barrier functions and the central path
- Primal dual interior point methods
- Predictor corrector methods
- Karmarkar's projective algorithm
- Ellipsoid method and polynomial solvability of LP
- Crossover to basic solutions
- Simplex versus interior point trade offs
- Presolve techniques for linear programs
- Scaling and numerical conditioning
- First order methods for large scale LP such as PDLP
- GPU accelerated and parallel LP solving

### Decomposition Methods for Large Scale LP

- Block angular and staircase structures
- Dantzig Wolfe decomposition
- Column generation fundamentals
- Benders decomposition
- Lagrangian relaxation
- Subgradient optimization
- Bundle methods and dual stabilization
- Kelley's cutting plane method
- Row and constraint generation
- Price directive versus resource directive decomposition
- Convergence and tailing off behavior
- Parallel and distributed decomposition

### Network Modeling Fundamentals

- Graph terminology: nodes, arcs, edges, paths, cycles, trees
- Directed, undirected, bipartite, and multigraphs
- Network representations: adjacency matrix, adjacency list, incidence matrix
- Supply, demand, and transshipment nodes
- Flow conservation and capacity constraints
- Lower bounds on flows and circulations
- Arc based versus path based formulations
- Node splitting and node capacities
- Super source and super sink constructions
- Relationships among network flow problem families
- Connectivity, strongly connected components, and cuts
- Graph traversal: breadth first and depth first search
- Total unimodularity and integrality of network matrices
- Spanning tree structure of basic solutions
- Modeling logistics systems as graphs

### Shortest Path Problems

- Shortest path as an LP and network flow problem
- Label setting and label correcting frameworks
- Dijkstra's algorithm
- Bellman Ford algorithm
- Shortest paths in directed acyclic graphs
- Negative cycles and their detection
- Priority queue implementations and complexity
- Floyd Warshall algorithm
- Johnson's algorithm for all pairs
- A star search and admissible heuristics
- Bidirectional search
- Contraction hierarchies and road network speedup techniques
- K shortest paths
- Resource constrained shortest paths
- Time dependent shortest paths
- Turn penalties and turn restrictions
- Multi criteria and reliable shortest paths
- Applications: route planning, lane selection, and navigation

### Maximum Flow and Minimum Cut

- Maximum flow problem formulation
- Residual networks and augmenting paths
- Max flow min cut theorem
- Ford Fulkerson method
- Edmonds Karp algorithm
- Dinic's algorithm
- Capacity scaling algorithms
- Push relabel algorithms
- Multiple source and multiple sink problems
- Node capacitated maximum flow
- Feasible flows with lower bounds
- Global minimum cut and Gomory Hu trees
- Network reliability and vulnerability analysis
- Applications: terminal throughput, pipeline capacity, evacuation, bottleneck identification

### Minimum Cost Flow Problems

- Minimum cost flow formulation
- Optimality conditions: negative cycles, reduced costs, node potentials
- Cycle canceling algorithm
- Successive shortest path algorithm
- Primal dual algorithm for minimum cost flow
- Out of kilter algorithm
- Network simplex algorithm
- Capacity scaling and cost scaling algorithms
- Strongly polynomial algorithms
- Problem transformations into minimum cost flow
- Generalized network flows with gains and losses
- Convex cost network flows
- Minimum cost flow with side constraints
- Sensitivity analysis for network flows
- Applications: distribution planning, container repositioning, fleet flow, production inventory networks

### Transportation Problem

- Transportation problem formulation and tableau
- Balanced and unbalanced problems with dummy nodes
- Northwest corner method
- Least cost method
- Vogel's approximation method
- Stepping stone method
- MODI method
- Transportation simplex algorithm
- Degeneracy in transportation problems
- Prohibited routes and route capacities
- Sensitivity analysis in transportation problems
- Bottleneck and time minimizing transportation problems
- Fixed charge transportation problem
- Multi product and multi stage transportation problems
- Applications: plant to warehouse allocation, sourcing, and distribution planning

### Transshipment and Hub Network Flows

- Transshipment problem formulation
- Conversion of transshipment to transportation form
- Intermediate nodes: cross docks, hubs, ports, terminals
- Capacitated transshipment and node throughput limits
- Multi echelon distribution flow models
- Hub and spoke flow models
- Direct shipping versus consolidation trade offs
- Lateral transshipment in inventory systems

### Assignment and Matching Problems

- Assignment problem formulation
- Hungarian algorithm
- Auction algorithm
- Unbalanced and maximization assignment problems
- Bottleneck assignment problem
- Generalized assignment problem
- Quadratic assignment problem
- Maximum cardinality bipartite matching
- Hall's marriage theorem and König's theorem
- Weighted matching in general graphs and the blossom algorithm
- Stable matching and the Gale Shapley algorithm
- Applications: driver to load matching, dock door assignment, task allocation, ride matching

### Spanning Trees and Tree Problems

- Minimum spanning tree problem
- Kruskal's algorithm
- Prim's algorithm
- Boruvka's algorithm
- Cut and cycle optimality conditions
- Matroids and greedy optimality
- Degree constrained and capacitated spanning trees
- Minimum arborescence and Edmonds algorithm
- Steiner tree problem
- Spanning tree LP formulations
- Applications: pipeline layout, backbone design, collection trees

### Multi Commodity Network Flows

- Arc based and path based multi commodity formulations
- Coupled bundle capacity constraints
- Minimum cost multi commodity flow
- Maximum multi commodity flow and concurrent flow
- Fractional solutions and integrality gaps
- Unsplittable and single path flows
- Price directive decomposition
- Resource directive decomposition
- Column generation for path formulations
- Lagrangian relaxation of bundle constraints
- Fixed charge multi commodity flows
- Applications: freight consolidation, LTL networks, rail blocking, liner shipping

### Dynamic Network Flows and Time Expanded Models

- Space time network construction
- Holdover arcs and storage modeling
- Flows over time and transit times
- Quickest flow and earliest arrival flow
- Time discretization trade offs
- Dynamic discretization discovery
- Dynamic transshipment and inventory networks
- Fleet and container repositioning models
- Time windows in network models
- Rolling horizon implementation

### Project Networks and Critical Path Analysis

- Activity on node and activity on arc representations
- Critical path method
- Slack, float, and critical activities
- PERT and probabilistic activity durations
- Project crashing and time cost trade offs
- Linear programming formulation of crashing
- Resource constrained project scheduling
- Project planning for facility rollouts and network migrations

### Dynamic Programming and Sequential Decision Making

- Principle of optimality and Bellman equations
- Forward and backward recursion
- Dynamic programming for knapsack and resource allocation
- Dynamic programming for routing subproblems
- Held Karp dynamic programming for TSP
- Curse of dimensionality and state space reduction
- Stochastic dynamic programming
- Markov decision processes
- Value iteration and policy iteration
- Approximate dynamic programming
- Reinforcement learning for sequential logistics decisions
- Rolling horizon and model predictive control
- Online optimization and competitive analysis

### Integer Programming Formulation Techniques

- Why integer variables: indivisibility, logic, and fixed costs
- Binary variables and logical constraints
- Big M constraints and tightening
- Indicator constraints
- Fixed charge and setup cost modeling
- Either or and if then constraints
- Disjunctive programming
- Set covering, set packing, and set partitioning
- Knapsack and multiple knapsack constraints
- Semi continuous and minimum batch size variables
- Piecewise linear nonconvex functions with binary variables
- Special ordered sets
- Quantity discounts and economies of scale
- Linearizing products of binary variables
- Symmetry in formulations
- Strong versus weak formulations
- Extended formulations

### Integer Programming Solution Methods

- LP relaxation and integrality gap
- Complete and implicit enumeration
- Branch and bound
- Branching variable and node selection strategies
- Strong branching and reliability branching
- Cutting plane methods
- Gomory fractional and mixed integer cuts
- Mixed integer rounding cuts
- Cover cuts and lifted cover inequalities
- Flow cover and flow path inequalities
- Clique and odd hole cuts
- Branch and cut
- Preprocessing, probing, and bound tightening
- Primal heuristics: rounding, diving, feasibility pump, RINS
- Lagrangian relaxation for integer programs
- Optimality gaps, bounds, and termination criteria
- Symmetry handling in branch and bound
- Parallel branch and bound

### Polyhedral Theory and Valid Inequalities

- Convex hulls and integer hulls
- Valid inequalities, facets, and dimension
- Chvatal Gomory closure and rank
- Lifting techniques
- Total dual integrality
- Ideal and perfect formulations
- Polyhedra of knapsack, set covering, and matching problems
- Polyhedra of the traveling salesman problem
- Separation problems and polynomial separation
- Disjunctive cuts and lift and project

### Packing, Cutting, and Loading Problems

- Knapsack problem variants
- One dimensional bin packing
- Cutting stock problem and Gilmore Gomory column generation
- Arc flow formulations for packing problems
- Two dimensional packing and strip packing
- Three dimensional container loading
- Pallet loading and mixed pallet building
- Loading constraints: stability, fragility, last in first out
- Routing with two dimensional and three dimensional loading constraints
- Ship stowage and container stacking
- Packing heuristics: first fit, best fit, extreme points

### Facility Location Problems

- Classification of location models
- Center of gravity and continuous location
- Weber problem and Weiszfeld algorithm
- P median problem
- P center problem
- Set covering location problem
- Maximal covering location problem
- Uncapacitated facility location problem
- Capacitated facility location problem
- Single source versus multiple source assignment
- Multi echelon facility location
- Dynamic and multi period location
- Location inventory models
- Hub location problems
- Reverse logistics and closed loop network location
- Competitive facility location
- Lagrangian, dual ascent, and Benders approaches to location
- Service territory design and districting

### Network Design Problems

- Fixed charge network design
- Capacitated network design
- Multi commodity capacitated fixed charge network design
- Cut set, flow cover, and metric inequalities
- Service network design for freight carriers
- Hierarchical and hub and spoke network design
- Strategic supply chain network design
- Transportation network design: link addition and expansion
- Multi period and phased network design
- Benders and relaxation based algorithms for network design
- Survivable and resilient network design
- Network interdiction and protection

### Traveling Salesman and Arc Routing Problems

- Traveling salesman problem formulations
- Miller Tucker Zemlin constraints
- Dantzig Fulkerson Johnson subtour elimination constraints
- Flow based and time indexed formulations
- Subtour separation by minimum cut
- Held Karp relaxation and one tree bounds
- Branch and cut for the TSP
- Nearest neighbor and insertion heuristics
- Christofides algorithm
- Two opt and three opt local search
- Or opt moves
- Lin Kernighan and LKH heuristics
- Asymmetric TSP
- TSP with time windows
- Prize collecting TSP and orienteering
- Chinese postman problem
- Rural postman problem
- Capacitated arc routing problem

### Vehicle Routing Problems

- Capacitated vehicle routing problem
- Two index, three index, and set partitioning formulations
- Rounded capacity cuts
- Vehicle routing with time windows
- Pickup and delivery problem
- Dial a ride problem
- Backhauls and mixed loads
- Heterogeneous fleet VRP
- Multi depot VRP
- Open VRP
- Split delivery VRP
- Multi trip and multi compartment VRP
- Periodic VRP
- Inventory routing problem
- Production routing problem
- Location routing problem
- Two echelon VRP
- Electric vehicle routing with charging
- Stochastic and dynamic VRP
- Clarke Wright savings algorithm
- Sweep algorithm and cluster first route second
- Route improvement operators: relocate, exchange, cross exchange
- Tabu search for VRP
- Adaptive large neighborhood search for VRP
- Hybrid genetic search for VRP
- Hours of service, break scheduling, and driver regulations
- Rich VRP and real world side constraints
- Benchmark instances and evaluation methodology

### Column Generation, Branch and Price, and Labeling Algorithms

- Restricted master problem and pricing subproblem
- Dantzig Wolfe reformulation for integer programs
- Set partitioning master problems
- Elementary shortest path problem with resource constraints
- Labeling algorithms and dominance rules
- Ng route and cycle elimination relaxations
- Bidirectional labeling and completion bounds
- Dual stabilization techniques
- Branching rules: Ryan Foster, arc, and variable branching
- Subset row cuts and robust cuts
- Diving and restricted master heuristics
- Applications: cutting stock, VRP, crew scheduling, generalized assignment

### Scheduling and Resource Allocation in Operations

- Scheduling problem classification and notation
- Single machine, parallel machine, flow shop, and job shop models
- Time indexed and precedence based formulations
- Dispatching rules
- Appointment scheduling for docks, gates, and yards
- Dock door assignment
- Staff scheduling and rostering
- Maintenance scheduling for fleets
- Real time rescheduling under disruptions

### Crew, Fleet, and Timetable Planning

- Timetable design and periodic timetabling
- Line planning and frequency setting
- Vehicle scheduling as a minimum cost flow problem
- Multi depot vehicle scheduling
- Crew pairing as set partitioning
- Crew rostering and work rules
- Fleet assignment problem
- Aircraft routing and tail assignment
- Rolling stock and locomotive assignment
- Integrated vehicle and crew scheduling
- Robust scheduling and delay buffers
- Disruption management and recovery

### Production, Inventory, and Lot Sizing Models

- Aggregate production planning
- Master production scheduling
- Material requirements planning and bill of materials explosion
- Economic order quantity and extensions
- Newsvendor model and base stock policies
- Uncapacitated lot sizing and Wagner Whitin
- Capacitated lot sizing problem
- Multi level lot sizing
- Setup times and setup carryover
- Strong formulations for lot sizing
- Joint replenishment problem
- Production and distribution planning
- Multi echelon inventory optimization
- Safety stock placement and guaranteed service models
- Inventory allocation and fair share allocation

### Supply Chain Network Planning

- Strategic network design versus tactical network planning
- Supply chain master planning models
- Sales and operations planning optimization
- Capacity planning and expansion
- Make versus buy and outsourcing decisions
- Multi sourcing and source allocation
- Distribution requirements planning
- Available to promise and order promising
- Global supply chain models: duties, tariffs, exchange rates
- Cost to serve and customer profitability
- Inventory positioning and postponement
- Milk run and inbound logistics design

### Sourcing and Procurement Optimization

- Supplier selection and order allocation
- Quantity discount and volume discount modeling
- Combinatorial auctions and winner determination
- Transportation procurement and lane bidding
- Carrier selection and contract allocation
- Bid evaluation with side constraints
- Spot versus contract carrier trade offs
- Capacity reservation and option contracts

### Freight Transportation Planning

- Freight system overview and cost structure
- Freight rate structures and cost functions
- Mode choice and modal split optimization
- Full truckload versus less than truckload planning
- Load consolidation and shipment pooling
- Tour planning and driver assignment
- Fleet sizing and fleet mix
- Empty vehicle repositioning
- Drayage and container pickup and delivery
- Intermodal network optimization
- Backhaul matching and load boards
- Collaborative transportation and horizontal cooperation

### Road Freight and Last Mile Delivery

- Urban freight and city logistics models
- Last mile network design
- Delivery time window assignment and slot management
- Parcel locker and pickup point location
- Same day delivery and dynamic dispatching
- Crowdsourced and gig delivery optimization
- Multi echelon urban distribution with satellites
- Delivery zone design and territory balancing
- Failed delivery and returns handling
- Hazardous materials routing

### Maritime and Port Logistics

- Liner shipping network design
- Ship scheduling and tramp shipping
- Fleet deployment and vessel speed optimization
- Container ship stowage planning
- Empty container repositioning
- Berth allocation problem
- Quay crane assignment and scheduling
- Container yard storage and stacking
- Terminal truck scheduling and gate operations
- Hinterland and port inland transport
- Weather routing and fuel bunkering

### Rail Transport Optimization

- Railway infrastructure and capacity modeling
- Rail freight service design and train blocking
- Train timetabling and conflict resolution
- Train routing and platform assignment
- Railcar distribution and fleet management
- Yard operations and shunting
- Maintenance and track possession scheduling
- Real time train dispatching and rescheduling

### Air Transport Optimization

- Airline network and hub design
- Schedule design and frequency planning
- Gate and stand assignment
- Runway sequencing and slot allocation
- Air traffic flow management
- Airport ground handling and baggage operations
- Air cargo network and capacity planning
- Irregular operations and recovery

### Public Transit and Urban Mobility

- Transit network and route design
- Frequency setting and headway optimization
- Stop location and spacing
- Transfer synchronization and timed transfers
- Demand responsive transit
- Ride sharing and pooling optimization
- Bike and scooter sharing rebalancing
- Electric bus charging scheduling
- Autonomous vehicle fleet dispatching

### Warehouse and Distribution Center Optimization

- Warehouse layout and design optimization
- Storage location assignment and slotting
- Receiving and put away optimization
- Order batching and wave planning
- Order picking routing as a TSP variant
- Zone picking and pick path design
- Workforce planning and task interleaving
- Cross docking operations planning
- Automated storage and retrieval systems scheduling
- Robotic and goods to person systems
- Inventory allocation across distribution centers
- Dock capacity and truck loading sequencing

### Revenue Management and Pricing in Transport

- Capacity based pricing fundamentals
- Network revenue management as a linear program
- Bid price control and displacement costs
- Booking limits and nested protection levels
- Choice based network revenue management
- Overbooking models
- Freight revenue management and spot pricing
- Demand estimation and price elasticity modeling

### Stochastic Programming and Robust Optimization

- Sources of uncertainty in logistics and supply chains
- Two stage stochastic programming with recourse
- Multi stage stochastic programming
- Scenario generation and reduction
- Sample average approximation
- Value of the stochastic solution and expected value of perfect information
- L shaped method and stochastic Benders decomposition
- Progressive hedging
- Chance constrained programming
- Robust optimization with box, ellipsoidal, and polyhedral uncertainty sets
- Budgeted uncertainty and the Bertsimas Sim approach
- Adjustable robust optimization
- Distributionally robust optimization
- Risk measures: value at risk and conditional value at risk
- Stochastic network flows, routing, and location under uncertainty
- Out of sample testing of stochastic solutions

### Multi Objective Optimization and Goal Programming

- Pareto optimality and efficient frontiers
- Weighted sum method
- Epsilon constraint method
- Lexicographic and preemptive optimization
- Goal programming: weighted and preemptive
- Compromise programming and Tchebycheff methods
- Multi objective shortest path and network flow
- Trade offs among cost, service, and emissions
- Fairness, equity, and balanced workload objectives
- Multi criteria decision methods: AHP and TOPSIS

### Nonlinear, Convex, and Conic Optimization

- Convex programming essentials
- Karush Kuhn Tucker conditions
- Lagrangian duality for nonlinear programs
- Quadratic programming
- Second order cone programming
- Mixed integer quadratic and conic programming
- Piecewise linear approximation of nonlinear functions
- Outer approximation and generalized Benders decomposition
- Mixed integer nonlinear programming overview
- Nonlinear cost functions: economies of scale, congestion, fuel consumption
- Nonlinear network flow problems and the Frank Wolfe algorithm
- Global optimization and spatial branch and bound

### Equilibrium, Bilevel, and Game Theoretic Models

- Wardrop user equilibrium and system optimum
- Traffic assignment problem
- Price of anarchy and congestion externalities
- Spatial price equilibrium
- Variational inequalities and complementarity problems
- Bilevel optimization fundamentals
- Stackelberg games and leader follower models
- Toll setting and network pricing
- Attacker defender and network interdiction models
- Cooperative game theory: Shapley value, core, nucleolus
- Cost allocation in collaborative logistics
- Supply chain contracts and coordination

### Heuristics and Metaheuristics

- Constructive and greedy heuristics
- Local search and neighborhood structures
- First improvement versus best improvement
- Simulated annealing
- Tabu search
- Variable neighborhood search
- Iterated local search
- GRASP
- Large neighborhood search and adaptive large neighborhood search
- Genetic and memetic algorithms
- Ant colony optimization
- Particle swarm optimization
- Multi objective evolutionary algorithms such as NSGA II
- Solution encoding and constraint handling
- Parameter tuning and automated algorithm configuration
- Statistical comparison of heuristics
- Approximation algorithms and performance guarantees

### Matheuristics and Hybrid Methods

- Relax and fix
- Fix and optimize
- Local branching
- Relaxation induced neighborhood search
- Lagrangian heuristics
- Heuristic column generation
- Route recombination via set partitioning
- Constraint programming basics: domains, propagation, search
- Global constraints for scheduling and routing
- CP SAT modeling
- Hybrid constraint programming and mixed integer programming
- Warm starting exact solvers with heuristic solutions

### Simulation and Queueing Models for Logistics Systems

- Discrete event simulation fundamentals
- Monte Carlo simulation for supply chain risk
- Queueing theory basics: Poisson arrivals, exponential service, multiple servers
- Queueing models for terminals, gates, and docks
- Agent based simulation of logistics systems
- Simulation optimization methods
- Validating optimization solutions through simulation
- Digital twins of supply chains and networks

### Solver Performance Engineering and Debugging

- Reading and interpreting solver logs
- Solver parameters and automated tuning
- Formulation tightening for performance
- Big M selection and numerical tolerances
- Scaling and numerical issues
- Diagnosing infeasibility with IIS and relaxations
- MIP starts, warm starts, and solution hints
- Callbacks, lazy constraints, and user cuts
- Symmetry breaking in practice
- Time limits, gap tolerances, and anytime behavior
- Solution pools and multiple solutions
- Unit testing and regression testing of models
- Benchmark design and performance profiling

### Data, Geospatial, and Cost Modeling

- Data sources: ERP, TMS, WMS, telematics, and order histories
- Data cleaning, aggregation, and customer clustering
- Demand aggregation and forecast inputs
- Geocoding and address standardization
- Distance and travel time matrices
- Road network data and OpenStreetMap
- Straight line versus road distances and circuity factors
- Time dependent travel times and traffic data
- Transportation cost structures and tariffs
- Fixed, variable, and step cost estimation
- Inventory carrying and warehouse cost modeling
- Service level and penalty cost modeling
- Handling missing and uncertain data
- Network and flow visualization

### Deployment, Integration, and Decision Support

- Optimization inside TMS, WMS, ERP, and advanced planning systems
- Batch versus real time optimization
- Event driven reoptimization
- REST APIs and microservices for optimization
- Containerization and cloud deployment
- Monitoring, logging, and model governance
- Decision support interface design
- Explainability of optimization results
- Human in the loop planning and overrides
- Scenario management and what if tooling
- KPI design and performance measurement
- Business case development and change management

### Machine Learning, AI, and Emerging Technologies

- Predict then optimize workflows
- Decision focused learning
- Learning to branch and learning to cut
- Algorithm selection and solver configuration with machine learning
- Neural networks for combinatorial optimization
- Graph neural networks for routing and network problems
- Reinforcement learning for routing and dispatching
- Embedding trained models in mixed integer programs
- Large language models for optimization formulation and code generation
- Validation of AI generated optimization models
- Drone and autonomous vehicle delivery optimization
- Autonomous mobile robots in warehouses
- Physical internet and hyperconnected logistics
- Quantum and quantum inspired optimization

### Sustainable and Green Logistics Optimization

- Emissions accounting and carbon footprint models
- Pollution routing problem
- Carbon constrained and carbon tax network design
- Electric vehicle fleet planning
- Charging station location and scheduling
- Circular economy and closed loop supply chains
- Reverse logistics network optimization
- Green intermodal and modal shift
- Packaging optimization and waste reduction

### Humanitarian Logistics and Supply Chain Resilience

- Disaster relief network design
- Prepositioning of relief inventory
- Last mile relief distribution
- Evacuation planning and flows over time
- Medical supply and vaccine distribution
- Cold chain and perishable goods logistics
- Resilient network design and redundancy
- Supplier diversification and risk pooling
- Stress testing supply chains

### Case Studies and Capstone Projects

- Distribution network redesign for a retailer
- Production and distribution planning for a manufacturer
- Last mile routing for a parcel carrier
- Warehouse location and capacity expansion
- Fleet sizing and mix for a regional carrier
- Container terminal operations planning
- Rail freight blocking and service design
- Airline schedule and crew planning
- Humanitarian relief distribution plan
- Spare parts network optimization
- Presenting results and recommendations to executives
- End to end capstone optimization project

### Mastery Path and Professional Practice

- Reading and critiquing operations research literature
- Reproducing published algorithms and results
- Experimental methodology and benchmarking
- Writing technical reports and papers
- Open source contribution and community engagement
- Optimization competitions and challenge problems
- Ethics and responsible use of optimization
- Building a portfolio of models and projects
