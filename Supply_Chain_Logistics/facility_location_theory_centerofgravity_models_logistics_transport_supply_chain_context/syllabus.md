## Table of Contents: Facility Location Theory & Center-of-Gravity Models (Logistics, Transport, Supply Chain Context)

### Foundations of Facility Location in Logistics and Supply Chains

- Scope and Purpose of Facility Location Theory
- Facility Location within Supply Chain Network Design
- Strategic Versus Tactical Versus Operational Location Decisions
- Taxonomy of Logistics Facilities
- Objectives of Location Decisions
- Cost Drivers of Network Design
- Service Level and Lead Time Considerations
- Taxonomy of Location Problems
- Planar Versus Network Versus Discrete Location Spaces
- Minisum Versus Minimax Versus Covering Objectives
- Single-Facility Versus Multi-Facility Problems
- Static Versus Dynamic Versus Stochastic Problems
- Desirable Versus Undesirable Facilities
- Historical Development of Location Science
- Standard Notation and Terminology
- Location Decision Process Overview

### Mathematical and Computational Prerequisites

- Coordinate Geometry and Vector Algebra
- Weighted Averages and Centroids
- Calculus of Several Variables and Gradients
- Convex Sets and Convex Functions
- Norms and Metric Spaces
- Linear Programming and Duality Essentials
- Integer and Mixed-Integer Programming Essentials
- Graph Theory and Shortest Paths
- Probability and Expectation for Spatial Demand
- Computational Complexity and NP-Hardness
- Algorithm Analysis and Big-O Notation
- Numerical Optimization Basics
- Spreadsheet and Scripting Foundations

### Classical Location Theory and Spatial Economics

- Von Thunen Land Use Theory
- Bid-Rent Theory and Land Rent Gradients
- Launhardt and Weber Least-Cost Industrial Location
- Locational Triangle and Material Index
- Weight-Losing Versus Weight-Gaining Production
- Isotims and Isodapanes
- Critical Isodapane and Labor Cost Orientation
- Agglomeration and Deglomeration Forces
- Hoover Transfer Cost Theory
- Palander Market Area Competition
- Losch Profit-Maximizing Spatial Equilibrium
- Central Place Theory
- Hotelling Linear City Model
- Principle of Minimum Differentiation
- Maximum Differentiation Under Quadratic Transport Costs
- Spatial Pricing Policies (FOB Uniform Delivered and Basing Point)
- Transport Rate Tapering and Terminal Costs
- Industrial Clusters and Competitive Advantage
- New Economic Geography and Core-Periphery Models
- Limitations of Classical Theories in Modern Logistics

### Distance Measures and Transport Cost Functions

- Euclidean Distance
- Squared Euclidean Distance
- Rectilinear (Manhattan) Distance
- Chebyshev Distance
- Minkowski Distance and Lp Norms
- Block Norms and Polyhedral Gauges
- Great-Circle Distance and the Haversine Formula
- Geodesic Distance on the Ellipsoid (Vincenty and Karney)
- Map Projections and Coordinate Reference Systems
- Road Network Distance and Shortest Paths
- Circuity Factor and Detour Index
- Travel Time Versus Distance Metrics
- Distance Matrices at Scale
- Routing Engines for Distance and Time Matrices
- Distance with Barriers and Forbidden Regions
- Distance Decay Functions
- Linear Versus Concave Versus Convex Transport Cost Functions
- Step Cost and Zone-Based Rate Functions
- Ton-Kilometer and Cost-per-Mile Models
- Full Truckload Versus Less-Than-Truckload Cost Structures
- Modal Cost Structures Across Road Rail Sea and Air
- Effect of Metric Choice on Optimal Locations

### Qualitative and Multi-Criteria Site Selection

- Location Factor Identification and Classification
- Tangible Versus Intangible Factors
- Factor Rating and Weighted Scoring Models
- Brown-Gibson Composite Model
- Checklist and Screening Methods
- Analytic Hierarchy Process (AHP)
- Analytic Network Process (ANP)
- TOPSIS
- ELECTRE and PROMETHEE Outranking Methods
- Data Envelopment Analysis for Site Efficiency
- Fuzzy Multi-Criteria Decision Making
- Delphi and Expert Elicitation
- Weight Elicitation and Rank Reversal
- Macro-Level Versus Micro-Level Site Selection
- Long-List to Short-List Screening Funnel

### Classical Operations Management Location Techniques

- Break-Even and Cost-Volume Location Analysis
- Total Cost Comparison of Candidate Sites
- Load-Distance Method
- Grid Method and Median Method
- Transportation Method for Plant and Warehouse Selection
- Transportation Simplex and Stepping-Stone Methods
- Transshipment Model
- Assignment Problem for Site Allocation
- Minimum-Cost Network Flow Models
- Center-of-Gravity Versus Load-Distance Versus Median Methods
- Hybrid Quantitative and Qualitative Workflows
- Textbook Problem Archetypes and Solution Patterns

### Center-of-Gravity Method Fundamentals

- Purpose and Position of the Method in Location Analysis
- Physical Analogy to Center of Mass
- Assumptions and Applicability Conditions
- Planar Coordinate Grid Setup
- Weighted Centroid Formula
- Choice of Weights (Volume Frequency Demand)
- Rate-Adjusted Weights (Volume Multiplied by Transport Rate)
- Inbound Versus Outbound Flow Weighting
- Step-by-Step Calculation Procedure
- Worked Example with Plants and Markets
- Worked Example with Customer Zones
- Mapping the Centroid to Feasible Candidate Sites
- Interpreting Results and Sanity Checks
- Squared-Distance Minimization Property
- Why the Centroid Does Not Minimize Total Distance
- Centroid as Starting Point for Iterative Algorithms
- Limitations of the Basic Method

### Geographic and Network Adaptations of Center-of-Gravity

- Error from Treating Latitude and Longitude as Planar Coordinates
- Projection-Based Centroid Computation
- Spherical Center-of-Gravity via Cartesian Conversion
- Great-Circle Weighted Mean Position
- Antimeridian and Polar Edge Cases
- Network-Constrained Center-of-Gravity
- Snapping Centroids to Road Network Nodes
- Time-Weighted and Cost-Weighted Centroids
- Isochrone-Based Centroid Adjustment
- Total Cost Surface Mapping Around the Centroid
- Land Cost and Zoning Overlays on the Centroid Region
- Barrier-Aware Adjustment for Rivers Mountains and Water Crossings
- Multi-Island and Archipelago Centroid Challenges

### Multi-Facility and Constrained Center-of-Gravity Extensions

- Multi-Echelon Center-of-Gravity from Plants to Distribution Centers to Customers
- Clustering Demand Before Centroid Calculation
- Iterative Centroid Allocation (Cooper-Style Refinement)
- Capacity-Constrained Centroid Allocation
- Balanced Clustering with Centroid Targets
- Integration of Existing Facilities
- Incorporating Fixed Costs
- Incorporating Service Level Constraints
- Hierarchical Centroid Decomposition for National Networks
- Selecting the Number of Centers via Cost Curves
- Centroid-Based Territory Assignment
- Cross-Dock and Transshipment Point Centroid Placement

### Center-of-Gravity Sensitivity Uncertainty and Validation

- Sensitivity to Weights and Coordinates
- Demand Drift and Dynamic Center-of-Gravity
- Flat Cost Surface Near the Optimum
- Cost Penalty of the Centroid Versus the Weber Optimum
- Bounds on Centroid Suboptimality
- Outlier Influence and Trimmed Centroids
- Robust and Median-Based Alternatives
- Bootstrap and Monte Carlo Confidence Regions
- Scenario-Weighted Centroids
- Backtesting Centroid Decisions on Historical Data
- Comparison with Load-Distance Rankings
- Visual Communication of Centroid Results to Stakeholders
- Common Errors in Centroid Studies

### Spatial Centrography and Descriptive Spatial Statistics

- Mean Center
- Weighted Mean Center
- Median Center
- Center of Minimum Distance
- Central Feature
- Standard Distance
- Standard Deviational Ellipse
- Population Centroid Concept
- Temporal Movement of Spatial Centers
- Nearest Neighbor Analysis
- Kernel Density Estimation of Demand
- Spatial Autocorrelation and Moran's I
- Hot Spot Analysis (Getis-Ord)
- Dispersion and Concentration Measures for Demand

### Weber Problem and Single-Facility Minisum Models

- Weber Problem Formulation
- Geometric Median and Spatial Median
- Fermat-Torricelli Problem for Three Points
- Steiner Point and Torricelli Construction
- Varignon Frame Mechanical Analog
- Convexity and Uniqueness of the Solution
- Optimality Conditions and Subgradients
- Majority Theorem
- Weiszfeld Algorithm
- Convergence Properties of Weiszfeld
- Singularity Handling (Kuhn and Vardi-Zhang Modifications)
- Accelerated and Newton-Type Methods
- Second-Order Cone Programming Formulation
- Rectilinear Weber Problem and Weighted Median
- Separability of Rectilinear Minisum
- Squared Euclidean Weber and Closed-Form Solution
- Lp-Norm Weber Problem
- Weber Problem on the Sphere
- Weber Problem with Forbidden Regions and Barriers
- Weber Problem with Attraction and Repulsion
- Weber Problem with Fixed Charges and Concave Costs
- Inverse Weber Problem
- Probabilistic and Robust Weber Problem

### Single-Facility Minimax Equity and Cent-Dian Models

- Minimax (One-Center) Problem
- Smallest Enclosing Circle
- Elzinga-Hearn Algorithm
- Welzl Randomized Algorithm
- Megiddo Linear-Time Algorithm
- Weighted Minimax Problem
- Rectilinear Minimax Problem
- Minimax with Constraints and Forbidden Regions
- Lexicographic Minimax
- Cent-Dian Models
- Ordered Median Problem
- Equity Measures for Single-Facility Siting
- Minimax Versus Minisum Trade-Offs
- Solution Sensitivity to Peripheral Demand Points

### Multi-Facility Continuous Location and Location-Allocation

- Multi-Source Weber Problem
- Location-Allocation Concept
- Cooper's Alternating Location-Allocation Heuristic
- Nonconvexity and Local Optima
- Multi-Start Strategies
- Squared Euclidean Multi-Facility Problem
- Rectilinear Multi-Facility Problem
- Facility-to-Facility Interaction Models
- Capacitated Multi-Source Weber Problem
- Continuous p-Median and Relation to k-Means
- Metaheuristics for the Multi-Source Weber Problem
- Exact Methods (Branch-and-Bound Column Generation Big Square Small Square)
- Multi-Facility Minimax Problem
- Existing-Plus-New Facility Location
- Choosing the Number of Facilities
- Discretization of Planar Problems onto Candidate Grids

### Clustering Voronoi Diagrams and Computational Geometry

- Voronoi Diagrams
- Delaunay Triangulation
- Fortune's Sweep-Line Algorithm
- Weighted and Power Voronoi Diagrams
- Network Voronoi Diagrams
- Convex Hull Algorithms
- Spatial Indexing with k-d Trees and R-Trees
- Nearest Neighbor Search
- k-Means Clustering
- Lloyd's Algorithm and Centroidal Voronoi Tessellations
- k-Medoids PAM and CLARA
- Capacitated and Balanced Clustering
- Hierarchical Agglomerative Clustering of Demand
- Density-Based Clustering with DBSCAN
- Gaussian Mixture Models for Demand
- Clustering Quality Metrics (Silhouette Elbow Gap Statistic)
- Geohash and Hexagonal Spatial Grids

### Network Location Theory

- Graph Representations of Transportation Networks
- Vertex Versus Absolute Solutions
- Hakimi Median Theorem
- Hakimi Center Theorem
- Finite Dominating Sets
- Median Problems on Trees (Goldman Algorithm)
- Center Problems on Trees (Handler Algorithm)
- Location on Cycles and Cactus Networks
- Location on General Networks
- Median Path and Center Path Problems
- Corridor and Rapid Transit Alignment Location
- Obnoxious Facilities on Networks
- Network Location with Uncertain Edge Lengths
- Conditional Location Problems
- All-Pairs Shortest Path Preprocessing for Location

### Covering Location Models

- Covering Concepts and Coverage Standards
- Distance-Based and Time-Based Coverage Radii
- Location Set Covering Problem (LSCP)
- Maximal Covering Location Problem (MCLP)
- Reduction Rules for Covering Problems
- Coverage Versus Facility Count Trade-Off Curves
- Backup Coverage Problem (BACOP)
- Double Standard Model (DSM)
- Hierarchical Location Models
- Gradual Coverage and Decay Functions
- Cooperative Covering
- Capacitated Covering Models
- Probabilistic Covering (MEXCLP and MALP)
- Planar and Continuous Covering
- Lagrangian and Greedy Heuristics for Covering
- Covering Models for Same-Day and Next-Day Delivery Networks
- Covering Models in Emergency Services

### p-Median Models

- p-Median Problem Formulation
- Hakimi Node-Optimality Property
- Strong Versus Weak LP Relaxations
- Aggregated Versus Disaggregated Formulations
- Lagrangian Relaxation for p-Median
- Greedy Add and Greedy Drop Heuristics
- Teitz-Bart Vertex Substitution
- Whitaker Fast Interchange
- Heuristic Concentration
- Resende-Werneck Hybrid Heuristic
- Metaheuristics for p-Median
- Capacitated p-Median Problem
- Single-Source Assignment Constraints
- p-Median with Fixed Costs
- Large-Scale p-Median Solution Strategies
- Demand Aggregation Error in p-Median
- Benchmark Instances (OR-Library pmed)
- Complexity and Approximation Results for p-Median

### p-Center Models

- Vertex p-Center Problem
- Absolute p-Center on Networks
- Compact p-Center Formulations
- Covering-Based Binary Search for p-Center
- Hochbaum-Shmoys Approximation
- Weighted p-Center
- Capacitated p-Center
- p-Center with Equity Concerns
- p-Center Hardness and Inapproximability
- Heuristics for p-Center
- Conditional p-Center
- p-Centdian Models

### Fixed-Charge Facility Location

- Uncapacitated Facility Location Problem (UFLP)
- Simple Plant Location Problem
- Baumol-Wolfe Warehouse Location Model
- Weak Versus Strong Formulations
- Capacitated Facility Location Problem (CFLP)
- Single-Source Capacitated Location
- Kuehn-Hamburger Add and Drop Heuristics
- Efroymson-Ray Branch and Bound
- Dual Ascent (DUALOC)
- Lagrangian Relaxation for Capacitated Location
- Benders Decomposition for Facility Location
- Valid Inequalities and Cutting Planes
- Multi-Commodity Capacitated Facility Location
- Concave Costs and Economies of Scale
- Modular Capacity and Capacity Level Selection
- Piecewise Linear and Staircase Cost Structures
- Prize-Collecting and Outlier Variants

### Approximation Algorithms and Theoretical Guarantees

- Metric Facility Location Problem
- LP Rounding Algorithms (Shmoys-Tardos-Aardal)
- Primal-Dual Algorithm (Jain-Vazirani)
- Greedy Algorithms (Mettu-Plaxton and Jain-Mahdian-Saberi)
- Local Search Approximation for k-Median
- k-Median Approximation Algorithms
- k-Center Two-Approximation
- Hardness of Approximation Results
- Bicriteria Approximation
- Capacitated Facility Location Approximations
- Online Facility Location (Meyerson)
- Streaming and Distributed Facility Location
- Approximation with Outliers and Fairness Constraints

### Hub Location Problems

- Hub-and-Spoke Network Concept
- Economies of Scale and Discount Factors
- p-Hub Median Problem (O'Kelly)
- Single Allocation Versus Multiple Allocation
- Linearized Formulations for Hub Location
- Uncapacitated Hub Location Problem
- Capacitated Hub Location Problem
- Hub Covering Problem
- Hub Center Problem
- Hub Arc Location and Incomplete Hub Networks
- Hub Network Topologies (Star Ring Tree)
- Hub-and-Spoke Versus Point-to-Point Versus Hybrid Networks
- Hub Location with Congestion
- Hub Location with Time Bounds and Service Levels
- Hub Location Under Uncertainty
- Hub Heuristics and Metaheuristics
- Hub Benchmark Datasets (CAB AP TR USA)
- Air Express and Parcel Hub Design
- LTL Terminal Network Design
- Rail and Intermodal Hub Design
- Liner Shipping and Transshipment Port Design
- Postal Network Hub Design

### Intermodal Terminals Ports and Freight Nodes

- Seaport Location and Hinterland Access
- Port Choice and Hinterland Competition
- Dry Port and Inland Terminal Location
- Intermodal Rail-Road Terminal Location
- Freight Village and Logistics Park Siting
- Airport and Air Cargo Facility Location
- Truck Terminal and Depot Location
- Cross-Docking Terminal Location
- Transshipment Node Location in Multimodal Networks
- Modal Shift and Intermodal Competitiveness
- Corridor and Gateway Planning
- Border and Customs Facility Location

### Gravity and Spatial Interaction Models

- Newtonian Gravity Analogy in Spatial Analysis
- Disambiguating Center-of-Gravity from Gravity Models
- Reilly's Law of Retail Gravitation
- Breaking Point Formula
- Huff Probabilistic Model
- Multiplicative Competitive Interaction Model
- Multinomial Logit Choice Models
- Unconstrained Gravity Models
- Production-Constrained and Attraction-Constrained Models
- Doubly Constrained Gravity Models
- Entropy Maximization in Spatial Interaction
- Distance Decay Calibration
- Poisson Regression Calibration of Gravity Models
- Potential Models and Accessibility Indices
- Gravity Models of Freight Flows
- Trade Area Delineation (Thiessen Polygons and Drive-Time Catchments)
- Analog and Regression Site Models
- Gravity-Based Demand Allocation in Location Models

### Competitive Location

- Competitive Location on the Line Plane and Network
- Medianoid and Centroid Problems
- Leader-Follower (Stackelberg) Location Games
- Nash Equilibrium in Location Games
- Location-Price Equilibrium
- Maximum Capture Problem
- Captured Demand and Market Share Maximization
- Cannibalization and Market Overlap
- Attractiveness Functions and Facility Quality
- Entry and Exit in Competitive Location
- Franchise and Chain Network Expansion
- Competitive Location Under Uncertainty
- Competitive Hub Location
- Bilevel Formulations of Competitive Location

### Undesirable and Obnoxious Facility Location

- Obnoxious Facility Concepts
- Maximin and Maxisum Models
- p-Dispersion Models
- Largest Empty Circle Problem
- Semi-Obnoxious Facility Location
- Attraction-Repulsion Models
- Hazardous Materials Facility Siting
- Hazmat Routing and Location Integration
- Waste Facility Siting
- Risk and Exposure Measures
- Equity in Siting of Undesirable Facilities
- NIMBY and Community Acceptance
- Environmental Impact Considerations

### Flow-Capturing and Flow-Refueling Location Models

- Flow-Capturing Location Problem
- Path-Based Demand Interception
- Flow-Refueling Location Model
- Node-Based Versus Path-Based Formulations
- Electric Vehicle Charging Station Siting
- Hydrogen and Alternative Fuel Station Siting
- Deviation and Detour Models
- Capacitated Flow Interception
- Competitive Flow Capture
- Corridor Station Spacing
- Battery Swap Station Location
- Charging Depot Location for Electric Fleets
- Truck Stop and Rest Area Location
- Inspection and Weigh Station Location

### Supply Chain Network Design

- Supply Chain Network Design Overview
- Single-Echelon Versus Multi-Echelon Networks
- Two-Echelon Facility Location
- Geoffrion-Graves Distribution System Design Model
- Multi-Commodity and Multi-Product Network Design
- Production-Distribution Network Design
- Single Sourcing Versus Multiple Sourcing
- Inbound Outbound and Transshipment Flows
- Bill of Materials and Component Sourcing
- Fixed-Charge Network Flow Design
- Mode Selection in Network Design
- Make-or-Buy and Outsourcing Decisions
- Third-Party Logistics Network Use
- Greenfield Analysis
- Brownfield Network Optimization
- Facility Consolidation Closure and Relocation
- Reverse Logistics Network Design
- Closed-Loop Supply Chain Network Design
- Green Supply Chain Network Design
- Omnichannel Network Design
- Network Baseline Building and Calibration
- Scenario Analysis in Network Design

### Inventory-Location Integration

- Risk Pooling Effect
- Square Root Law for Inventory Consolidation
- Safety Stock and Network Structure
- Cycle Stock and Ordering Economies
- Economic Order Quantity in Location Models
- Joint Location-Inventory Models (Daskin Coullard Shen)
- Nonlinear Location-Inventory Formulations
- Lagrangian and Column Generation for Location-Inventory
- Multi-Echelon Inventory Placement
- Forward Stocking Locations for Spare Parts
- Lead Time Versus Inventory Trade-Off
- Service Level and Fill Rate Constraints
- Network Cost Trade-Off Curves
- Centralization Versus Decentralization Analysis

### Location-Routing and Continuous Approximation

- Location-Routing Problem Formulations
- Capacitated Location-Routing
- Two-Echelon Location-Routing
- Sequential Versus Integrated Location-Routing
- Cluster-First Route-Second Heuristics
- Metaheuristics for Location-Routing
- Exact Methods for Location-Routing
- Beardwood-Halton-Hammersley Theorem
- Tour Length Approximations and Square-Root Scaling Laws
- Continuous Approximation of Distribution Systems
- Demand Density Functions
- Optimal Number of Facilities by Continuous Approximation
- Optimal Service Region Shapes (Hexagons)
- Strip Strategy for Delivery Territories
- Transport Inventory and Facility Cost Scaling Laws
- Last-Mile Hub and Micro-Depot Location
- Parcel Locker and Pickup Point Location
- Drone Port and Vertiport Location

### Facility Count Size and Timing Decisions

- Optimal Number of Warehouses
- Network Cost Versus Facility Count Curves
- Capacity Sizing and Scale Economies
- Six-Tenths Rule for Capacity Cost
- Capacity Expansion Timing
- Multi-Period Facility Location
- Facility Relocation Models
- Phase-In and Phase-Out Planning
- Lease Versus Own Decisions
- Flexible and Modular Facility Design
- Network Expansion Under Demand Growth
- Shared and Multi-User Warehousing

### Demand Modeling Data Preparation and Aggregation

- Demand Data Sources and Collection
- Demand Point Representation
- Demand Aggregation Methods
- Aggregation Error Types (Hillsman-Rhoda)
- Modifiable Areal Unit Problem
- Customer Segmentation and ABC Analysis
- Order and Shipment Profiling
- Demand Forecasting for Network Design
- Growth Scenarios and Demand Shifts
- Population-Based Demand Proxies
- Freight Generation and Commodity Flow Data
- Geocoding and Address Standardization
- Data Cleaning and Master Data Validation
- Cost Data Collection and Rate Benchmarking
- Service Requirement Data (Lead Times and Time Windows)
- Synthetic Demand Generation for Testing

### Cost Modeling and Financial Evaluation

- Fixed Versus Variable Cost Structures
- Step Costs and Capacity Thresholds
- Land Construction and Fit-Out Costs
- Labor Cost and Productivity by Location
- Utility and Energy Costs
- Inventory Carrying Cost Components
- Transportation Cost Modeling Approaches
- Fuel Surcharges Tolls and Accessorial Charges
- Total Landed Cost
- Total Cost of Ownership for Sites
- Taxes Duties and Incentives
- Special Economic Zones and Free Trade Zones
- Net Present Value and Internal Rate of Return
- Discounted Cash Flow and Payback Analysis
- Capital Budgeting for Network Changes
- Real Options Valuation of Flexibility
- Monte Carlo Financial Risk Analysis
- Exchange Rate and Inflation Effects
- Transfer Pricing Considerations
- Carbon Pricing and Emission Cost Integration

### International and Global Location Decisions

- Country Selection Factors
- Offshoring Nearshoring and Reshoring
- Friend-Shoring and Geopolitical Considerations
- Trade Agreements and Rules of Origin
- Tariffs and Duty Drawback
- Bonded Warehouses and Free Zones
- Logistics Performance Index Assessment
- Infrastructure Quality Assessment
- Labor Market Assessment
- Political and Regulatory Risk
- Currency Risk and Hedging
- Cultural and Institutional Distance
- Global Production Networks
- Regional Distribution Center Strategy
- Gateway and Entry Port Strategy

### Uncertainty Stochastic and Robust Location

- Sources of Uncertainty in Location Decisions
- Scenario-Based Planning
- Two-Stage Stochastic Facility Location
- Multi-Stage Stochastic Location
- Sample Average Approximation
- Chance-Constrained Location Models
- Robust Optimization for Location
- Minimax Regret Facility Location
- Distributionally Robust Facility Location
- Stochastic p-Median and Stochastic Covering
- Fuzzy and Possibilistic Location Models
- Value of the Stochastic Solution
- Expected Value of Perfect Information
- Robustness Versus Optimality Trade-Offs
- Simulation-Optimization for Location

### Reliability Disruption and Interdiction

- Facility Disruption Risk
- Reliability Fixed-Charge Location Problem
- Reliability p-Median Models
- Backup Assignment and Fallback Levels
- Fortification Models
- r-Interdiction Median Problem
- Defender-Attacker-Defender Models
- Protection Planning
- Natural Hazard Exposure (Flood Typhoon Earthquake)
- Climate Risk and Adaptation in Siting
- Single Point of Failure Analysis
- Supply Chain Resilience Metrics
- Redundancy and Dual Sourcing Strategies
- Strategic Stockpile Location
- Business Continuity Facility Planning

### Congestion and Queueing in Service System Location

- Queueing Basics for Location Models
- Stochastic Queue Median
- Hypercube Queueing Model
- Congested Facility Location Models
- Busy Probability and Server Availability
- Queueing Maximal Availability Location Problem
- Ambulance Location and Redeployment
- Mobile Server and Dynamic Relocation
- Dock and Gate Congestion in Terminals

### Multi-Objective Equity and Sustainable Location

- Multi-Objective Formulation Concepts
- Pareto Optimality and Efficient Frontiers
- Weighted Sum and Epsilon-Constraint Methods
- Goal Programming for Location
- Lexicographic Optimization
- Evolutionary Multi-Objective Algorithms (NSGA-II)
- Cost-Service Trade-Offs
- Efficiency-Equity Trade-Offs
- Gini Coefficient and Lorenz Curve Measures
- Theil and Atkinson Indices
- Spatial Justice and Environmental Justice
- Carbon Footprint Modeling of Networks
- Emission Factors and Scope Categories
- Triple Bottom Line Network Design
- Noise and Air Quality Externalities

### Districting and Territory Design

- Districting Criteria (Contiguity Compactness Balance)
- Territory Design Formulations
- Sales and Service Territory Design
- Delivery Zone and Postal Zone Design
- Set Partitioning Approaches
- Location-Based Territory Design
- Capacitated Territory Design
- Compactness Measures
- Dynamic Territory Rebalancing
- Heuristics for Territory Design
- Vehicle Fleet Zoning

### Geospatial Analytics and GIS for Location

- GIS Fundamentals (Vector and Raster Data)
- Spatial Overlay and Buffer Analysis
- Spatial Joins and Aggregation
- Network Analysis Workflows (Service Areas and OD Matrices)
- Location-Allocation Tools in GIS
- Isochrone Generation
- Accessibility Measures and Floating Catchment Areas
- Site Suitability Analysis with Weighted Overlay
- Raster Cost Surface and Least-Cost Path Analysis
- Population and Demographic Grids
- Open Geospatial Data (OpenStreetMap Census Satellite)
- Remote Sensing for Site Assessment
- Spatial SQL with PostGIS
- Python Geospatial Stack (GeoPandas Shapely PyProj OSMnx)
- Interactive Mapping and Flow Map Visualization
- Cartographic Communication for Decision Makers
- Spatial Data Quality and Uncertainty

### Mathematical Programming and Exact Methods

- Mixed-Integer Programming Formulation Techniques
- Big-M and Indicator Constraints
- Linearization of Product Terms
- Strengthening Formulations and Valid Inequalities
- Branch-and-Bound
- Branch-and-Cut
- Branch-and-Price
- Lagrangian Relaxation and Subgradient Optimization
- Benders Decomposition and Pareto-Optimal Cuts
- Dantzig-Wolfe Decomposition and Column Generation
- Dual Ascent and Dual Adjustment
- Symmetry Breaking
- Preprocessing and Variable Fixing
- Second-Order Cone and Nonlinear Programming for Planar Location
- Global Optimization for Nonconvex Location Problems
- Constraint Programming for Location
- Solver Selection and Tuning

### Heuristics and Metaheuristics for Location

- Constructive Greedy Heuristics
- Local Search and Neighborhood Structures
- Interchange Heuristics
- Simulated Annealing
- Tabu Search
- Genetic and Memetic Algorithms
- GRASP
- Variable Neighborhood Search
- Iterated Local Search
- Ant Colony and Particle Swarm Optimization
- Matheuristics (Fix-and-Optimize and Local Branching)
- Lagrangian Heuristics
- Parameter Tuning and Algorithm Benchmarking
- Performance Metrics for Heuristic Evaluation
- Parallel and GPU-Accelerated Heuristics

### Software Tools and Implementation

- Excel Center-of-Gravity Template with SUMPRODUCT
- Excel Solver for Location Models
- NumPy Implementation of Weighted Centroids
- SciPy Optimization for Weber Problems
- PuLP and Pyomo for Facility Location
- Google OR-Tools for Location Models
- Gurobi CPLEX and HiGHS Workflows
- JuMP and Julia Modeling
- R Packages for Spatial Optimization
- Algebraic Modeling Languages (AMPL and GAMS)
- Commercial Network Design Platforms
- Data Pipelines and Reproducible Workflows
- Unit Testing and Verification of Location Code
- Benchmark Instance Libraries (OR-Library TSPLIB)
- Cloud Deployment of Location Models
- Building a Location Decision Support System

### Application Domains in Logistics and Transport

- Distribution Center Network Design
- Retail Store Network Planning
- E-Commerce Fulfillment Center Location
- Dark Store and Micro-Fulfillment Siting
- Ship-from-Store Network Design
- Cold Chain Facility Location
- Agri-Food Collection and Processing Hubs
- Biomass and Biofuel Facility Location
- Waste Transfer and Recycling Facility Location
- Healthcare Facility and Blood Bank Location
- Vaccine Distribution Network Design
- Humanitarian Relief Warehouse Pre-Positioning
- Disaster Shelter Location and Evacuation Planning
- Emergency Medical Service Station Location
- Fire and Police Station Location
- School and Public Service Siting
- Spare Parts Depot Location
- Bike Share and Micromobility Station Location
- Public Transit Stop and Station Location
- Island and Archipelago Logistics Network Design
- Urban Freight Consolidation Centers
- Logistics Sprawl and Urban Land Use Dynamics
- Rural Access and Last-Mile Planning

### Site Selection Process Due Diligence and Implementation

- Site Selection Project Lifecycle
- Requirements Definition and Site Specifications
- Land Availability and Zoning
- Permitting and Regulatory Compliance
- Environmental Impact Assessment
- Utilities and Infrastructure Access
- Transportation Accessibility Assessment
- Labor Availability and Wage Surveys
- Incentive Negotiation with Local Governments
- Real Estate Market Analysis
- Legal Title and Property Due Diligence
- Geotechnical and Flood Risk Studies
- Site Visits and Field Assessment
- Community and Stakeholder Engagement
- Implementation Planning and Ramp-Up
- Change Management in Network Transitions
- Post-Implementation Review and Benchmarking
- Public Sector Siting and Procurement Considerations

### Model Validation Sensitivity and Decision Governance

- Model Verification and Validation
- Baseline Replication and Back-Casting
- Sensitivity Analysis Techniques
- Scenario Design and Stress Testing
- Tornado Charts and Break-Even Thresholds
- Model Granularity and Simplification Trade-Offs
- Result Interpretation and Decision Communication
- Stakeholder Alignment and Executive Reporting
- Assumption Logging and Documentation
- Common Modeling Pitfalls and Failure Modes
- Ethics and Fairness in Location Decisions
- Governance of Recurring Network Reviews

### Advanced Topics and Research Frontiers

- Machine Learning for Location Problems
- Predict-Then-Optimize Pipelines
- Graph Neural Networks for Facility Location
- Reinforcement Learning for Dynamic Location
- Learning to Branch in Location MIPs
- Bilevel Optimization in Location
- Online and Dynamic Facility Location
- Fair and Privacy-Preserving Facility Location
- Digital Twins of Logistics Networks
- Simulation-Based Network Evaluation
- Autonomous Vehicles and Drones in Network Design
- Crowdsourced and Shared Logistics Networks
- Physical Internet and Open Logistics Networks
- Quantum and Annealing Approaches to Location
- Climate Transition and Network Redesign
- Real-Time Mobility Data for Demand Estimation
- Open Problems in Location Science

### Capstone Case Studies and Practice Projects

- Single Warehouse Siting with Center-of-Gravity
- Multi-Plant Distribution Network Redesign
- Regional Distribution Network with p-Median
- Emergency Coverage Planning with MCLP
- Hub Network Design for Express Freight
- Capacitated Facility Location with Fixed Costs
- City Logistics Micro-Hub Network
- Humanitarian Pre-Positioning Case
- Global Network Design Case
- Algorithm Benchmarking Project
- Center-of-Gravity Calculator Implementation
- End-to-End Location Analytics Pipeline
