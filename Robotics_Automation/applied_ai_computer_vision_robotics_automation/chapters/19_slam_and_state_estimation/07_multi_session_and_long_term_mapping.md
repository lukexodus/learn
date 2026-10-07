## Multi Session and Long Term Mapping


### Overview

Multi-session mapping combines data collected across separate, temporally disjoint robot deployments (different days, power cycles, or robots) into a unified, consistent map, rather than treating each session as an isolated SLAM run. Long-term mapping extends this to address the reality that environments change over time — furniture moves, seasons alter outdoor appearance, construction reshapes structure — requiring the map itself to be maintained, updated, and selectively forgotten rather than treated as a static ground truth. Both build directly on graph based SLAM and pose graph optimization and loop closure detection and map management, extended across the additional temporal dimension of repeated visits.

### Multi-Session Mapping Architecture

#### Session-to-Session Registration (Map Merging)

Each session independently builds its own local pose graph/map (using standard single-session SLAM). Merging requires finding the relative transform between sessions' coordinate frames, typically via **inter-session loop closure**: place recognition run against the union of previous sessions' keyframe/descriptor databases, followed by the same geometric verification pipeline (RANSAC/ICP) used for intra-session loop closure.

**Key distinction from intra-session loop closure**: the appearance/viewpoint gap between sessions is typically larger (different lighting, time of day, minor scene changes, potentially different sensor trajectories through the space), making place recognition harder and increasing reliance on descriptors robust to such variation (e.g., learned embeddings trained across varied conditions, rather than purely geometric descriptors assuming a largely static scene).

**Graph structure after merging**: once one or more inter-session constraints are found, the sessions' individual pose graphs are merged into a single graph (or a factor graph with a global reference frame), and a joint optimization is run — conceptually identical to intra-session loop closure but now correcting the relative alignment of entire session trajectories rather than just a local loop.

#### Anchor Nodes and Reference Frames

Multi-session systems typically designate a reference session or fixed anchor frame (e.g., the first session, or a surveyed/GPS-referenced frame) against which subsequent sessions are registered, ensuring a consistent global coordinate system across all merged data rather than an arbitrary session-dependent frame.

### Long-Term Map Maintenance

#### The Static-World Assumption Problem

Classical SLAM (single-session or naively merged multi-session) assumes a static environment. Over long deployments this assumption breaks down: static landmarks used for localization may disappear (furniture moved) or new persistent structure may appear, and prior map data with stale relevance can actively harm subsequent localization if trusted uncritically (matching against features/geometry that no longer exist).

#### Map Summarization and Lifelong Learning Approaches

- **Experience-based / multi-map approaches**: rather than maintaining a single evolving map, the system retains multiple "experiences" (map snapshots reflecting different environmental states — e.g., different seasons, different furniture arrangements) and selects/switches between them based on which best matches current sensor observations, rather than forcing all observations into a single static representation.
- **Persistence/survivability filtering**: map elements (landmarks, submap segments) are tracked for how consistently they are re-observed over multiple visits; elements with declining or absent re-observation over time are downweighted or pruned, keeping the map representative of the current environment state rather than an ever-growing superset of all historical observations.
- **Map versioning**: retaining timestamped or session-tagged map segments allows the system to reason about which parts of the map are current versus stale, and to roll back or compare against earlier states if needed for diagnostics.

#### Change Detection

Explicit change detection compares current sensor observations against the existing map to identify regions that have changed (new obstacles, removed structure), which can trigger targeted map updates in the affected region rather than requiring a full remap — commonly implemented via geometric discrepancy analysis (comparing current point-cloud/occupancy data against the stored map at matching poses) or, increasingly, learned semantic change-detection models. [Inference — learned approaches' relative advantage depends on the availability of representative training data for the deployment environment]

### Computational and Storage Scaling

Multi-session/long-term systems accumulate substantially more data than single-session SLAM, requiring explicit strategies:

- **Database-backed descriptor storage**: place-recognition databases (BoW vocabularies, learned embedding indices) must scale to potentially millions of keyframes across many sessions, typically requiring approximate nearest-neighbor search structures (e.g., inverted indices, hierarchical navigable small-world graphs) rather than brute-force comparison.
- **Hierarchical map representations**: two-level (or multi-level) map structures — e.g., a coarse topological graph of places/regions with detailed metric submaps attached to each node — allow efficient retrieval and updating of only the relevant local region rather than operating over the entire accumulated map for every query.
- **Selective retention**: not all sessions or all keyframes within a session need be retained indefinitely; redundant or superseded data (e.g., an old session fully subsumed by a newer, more complete mapping of the same area) can be pruned according to policy, analogous to keyframe culling within a single session but applied at the session/map-segment level.

### Comparative Table

| Aspect | Single-Session SLAM | Multi-Session Mapping | Long-Term Maintenance |
| --- | --- | --- | --- |
| World assumption | Static during one run | Static per session, aligned across sessions | Explicitly non-static, evolving |
| Loop closure scope | Within-session revisits | Cross-session place recognition | Cross-session + change-aware matching |
| Reference frame | Session-local | Merged/global via anchor session | Persistent global frame, versioned content |
| Map growth handling | Keyframe culling, submapping | + session merging/pruning | + persistence filtering, experience selection |
| Primary failure mode | Intra-session drift/false loop closure | Cross-session misalignment, larger appearance gap | Stale map elements causing bad localization |

### Illustration: Multi-Session Mapping and Merging Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box { fill: #f0eefb; stroke: #553c9a; stroke-width: 2; }
.boxg { fill: #eef7ee; stroke: #276749; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #553c9a; stroke-width: 2; marker-end: url(#ah8); fill: none; }
\</style\>
<text x="220" y="20" class="title">Multi-Session Mapping Architecture (svg_diagram)</text>
<rect x="20" y="50" width="150" height="50" class="box" />
<text x="30" y="80" class="txt">Session 1 Pose Graph</text>
<rect x="20" y="120" width="150" height="50" class="box" />
<text x="30" y="150" class="txt">Session 2 Pose Graph</text>
<rect x="20" y="190" width="150" height="50" class="box" />
<text x="30" y="220" class="txt">Session N Pose Graph</text>
<rect x="260" y="120" width="200" height="50" class="box" />
<text x="270" y="150" class="txt">Cross-Session Place</text>
<text x="270" y="163" class="txt" font-size="10">Recognition + Verification</text>
<rect x="550" y="120" width="180" height="50" class="boxg" />
<text x="560" y="150" class="txt">Merged Global Graph</text>
<rect x="550" y="200" width="180" height="50" class="boxg" />
<text x="560" y="225" class="txt">Persistence Filtering /</text>
<text x="560" y="240" class="txt">Change Detection</text>
<path d="M170 75 L260 135" class="arrow" />
<path d="M170 145 H260" class="arrow" />
<path d="M170 215 L260 155" class="arrow" />
<path d="M460 145 H550" class="arrow" />
<path d="M640 170 V200" class="arrow" />
</svg>

### Mermaid Diagram: Multi-Session and Long-Term Mapping Flow

```mermaid
flowchart TD
    A[New mapping session begins] --> B[Run standard single-session SLAM]
    B --> C[Query cross-session place-recognition database]
    C --> D{Match found against prior sessions?}
    D -->|No| E[Add session as new independent map region]
    D -->|Yes| F[Geometric verification - RANSAC/ICP]
    F -->|Verified| G[Add inter-session constraint, merge into global graph]
    F -->|Rejected| E
    G --> H[Joint optimization across merged sessions]
    H --> I[Update persistence/survivability scores for map elements]
    I --> J{Elements with declining re-observation?}
    J -->|Yes| K[Downweight or prune stale elements]
    J -->|No| L[Retain in active map]
    K --> M[Updated long-term map ready for next session]
    L --> M
```

### Practical Example: Multi-Session Merge with a Changed Environment

**Scenario**: A warehouse robot maps the facility on Monday (session 1). On Friday (session 2), it deploys again, but several shelving units have been rearranged in one section.

1. **Independent session 2 SLAM**: the robot runs standard SLAM for session 2, building its own local pose graph and map.
2. **Cross-session retrieval**: as the robot moves through areas overlapping session 1's coverage, place-recognition queries against the session-1 keyframe database return candidate matches for unchanged areas (most of the warehouse) but low-confidence or no matches in the rearranged section.
3. **Verification and merging**: verified matches in unchanged areas become inter-session constraints, allowing session 2 to be registered into session 1's global reference frame via joint pose-graph optimization.
4. **Change detection in the rearranged section**: geometric comparison between session 2's new observations and session 1's stored map in that region reveals significant discrepancy (previously mapped shelf locations now show free space, new shelf positions show unexpected occupied space).
5. **Map update**: the persistence-filtering mechanism downweights or removes the outdated session-1 landmarks/geometry in the rearranged section while incorporating session 2's new observations, producing an updated map that reflects the current shelving layout — without requiring a full remap of the unaffected majority of the warehouse.

### Common Pitfalls

- **Appearance-gap failure in cross-session retrieval**: significant lighting, seasonal, or viewpoint differences between sessions can cause legitimate revisits to be missed by place recognition tuned primarily for intra-session conditions; descriptors specifically validated for cross-session robustness (or learned across varied conditions) are needed. [Inference — failure rate is highly dependent on the specific appearance variation encountered]
- **Uncritical map trust causing localization failure**: if stale map elements from an earlier session are not identified and downweighted, a robot attempting to localize against them in a changed area can produce systematically wrong pose estimates rather than simply failing to localize.
- **Anchor/reference-frame drift**: if the designated anchor session itself contains uncorrected drift, all subsequently merged sessions inherit and compound that error into the shared global frame — underscoring the importance of a well-corrected (e.g., loop-closed, possibly externally referenced) anchor session.
- **Unbounded database growth**: without selective retention or hierarchical indexing, the place-recognition database and stored map data can grow without bound across many sessions, degrading retrieval speed and storage feasibility over long operational lifetimes.

### Related Topics

- Graph based SLAM and pose graph optimization (the joint optimization framework extended across sessions)
- Loop closure detection and map management (intra-session mechanisms this topic extends)
- Visual SLAM and visual inertial odometry, LiDAR based SLAM (front-ends generating per-session data)
- Semantic mapping and scene understanding for change-aware map representations
- Localization in prior maps (map-based relocalization as a related but distinct problem from full SLAM)
- Distributed and multi-robot SLAM, which shares map-merging challenges across concurrent rather than sequential sessions