## Topological Mapping

### Overview

Topological mapping represents an environment as a graph of discrete places (nodes) connected by traversable relationships (edges), emphasizing *connectivity* between locations rather than their precise geometric layout. This stands in contrast to occupancy grid mapping and feature-based mapping, both of which preserve detailed metric (geometric) information about the environment. For Autonomous Mobile Robots (AMRs), topological maps offer a compact, human-intuitive, and highly scalable representation particularly suited to large-scale navigation, high-level mission planning, and environments where exact metric precision is less critical than understanding how distinct areas connect to one another.

### Core Representation: Places and Connections

A topological map is fundamentally a graph structure $G = (V, E)$, where:

- **Nodes ($V$)** represent distinct places or locations — a room, an intersection, a hallway segment, a doorway, or any other meaningfully distinct area.
- **Edges ($E$)** represent traversable connections between places, often annotated with additional information such as approximate distance, estimated travel time, directionality, or the specific action/path required to move between the connected nodes.

```mermaid
flowchart LR
    A["Node: Loading Dock"] ---|"Edge: 15m corridor"| B["Node: Main Hallway<br/>Junction"]
    B ---|"Edge: 8m corridor"| C["Node: Warehouse<br/>Bay A"]
    B ---|"Edge: 12m corridor"| D["Node: Warehouse<br/>Bay B"]
    D ---|"Edge: 5m doorway"| E["Node: Office Area"]
    C ---|"Edge: 20m corridor"| E
```

**Key Points**

- Unlike a metric map, a topological map does not necessarily encode the precise geometric shape of the space between two connected nodes — only that a traversable connection exists, along with whatever summary information (distance, direction) is attached to that edge.
- This graph-based structure directly mirrors how humans often reason about navigation at a high level (e.g., "go from the loading dock, through the main hallway, to warehouse bay A"), rather than in terms of exact coordinates.
- The granularity of nodes is a design choice: coarse topological maps might represent entire rooms as single nodes, while finer-grained maps might place nodes at each significant decision point (intersections, doorways) within a larger space.

### Topological vs. Metric Mapping

| Property | Topological Mapping | Metric Mapping (Occupancy Grid / Feature-Based) |
| --- | --- | --- |
| Spatial precision | Coarse — captures connectivity, not exact geometry | Fine — captures precise positions and shapes |
| Memory scaling | Scales with number of distinct places, largely independent of physical area | Scales with physical area (grid) or feature count |
| Scalability to large environments | Excellent — naturally compact for large-scale environments | Can become memory- or compute-intensive at very large scale without hierarchical or sparse techniques |
| Path planning granularity | High-level route planning (which places to pass through) | Fine-grained, precise trajectory planning |
| Localization requirements | Coarser localization (which node/place am I at) generally sufficient | Precise metric localization (x, y, theta) typically required |
| Robustness to metric drift | High — unaffected by small-scale positional drift between places | Directly degraded by accumulated dead-reckoning or SLAM drift |
| Suitability for low-level obstacle avoidance | Poor — provides no fine-grained obstacle information | Well suited, particularly occupancy grids |

### Hybrid (Topological-Metric) Mapping

**Key Points**

- Because pure topological maps lack the fine-grained spatial detail needed for precise local navigation and obstacle avoidance, many practical AMR systems combine both representations in a hybrid architecture: a topological layer for high-level route planning and mission-level reasoning, paired with local metric maps (occupancy grids) associated with each topological node or region for precise local navigation within that area.
- This hybrid approach captures the scalability and human-intuitive structure of topological maps for large-scale, multi-area environments, while retaining the precision needed for safe local obstacle avoidance and fine motion planning within any given local area.
- A common pattern: the robot uses the topological graph to plan a high-level sequence of places to traverse (e.g., "warehouse bay A → main hallway → loading dock"), then uses local metric planning (e.g., costmap-based path planning) to navigate the fine-grained details of moving through each individual segment.

```mermaid
flowchart TD
    A["Mission Goal:<br/>Navigate to Loading Dock"] --> B["Topological Planner:<br/>Find sequence of nodes"]
    B --> C["High-Level Route:<br/>Bay A -> Hallway -> Loading Dock"]
    C --> D["For each topological edge:<br/>Local Metric Navigation"]
    D --> E["Local Occupancy Grid<br/>+ Path Planner<br/>(fine-grained obstacle avoidance)"]
    E --> F["Motor Commands"]
```

### Building a Topological Map

#### Manual / A Priori Definition

For structured, well-understood environments (e.g., a known warehouse or facility layout), a topological map can be manually authored by defining nodes at meaningful locations and edges representing known traversable connections, often informed by an existing floor plan or facility layout document.

#### Automatic Extraction from Metric Maps

Alternatively, a topological map can be automatically derived from an existing dense metric map (such as a completed occupancy grid), commonly via techniques that identify meaningful topological nodes at:

- **Junctions and decision points**: locations in the occupancy grid where the free-space region branches into multiple distinct directions (e.g., corridor intersections).
- **Generalized Voronoi diagrams**: computing the Voronoi diagram of the free space (equidistant from the nearest obstacles) and treating significant branch points in this diagram as topological nodes, since such points naturally correspond to meaningful navigational decision points.
- **Segmentation-based approaches**: dividing the free space into distinct regions (e.g., rooms, separated by narrow doorway-like passages) and treating each region as a node, with edges representing the connecting passages.

#### Direct Construction During Exploration

Some systems build the topological graph incrementally and directly during robot exploration, adding a new node whenever the robot detects it has reached a sufficiently novel or distinct place (e.g., based on a place-recognition/appearance-matching technique), and adding an edge whenever the robot successfully traverses between two recognized places.

### Localization Within a Topological Map

Topological localization involves determining which node (or which edge, if between nodes) the robot currently occupies, rather than computing a precise metric $(x, y, \theta)$ position. This is commonly accomplished via:

- **Place recognition**: matching current sensor observations (visual appearance, LiDAR scan characteristics) against stored representations of each known node, using similarity/matching techniques conceptually related to those used for loop closure detection in feature-based SLAM.
- **Topological particle filters**: representing localization uncertainty as a probability distribution over discrete graph nodes (rather than a continuous metric distribution), updated as the robot moves and makes new observations — conceptually similar to Monte Carlo Localization, but operating over a discrete graph state space rather than a continuous metric pose space.

### Path Planning on Topological Graphs

Because a topological map is fundamentally a graph structure, standard graph search algorithms apply directly:

- **Dijkstra's algorithm** or **A***: find the lowest-cost sequence of nodes/edges connecting a start node to a goal node, using edge weights representing distance, estimated travel time, or other cost metrics.
- **Hierarchical planning**: in a hybrid topological-metric system, the topological graph search determines the high-level sequence of areas to traverse, while local metric planning fills in the fine-grained path within each segment — this hierarchical decomposition significantly reduces the computational cost of planning across very large environments compared to running a single, fully metric planner across the entire space at once.

### Applications and Use Cases

**Key Points**

- **Large-scale, multi-building or multi-floor facilities**: where a single, unified dense metric map across the entire facility would be impractically large, a topological structure (potentially with a separate local metric map per floor or building section) scales far more gracefully.
- **Human-robot interaction and mission specification**: topological representations align naturally with how humans specify high-level goals ("go to the loading dock," "patrol warehouse bay A"), making them a natural interface layer for mission-level task specification even when the underlying navigation ultimately relies on metric planning.
- **Multi-robot coordination**: a shared topological map provides a compact, common reference structure for coordinating multiple robots' high-level routes (e.g., avoiding congestion at a shared corridor node) without requiring every robot to share a fully consistent, precise metric map.
- **Fleet management in warehouse/logistics AMR deployments**: topological representations of a facility's aisle and junction structure are commonly used for fleet-level traffic management and high-level task allocation, layered on top of per-zone metric navigation for individual robot control.

### Limitations

- **Insufficient precision for direct obstacle avoidance**: a purely topological representation provides no fine-grained spatial detail, making it unsuitable on its own for close-range collision avoidance — a limitation directly motivating the common hybrid topological-metric architecture.
- **Node/edge granularity design tradeoffs**: overly coarse topological granularity may fail to capture navigationally important distinctions within a large node's region, while overly fine granularity begins to approach the complexity (and loses the scalability advantage) of a full metric representation.
- **Place recognition ambiguity**: similar to perceptual aliasing challenges in feature-based mapping, visually or geometrically similar but distinct places can be confused during topological place recognition, potentially causing incorrect localization onto the wrong graph node.
- **Dependency on consistent graph construction**: whether manually authored or automatically extracted, an inaccurate or incomplete topological graph (missing edges, incorrectly merged/split nodes) directly degrades the quality of all downstream high-level planning and reasoning built on top of it.
- [Inference] The appropriate balance between topological and metric representation detail for a given deployment generally depends on the specific facility scale, structure, and required navigation precision, and is typically determined through system-level design choices rather than a single universal guideline.

### Common Failure Modes

- **Missing or incorrect edges**: a topological graph that omits an actually-traversable connection (or incorrectly includes a non-traversable one, e.g., due to a since-closed doorway) leads to failed or suboptimal high-level route planning.
- **Place recognition failure or confusion**: the robot incorrectly believes it is at the wrong topological node due to visual or geometric similarity between distinct places, leading to navigation errors at the high-level planning layer.
- **Over-reliance on topological structure alone for fine navigation**: attempting to use a purely topological map without a complementary local metric layer for actual obstacle avoidance and precise motion, resulting in collisions or navigation failures within any topological edge/segment.
- **Graph staleness**: an environment change (a blocked corridor, a rearranged room) that is not reflected in an update to the topological graph causes the planner to continue proposing routes through connections that are no longer actually valid.

**Related Topics**

- Occupancy grid mapping
- Feature-based mapping and loop closure / place recognition
- Hierarchical path planning
- Monte Carlo Localization and particle filter methods
- Multi-robot fleet coordination
- Generalized Voronoi diagrams for topological graph extraction