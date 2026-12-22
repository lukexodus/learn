## Scenario Description Languages (OpenSCENARIO, Scenic)


A scenario description language (SDL) is a formal notation for specifying the dynamic situations an autonomous system is tested against: road or workspace layout, actors, their initial states, their behaviors, triggers, and the conditions under which a run ends. It replaces ad-hoc scripts with machine-readable, versionable, and shareable test definitions. This reference covers two widely used families: **ASAM OpenSCENARIO** (an XML format, plus a newer declarative DSL) and **Scenic** (a probabilistic programming language for scenes and behaviors). It also covers how SDLs fit into simulation and digital-twin pipelines.

### Core Concepts

- **Scene**: A static snapshot, meaning the positions, orientations, and properties of all objects at one instant.
- **Scenario**: A scene plus its temporal evolution. This covers actor behaviors, events, and interactions over time.
- **Operational Design Domain (ODD)**: The set of conditions (road types, weather, speeds, actors) in which the system is designed to operate. Scenarios are drawn from, or must cover, the ODD.
- **Functional scenario**: A natural-language or semantic description, for example "a slower vehicle cuts into the ego lane on a highway".
- **Logical scenario**: A functional scenario with parameters that have ranges or distributions, for example cut-in distance in $[10, 30]$ m.
- **Concrete scenario**: A logical scenario with every parameter fixed to a value, so it is deterministic and executable.
- **Parameter space**: The set of all value combinations of a logical scenario's parameters. A grid with $n_i$ values for parameter $i$ has $N = \prod_i n_i$ concrete scenarios.
- **Ego**: The system under test (vehicle, mobile robot, drone). Other actors are often called targets or NPCs (non-player characters).
- **Criticality**: How close a scenario brings the system to a hazardous outcome, measured by metrics such as time-to-collision.

(svg_diagram) Scenario abstraction levels:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 250" width="920" height="250" role="img" fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif" font-size="13">
<title>Scenario Abstraction Levels (svg_diagram)</title>
<text x="20" y="26" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Scenario Abstraction Levels (svg_diagram)</text>
<rect x="20" y="50" width="170" height="90" rx="4" />
<text x="50" y="78" fill="currentColor" stroke="none" font-weight="bold">Functional</text>
<text x="34" y="100" fill="currentColor" stroke="none" font-size="11">Natural language /</text>
<text x="34" y="116" fill="currentColor" stroke="none" font-size="11">semantic description</text>
<line x1="190" y1="95" x2="249" y2="95" marker-end="url(#arr3)" />
<rect x="250" y="50" width="170" height="90" rx="4" />
<text x="290" y="78" fill="currentColor" stroke="none" font-weight="bold">Logical</text>
<text x="264" y="100" fill="currentColor" stroke="none" font-size="11">Parameters with ranges</text>
<text x="264" y="116" fill="currentColor" stroke="none" font-size="11">or distributions</text>
<line x1="420" y1="95" x2="479" y2="95" marker-end="url(#arr3)" />
<rect x="480" y="50" width="170" height="90" rx="4" />
<text x="518" y="78" fill="currentColor" stroke="none" font-weight="bold">Concrete</text>
<text x="494" y="100" fill="currentColor" stroke="none" font-size="11">Fixed parameter values,</text>
<text x="494" y="116" fill="currentColor" stroke="none" font-size="11">deterministic file</text>
<line x1="650" y1="95" x2="709" y2="95" marker-end="url(#arr3)" />
<rect x="710" y="50" width="190" height="90" rx="4" />
<text x="742" y="78" fill="currentColor" stroke="none" font-weight="bold">Executed Test</text>
<text x="724" y="100" fill="currentColor" stroke="none" font-size="11">Simulation, HIL, or track run</text>
<text x="724" y="116" fill="currentColor" stroke="none" font-size="11">producing a trace + verdict</text>
<polyline points="805,140 805,205 105,205 105,141" marker-end="url(#arr3)" />
<text x="270" y="198" fill="currentColor" stroke="none" font-size="11">criticality + coverage feedback: refine ranges, add scenarios</text>
</svg>

### Why a Description Language

- **Reproducibility**: A scenario file plus a simulator version plus a seed reproduces a run.
- **Tool independence**: One description can drive several simulators, replay tools, and test benches (to the extent each tool supports the language).
- **Scale**: Scenario-based testing needs thousands to millions of variations, which requires parameterization and generation instead of hand-authored scripts.
- **Traceability**: Requirements, ODD tags, scenario files, results, and verdicts can be linked.
- **Coverage**: Explicit parameter spaces make it possible to measure how much of the ODD has been exercised.
- **Standards alignment**: Scenario-based safety evaluation practice (for example, the ISO 34500 series on scenario-based testing and ODD, and regulation-driven cut-in or lane-keeping tests) assumes a structured, machine-readable scenario representation.

### Language Landscape

| Language | Style | Abstraction | Randomness | Behavior Model | Typical Use |
| --- | --- | --- | --- | --- | --- |
| OpenSCENARIO XML (1.x) | Declarative XML, event/trigger storyboard | Concrete, with parameters and variation files for logical | Via parameter distribution files (version-dependent) | Triggered actions, controllers, trajectories | Interchange of concrete test cases between tools |
| OpenSCENARIO DSL (2.x) | Declarative, typed, Python-like syntax | Functional and logical | Built-in ranges, constraints, coverage | Composed scenarios and modifiers | Abstract scenario libraries, coverage-driven verification |
| Scenic | Probabilistic programming language (Python-compatible) | Logical (distributions) sampled to concrete | First-class distributions, hard and soft constraints | Imperative behaviors with interrupts, monitors, composition | Scenario generation, falsification, data generation |
| OpenDRIVE (companion) | XML road network | Static map | None | None | Road geometry referenced by scenarios |
| CommonRoad (alternative) | XML scenario and planning problem | Concrete | Limited | Recorded or simulated obstacles | Motion-planning benchmarks |
| GeoScenario (alternative) | Map-centric scenario format | Concrete / logical | Limited | Scripted | Research scenario authoring |

Related ASAM formats often used together: **OpenDRIVE** (road network), **OpenCRG** (road surface), **OpenLABEL** (tagging and annotation of scenarios and data), and **OpenODD** (ODD specification). Each is a separate standard, so check which versions your tools support.

### OpenSCENARIO XML

#### Role and Versions

ASAM OpenSCENARIO XML describes the dynamic content of a driving or traffic simulation: which entities exist, where they start, and what they do over time. It references a static road network (typically OpenDRIVE) instead of defining roads itself. [Version-dependent] The 1.x line has had several minor releases (1.0, 1.1, 1.2, and later). Element names, enumerations, and available conditions differ between them. One example is the event priority value `overwrite`, which later versions renamed `override`. Always validate against the schema for the version your toolchain targets.

Typical files:

- **Scenario file** (commonly `.xosc`): root element `OpenSCENARIO` containing a full scenario.
- **Catalog file** (also `.xosc`): root element `OpenSCENARIO` containing a `Catalog` of reusable vehicles, pedestrians, controllers, maneuvers, trajectories, routes, or environments.
- **Parameter variation file**: Describes a parameter value distribution (deterministic or stochastic) over a referenced scenario. This is how an XML scenario becomes a logical scenario. [Version-dependent]

#### Document Structure

The root element holds these children, in schema order:

1. `FileHeader`: revision, date, description, author.
2. `ParameterDeclarations`: named, typed parameters referenced elsewhere as `$Name`.
3. `CatalogLocations`: directories where catalogs are found.
4. `RoadNetwork`: path to the road logic file (and optionally a 3D scene graph).
5. `Entities`: `ScenarioObject` elements (vehicle, pedestrian, miscellaneous object, or catalog reference), optional controllers, and entity selections.
6. `Storyboard`: the behavior, made of `Init`, one or more `Story` elements, and a `StopTrigger`.

#### The Storyboard Hierarchy

```mermaid
flowchart TD
    SB["Storyboard"] --> INIT["Init: initial Actions per entity"]
    SB --> STORY["Story"]
    SB --> STOP["StopTrigger: ends the scenario"]
    STORY --> ACT["Act"]
    ACT --> AST["Act StartTrigger / StopTrigger"]
    ACT --> MG["ManeuverGroup with Actors"]
    MG --> MAN["Maneuver"]
    MAN --> EV["Event with priority and maximumExecutionCount"]
    EV --> EST["Event StartTrigger"]
    EV --> AC["Action"]
    AC --> PA["PrivateAction: acts on one entity"]
    AC --> GA["GlobalAction: environment, entity add/remove"]
    AC --> UA["UserDefinedAction: custom, tool-specific"]
```

**Key semantics:**

- **Init** runs once and places and initializes entities (for example `TeleportAction` plus an initial `SpeedAction`).
- A `Story` groups one or more `Act` elements. An `Act` starts when its `StartTrigger` fires.
- A `ManeuverGroup` names its **actors**: the entities that execute the contained maneuvers.
- A `Maneuver` contains `Event` elements. Each event has a start trigger and one or more actions.
- A `ManeuverGroup`, `Event`, or `Act` can execute up to its `maximumExecutionCount` times.
- A **StopTrigger** on the Storyboard ends the scenario. Tools may also end a run when all stories complete.

Each storyboard element moves through states, and the element's triggers and the priority rules drive the transitions:

```mermaid
stateDiagram-v2
    [*] --> standbyState
    standbyState --> runningState: startTransition (StartTrigger fires)
    runningState --> completeState: endTransition (actions finished)
    runningState --> completeState: stopTransition (StopTrigger or higher-priority event)
    standbyState --> completeState: skipTransition (event skipped by priority)
    completeState --> standbyState: re-arm if executions remain
    completeState --> [*]
```

**Event priority** controls what happens when an event triggers while another event of the same maneuver is running:

| Priority | Behavior |
| --- | --- |
| `override` (`overwrite` in older versions) | Running events of the same maneuver are stopped and the new event starts |
| `skip` | The newly triggered event is skipped if another is already running |
| `parallel` | The new event runs alongside the running ones |

#### Triggers and Conditions

A trigger is a list of **condition groups**. A group is satisfied when all its conditions are true (AND), and the trigger fires when any group is satisfied (OR).

- **Condition edge** controls when a condition counts as true: `rising` (false to true), `falling`, `risingOrFalling`, or `none` (level-sensitive). Most start triggers use `rising`.
- **Delay** postpones the effect of a satisfied condition by a fixed time.
- **ByEntityCondition**: evaluated for one or more *triggering entities* (with a rule such as `any` or `all`). Examples are `RelativeDistanceCondition`, `TimeHeadwayCondition`, `TimeToCollisionCondition`, `SpeedCondition`, `ReachPositionCondition`, `CollisionCondition`, and `StandStillCondition`.
- **ByValueCondition**: independent of entities. Examples are `SimulationTimeCondition`, `ParameterCondition`, `StoryboardElementStateCondition`, and `UserDefinedValueCondition`.

[Version-dependent] The exact set of conditions and their attributes depends on the specification version.

#### Actions

| Category | Examples |
| --- | --- |
| Longitudinal | `SpeedAction` (with dynamics shape: step, linear, cubic, sinusoidal; dimension: time, distance, rate), `LongitudinalDistanceAction` (follow at a gap) |
| Lateral | `LaneChangeAction`, `LaneOffsetAction`, `LateralDistanceAction` |
| Positioning | `TeleportAction` with `WorldPosition`, `LanePosition`, `RoadPosition`, `RelativeObjectPosition`, `RelativeLanePosition`, `RoutePosition` |
| Routing | `AssignRouteAction`, `FollowTrajectoryAction` (polyline, clothoid, NURBS), `AcquirePositionAction` |
| Controller | `ActivateControllerAction`, `OverrideControllerValueAction`, `AssignControllerAction` |
| Visibility / entity | `VisibilityAction`, `AddEntityAction`, `DeleteEntityAction` |
| Environment | `EnvironmentAction` (weather, time of day, road condition) |
| Infrastructure | `TrafficSignalAction`, `TrafficSourceAction`, `TrafficSwarmAction` |

A **lane position** is the most common way to place an entity on an OpenDRIVE road. It uses a road id, a lane id (negative on the right of the road reference line, positive on the left), a longitudinal coordinate $s$ along the road, and a lateral offset.

#### Parameters and Catalogs

- Declare parameters once, then reference them as `$Name` in attribute values. A tool or a variation file can override the declared values before execution. This is what makes a single file a template for many concrete scenarios.
- Catalogs separate reusable definitions (a standard sedan, a "hard brake" maneuver) from scenario logic. A `CatalogReference` points to an entry and can bind parameter values.
- Controllers: a `Controller` describes how an entity is driven (by the simulator's default driver, by the system under test, or by a custom plug-in). Whether and how a controller maps to the ego stack is tool-specific.

#### Example: Cut-In Scenario (excerpt)

The following shows the storyboard of a cut-in. The target vehicle starts in the lane to the right of the ego lane, ahead and slower. When it comes within `CutInDistance` of the ego longitudinally, it changes into the ego lane.

```xml
<Storyboard>
  <Init>
    <Actions>
      <Private entityRef="Ego">
        <PrivateAction>
          <TeleportAction>
            <Position>
              <LanePosition roadId="1" laneId="-1" s="50.0" offset="0.0"/>
            </Position>
          </TeleportAction>
        </PrivateAction>
        <PrivateAction>
          <LongitudinalAction>
            <SpeedAction>
              <SpeedActionDynamics dynamicsShape="step" value="0" dynamicsDimension="time"/>
              <SpeedActionTarget>
                <AbsoluteTargetSpeed value="$EgoSpeed"/>
              </SpeedActionTarget>
            </SpeedAction>
          </LongitudinalAction>
        </PrivateAction>
      </Private>
      <!-- Target: same structure, laneId="-2", s=110.0, speed $TargetSpeed -->
    </Actions>
  </Init>

  <Story name="CutInStory">
    <Act name="CutInAct">
      <ManeuverGroup maximumExecutionCount="1" name="CutInGroup">
        <Actors selectTriggeringEntities="false">
          <EntityRef entityRef="Target"/>
        </Actors>
        <Maneuver name="CutInManeuver">
          <Event name="LaneChangeEvent" priority="override" maximumExecutionCount="1">
            <Action name="LaneChange">
              <PrivateAction>
                <LateralAction>
                  <LaneChangeAction>
                    <LaneChangeActionDynamics dynamicsShape="sinusoidal"
                                              value="$CutInTime" dynamicsDimension="time"/>
                    <LaneChangeTarget>
                      <AbsoluteTargetLane value="-1"/>
                    </LaneChangeTarget>
                  </LaneChangeAction>
                </LateralAction>
              </PrivateAction>
            </Action>
            <StartTrigger>
              <ConditionGroup>
                <Condition name="TargetCloseToEgo" delay="0" conditionEdge="rising">
                  <ByEntityCondition>
                    <TriggeringEntities triggeringEntitiesRule="any">
                      <EntityRef entityRef="Target"/>
                    </TriggeringEntities>
                    <EntityCondition>
                      <RelativeDistanceCondition entityRef="Ego"
                          relativeDistanceType="longitudinal"
                          value="$CutInDistance" freespace="false" rule="lessThan"/>
                    </EntityCondition>
                  </ByEntityCondition>
                </Condition>
              </ConditionGroup>
            </StartTrigger>
          </Event>
        </Maneuver>
      </ManeuverGroup>
      <StartTrigger>
        <ConditionGroup>
          <Condition name="ActStart" delay="0" conditionEdge="rising">
            <ByValueCondition>
              <SimulationTimeCondition value="0" rule="greaterThan"/>
            </ByValueCondition>
          </Condition>
        </ConditionGroup>
      </StartTrigger>
    </Act>
  </Story>

  <StopTrigger>
    <ConditionGroup>
      <Condition name="EndOfRun" delay="0" conditionEdge="rising">
        <ByValueCondition>
          <SimulationTimeCondition value="30" rule="greaterThan"/>
        </ByValueCondition>
      </Condition>
    </ConditionGroup>
  </StopTrigger>
</Storyboard>
```

#### Generating Concrete Scenarios from a Logical Scenario

The script below builds the full cut-in document programmatically with only the Python standard library. It sweeps a parameter grid, skips combinations where the target is not slower than the ego (no closing speed, so no cut-in conflict), and writes one `.xosc` file per remaining combination. The longitudinal time-to-collision at the trigger instant is recorded in each file header.

```python
import itertools
import xml.etree.ElementTree as ET
from pathlib import Path

ROAD_FILE = "highway.xodr"   # OpenDRIVE map that must exist next to the scenarios
INITIAL_GAP_M = 60.0         # starting longitudinal gap between ego and target


def sub(parent, tag, **attrs):
    return ET.SubElement(parent, tag, {k: str(v) for k, v in attrs.items()})


def ttc(gap, v_follow, v_lead):
    """Longitudinal time-to-collision; infinite if the gap is not closing."""
    closing = v_follow - v_lead
    return gap / closing if closing > 0 else float("inf")


def add_vehicle(entities, name):
    so = sub(entities, "ScenarioObject", name=name)
    v = sub(so, "Vehicle", name="car", vehicleCategory="car")
    bb = sub(v, "BoundingBox")
    sub(bb, "Center", x=1.4, y=0.0, z=0.75)
    sub(bb, "Dimensions", width=1.9, length=4.7, height=1.5)
    sub(v, "Performance", maxSpeed=60, maxAcceleration=6, maxDeceleration=9)
    axles = sub(v, "Axles")
    sub(axles, "FrontAxle", maxSteering=0.5, wheelDiameter=0.7,
        trackWidth=1.6, positionX=2.8, positionZ=0.35)
    sub(axles, "RearAxle", maxSteering=0.0, wheelDiameter=0.7,
        trackWidth=1.6, positionX=0.0, positionZ=0.35)


def teleport(priv, road_id, lane_id, s):
    pa = sub(priv, "PrivateAction")
    ta = sub(pa, "TeleportAction")
    pos = sub(ta, "Position")
    sub(pos, "LanePosition", roadId=road_id, laneId=lane_id, s=s, offset=0.0)


def speed_action(priv, value):
    pa = sub(priv, "PrivateAction")
    la = sub(pa, "LongitudinalAction")
    sa = sub(la, "SpeedAction")
    sub(sa, "SpeedActionDynamics", dynamicsShape="step", value=0,
        dynamicsDimension="time")
    tgt = sub(sa, "SpeedActionTarget")
    sub(tgt, "AbsoluteTargetSpeed", value=value)


def time_trigger(parent, tag, name, seconds):
    trig = sub(parent, tag)
    grp = sub(trig, "ConditionGroup")
    cond = sub(grp, "Condition", name=name, delay=0, conditionEdge="rising")
    byval = sub(cond, "ByValueCondition")
    sub(byval, "SimulationTimeCondition", value=seconds, rule="greaterThan")


def distance_trigger(parent, tag, name, who, ref, distance):
    trig = sub(parent, tag)
    grp = sub(trig, "ConditionGroup")
    cond = sub(grp, "Condition", name=name, delay=0, conditionEdge="rising")
    byent = sub(cond, "ByEntityCondition")
    te = sub(byent, "TriggeringEntities", triggeringEntitiesRule="any")
    sub(te, "EntityRef", entityRef=who)
    ec = sub(byent, "EntityCondition")
    sub(ec, "RelativeDistanceCondition", entityRef=ref,
        relativeDistanceType="longitudinal", value=distance,
        freespace="false", rule="lessThan")


def build_scenario(ego_speed, target_speed, cut_in_distance, cut_in_time=3.0):
    root = ET.Element("OpenSCENARIO")
    sub(root, "FileHeader", revMajor=1, revMinor=2, date="2026-10-05T00:00:00",
        description=(f"Cut-in: ego {ego_speed} m/s, target {target_speed} m/s, "
                     f"trigger {cut_in_distance} m, "
                     f"TTC0 {ttc(cut_in_distance, ego_speed, target_speed):.2f} s"),
        author="generator")

    decls = sub(root, "ParameterDeclarations")
    for name, value in (("EgoSpeed", ego_speed), ("TargetSpeed", target_speed),
                        ("CutInDistance", cut_in_distance),
                        ("CutInTime", cut_in_time)):
        sub(decls, "ParameterDeclaration", name=name,
            parameterType="double", value=value)

    sub(root, "CatalogLocations")
    road = sub(root, "RoadNetwork")
    sub(road, "LogicFile", filepath=ROAD_FILE)

    entities = sub(root, "Entities")
    add_vehicle(entities, "Ego")
    add_vehicle(entities, "Target")

    sb = sub(root, "Storyboard")
    init = sub(sb, "Init")
    actions = sub(init, "Actions")
    for entity, lane, s, speed in (("Ego", -1, 50.0, "$EgoSpeed"),
                                   ("Target", -2, 50.0 + INITIAL_GAP_M, "$TargetSpeed")):
        priv = sub(actions, "Private", entityRef=entity)
        teleport(priv, 1, lane, s)
        speed_action(priv, speed)

    story = sub(sb, "Story", name="CutInStory")
    act = sub(story, "Act", name="CutInAct")
    group = sub(act, "ManeuverGroup", maximumExecutionCount=1, name="CutInGroup")
    actors = sub(group, "Actors", selectTriggeringEntities="false")
    sub(actors, "EntityRef", entityRef="Target")
    maneuver = sub(group, "Maneuver", name="CutInManeuver")
    event = sub(maneuver, "Event", name="LaneChangeEvent",
                priority="override", maximumExecutionCount=1)
    action = sub(event, "Action", name="LaneChange")
    pa = sub(action, "PrivateAction")
    lat = sub(pa, "LateralAction")
    lca = sub(lat, "LaneChangeAction")
    sub(lca, "LaneChangeActionDynamics", dynamicsShape="sinusoidal",
        value="$CutInTime", dynamicsDimension="time")
    tgt = sub(lca, "LaneChangeTarget")
    sub(tgt, "AbsoluteTargetLane", value=-1)
    distance_trigger(event, "StartTrigger", "TargetCloseToEgo",
                     "Target", "Ego", "$CutInDistance")
    time_trigger(act, "StartTrigger", "ActStart", 0)
    time_trigger(sb, "StopTrigger", "EndOfRun", 30)
    return ET.ElementTree(root)


def main(out_dir="scenarios"):
    out = Path(out_dir)
    out.mkdir(exist_ok=True)

    ego_speeds = [20.0, 25.0, 30.0]       # m/s
    target_speeds = [15.0, 20.0, 25.0]    # m/s
    distances = [10.0, 20.0, 30.0]        # m, cut-in trigger distance

    count, ttcs = 0, []
    for ve, vt, d in itertools.product(ego_speeds, target_speeds, distances):
        if vt >= ve:                       # no closing speed: not a conflict
            continue
        tree = build_scenario(ve, vt, d)
        ET.indent(tree, space="  ")        # Python 3.9+
        name = f"cut_in_e{int(ve)}_t{int(vt)}_d{int(d)}.xosc"
        tree.write(out / name, encoding="utf-8", xml_declaration=True)
        ttcs.append(ttc(d, ve, vt))
        count += 1

    print(f"Generated {count} concrete scenarios in ./{out_dir}")
    print(f"TTC at trigger: min {min(ttcs):.2f} s, max {max(ttcs):.2f} s")


if __name__ == "__main__":
    main()
```

**Output**

```plaintext
Generated 18 concrete scenarios in ./scenarios
TTC at trigger: min 0.67 s, max 6.00 s
```

The count follows from the grid: 3 distances times 6 admissible speed pairs (ego 20 m/s: 1 pair; ego 25 m/s: 2 pairs; ego 30 m/s: 3 pairs) gives 18. The minimum TTC is $10/15 \approx 0.67$ s and the maximum is $30/5 = 6.0$ s.

Validate and preview the files with the schema and a player (tool paths and options vary by installation):

```bash
xmllint --noout --schema OpenSCENARIO.xsd scenarios/*.xosc
esmini --osc scenarios/cut_in_e30_t15_d10.xosc --window 60 60 800 400
```

Schema validation checks structure only. It will not catch a road id or lane id that does not exist in the referenced OpenDRIVE map, or a position that lies off the road. Add semantic checks for those in your pipeline.

#### Strengths and Limitations of the XML Format

- **Strengths**: Wide tool support, a precise executable (concrete) form, and a clean split between road, catalog, and behavior.
- **Verbose**: Even simple maneuvers need many nested elements, so scenarios are usually generated, not hand-written.
- **Limited abstraction**: Expressing "a vehicle cuts in somewhere in this range of conditions" requires external variation files or generators.
- **No built-in verdicts**: The language specifies stimuli and stop conditions. Pass/fail criteria, KPIs, and coverage goals typically live in the test harness or in other artifacts.
- **Tool subsets**: Many tools implement only part of the specification, so check support for each action, condition, and controller you use.

### OpenSCENARIO DSL (2.x)

The OpenSCENARIO DSL is a separate, newer ASAM language with a different design goal: describing **abstract, parameterized scenario families** and the **coverage** to be achieved over them. It descends from the Measurable Scenario Description Language (M-SDL) concept. [Version-dependent] Treat it as a distinct language from the XML format, and check tool support for the version you need, since interoperation with XML is tool-dependent.

**Main language features:**

- **Strongly typed values with physical units**, for example `50kph`, `10m`, `2s`. Ranges are written `[min..max]`.
- **Structure and actors**: `scenario`, `action`, `struct`, and `actor` declarations. `extend` and `inherits` add to or specialize existing definitions.
- **Constraints**: `keep(...)` restricts parameter values. A constraint solver in the tool chooses concrete values satisfying all constraints.
- **Behavior composition**: `do` sections combine behaviors with `serial` (sequence), `parallel` (concurrent), and `one_of` (choice). `wait`, `emit`, and `event` synchronize behaviors.
- **Modifiers**: Scenarios and actions are refined with `with:` blocks that apply library modifiers such as speed, position, and lane.
- **Coverage and recording**: `cover(...)` defines which parameter combinations should be exercised, and `record(...)` stores values for analysis.
- **Modularity**: `import` pulls in a standard library and user libraries.

**Illustrative example** (syntax follows the language's declarative style, but modifier names and parameters in the standard library, such as `position`, `speed`, and `lane`, vary by version and vendor library, so verify against your toolchain):

```plaintext
# Standard library import omitted: the module name depends on tool and version.

scenario cut_in:
    ego_vehicle: vehicle
    other_vehicle: vehicle

    ego_speed: speed with:
        keep(it in [20..30]mps)
    cut_in_distance: length with:
        keep(it in [10..30]m)

    cover(ego_speed, cut_in_distance)

    do parallel(duration: 30s):
        ego_vehicle.drive() with:
            speed(speed: ego_speed, at: start)
        other_vehicle.drive() with:
            position(distance: 60m, ahead_of: ego_vehicle, at: start)
            speed(speed: ego_speed - 10mps, at: start)
```

**How execution works:** A tool parses the scenario, solves the constraints to pick concrete values (guided by coverage goals), maps modifiers onto simulator actions, runs the simulation, and records results. Because the semantics are abstract, different tools may realize the same description with different driver models, so cross-tool equivalence must be verified.

### Scenic

Scenic is a domain-specific probabilistic programming language, developed at UC Berkeley, for specifying distributions over scenes and over dynamic scenarios. Its syntax resembles Python, with additional constructs for geometry, randomness, and behaviors. A Scenic program compiles to Python objects and random variables. Sampling it yields one concrete scene, and the program's behaviors then drive a simulation. [Version-dependent] Scenic 3.x added 3D support, and its syntax differs from earlier releases (for example, objects are instantiated with `new`). Match examples to your installed version.

#### Pipeline

```mermaid
flowchart LR
    S["Scenic program (.scenic)"] --> C["Compiler: Scenic to Python objects + random variables"]
    C --> SP["Sampler: rejection sampling against require constraints"]
    SP --> SC["Concrete scene: poses, properties, behaviors"]
    SC --> SIM["Simulator interface: CARLA, Webots, Newtonian, ..."]
    SIM --> TR["Dynamic simulation: behaviors, monitors, termination"]
    TR --> OUT["Trajectories, records, termination reason"]
    OUT --> FB["Feedback to falsification or coverage tools"]
    FB -.-> SP
```

#### Language Building Blocks

**Objects and the ego.** Objects are instances of classes. A program designates one object as `ego`, which is the reference for many relative operators.

**Specifiers** describe an object's properties, usually position and heading, relative to something. Examples:

- Position: `at`, `offset by`, `offset along`, `left of`, `right of`, `ahead of`, `behind`, `beyond ... by`, `visible`, `in`, `on`, `following ... for`.
- Orientation: `facing`, `facing toward`, `apparently facing`.
- Other properties: `with <property> <value>`.

Specifiers can depend on each other. Scenic resolves the dependencies and evaluates them in a valid order.

**Distributions** make values random: `Range(a, b)` (continuous uniform), `DiscreteRange(a, b)`, `Options([...])` or `Uniform(...)`, `Normal(mu, sigma)`, and uniform sampling from a region. A random value used in several places is sampled once per scene, so the places stay consistent.

**Operators** compute geometry, for example `distance from A to B`, `relative heading of A`, `apparent heading of A`, `A can see B`, and `X relative to Y`. Angles can be written with `deg`.

**Requirements.** `require <condition>` makes a *hard* constraint. Scenes violating it are rejected and resampled. `require[p] <condition>` makes a *soft* constraint that holds with probability $p$. Scenic also supports temporal requirements (for example `require always` and `require eventually`) for dynamic scenarios. These constrain which scenarios are considered *valid*. They are scenario assumptions, not pass/fail checks on the system under test. Put verdict logic in monitors, records, and the harness.

**Defaults and built-in constraints.** By default, objects must lie inside the workspace and must not intersect one another. Properties such as `allowCollisions` and `requireVisible` can change this, and their defaults can differ by version.

**Behaviors** are imperative programs that run each simulation step for an agent:

- `take <Action>` issues one action for the current step.
- `do <Behavior>` runs a sub-behavior, optionally `for N seconds` or `until <condition>`.
- `try ... interrupt when <condition> ...` temporarily preempts a behavior when a condition becomes true.
- `wait` yields without acting.

**Monitors** observe the simulation without controlling an agent, for example to record events or terminate.

**Scenarios and composition.** Reusable `scenario` blocks (with `setup` and `compose` sections) can be combined and run in sequence or in parallel, with preconditions and invariants.

**Termination and recording.** `terminate after N seconds` and `terminate when <condition>` end a run. `record <expression> as <name>` logs values for later analysis.

**Parameters.** `param name = value` defines global parameters (for example `map`) that can be overridden from the command line or from Python.

#### Example: Cut-In in the Driving Domain

Scenic ships a driving domain library that supplies road-network queries, vehicle classes, and behaviors such as lane following and lane changing. The example samples a random ego and a slower vehicle ahead in the adjacent lane. The cutter follows its lane until the ego gets close, then moves into the ego lane. The ego brakes if the cutter gets too near.

```scenic
param map = localPath('maps/highway.xodr')
param carla_map = 'Town04'
model scenic.domains.driving.model
from scenic.domains.driving.behaviors import *

EGO_SPEED = Range(18, 28)       # m/s, sampled once per scene
TARGET_SPEED = Range(10, 16)
TRIGGER_GAP = Range(12, 25)     # m

behavior EgoBehavior(speed):
    try:
        do FollowLaneBehavior(target_speed=speed)
    interrupt when (distance from self to cutter) < 6:
        take SetBrakeAction(1.0)

behavior CutInBehavior(speed, trigger_gap):
    do FollowLaneBehavior(target_speed=speed) until (distance from self to ego) < trigger_gap
    do LaneChangeBehavior(laneSectionToSwitch=ego.laneSection, target_speed=speed)
    do FollowLaneBehavior(target_speed=speed)

ego = new Car with behavior EgoBehavior(EGO_SPEED)

cutter = new Car offset along roadDirection by (-3.5, Range(40, 60)),
    with behavior CutInBehavior(TARGET_SPEED, TRIGGER_GAP)

require (distance from ego to cutter) > 30
record (distance from ego to cutter) as gap
terminate after 25 seconds
```

The class, property, and behavior names (`Car`, `laneSection`, `FollowLaneBehavior`, `LaneChangeBehavior`, `SetBrakeAction`) come from Scenic's driving domain library. Verify exact signatures against your installed version. The geometry of the cutter placement is simplified. In a real project, add requirements that guarantee an adjacent lane exists at the sampled location.

#### Example: A Non-Driving Robotics Workspace

Scenic's geometry and sampling are not tied to roads. This abstract warehouse scene samples pallet positions around a robot, with no simulator attached:

```scenic
workspace = Workspace(RectangularRegion(0 @ 0, 0, 20, 20))

class Robot:
    width: 0.6
    length: 0.8

class Pallet:
    width: 1.2
    length: 1.0

ego = new Robot at (2, 2), facing 0 deg
pallets = [new Pallet in workspace, facing Range(0, 360) deg for _ in range(4)]

require all((distance from ego to p) > 1.5 for p in pallets)
```

The same style fits mobile-robot navigation tests, such as aisles, obstacles, and humans crossing a path. A simulator interface for the target simulator must supply the physics and the mapping from Scenic objects to simulator entities.

#### Running Scenic

From the command line (options vary by version):

```bash
scenic cut_in.scenic --simulate --model scenic.simulators.newtonian.driving_model \
    --seed 7 --count 5 --time 300
```

From Python, generating and simulating many scenes:

```python
import random
import scenic

random.seed(1)  # Scenic samples with Python's random module

scenario = scenic.scenarioFromFile(
    "cut_in.scenic",
    model="scenic.simulators.newtonian.driving_model",
    mode2D=True,
)

min_gaps = []
for _ in range(50):
    scene, n_iterations = scenario.generate(maxIterations=2000)
    simulator = scenario.getSimulator()
    result = simulator.simulate(scene, maxSteps=300)
    if result is None:            # rejected by a dynamic requirement
        continue
    gap_series = result.records["gap"]       # [(timestep, value), ...]
    min_gaps.append(min(v for _, v in gap_series))

print(f"{len(min_gaps)} runs, worst-case gap {min(min_gaps):.2f} m")
```

**Sampling behavior.** Scenic's default sampler is rejection sampling. If the probability that a random draw satisfies all hard constraints is $p_{acc}$, the expected number of attempts per accepted scene is:

$$\mathbb{E}[\text{iterations}] = \frac{1}{p_{acc}}$$

Very tight constraints make this expensive, so Scenic applies pruning (shrinking sampling regions using geometric reasoning) and supports other samplers through its distribution machinery. [Version-dependent] Available samplers and pruning techniques differ between releases.

**Simulator interfaces.** Scenic connects to simulators through interface layers, including a built-in Newtonian physics simulator for quick tests and interfaces for simulators such as CARLA, Webots, MetaDrive, and X-Plane, plus several legacy interfaces. [Version-dependent] The set of maintained interfaces changes between releases.

**Falsification and data generation.** Scenic is commonly combined with falsification and verification tooling (for example the VerifAI toolkit) that searches the scenario's parameter space for violations of a specification, and with training-data pipelines that need diverse, controllable scenes.

#### Strengths and Limitations of Scenic

- **Strengths**: Compact probabilistic specification, rich spatial relations, imperative behaviors with interrupts, scenario composition, and a Python-based workflow.
- **No standardized interchange**: A Scenic program is a program, so other tools cannot consume it directly. Interoperation with OpenSCENARIO typically requires a translation step, and a pipeline that samples concrete scenes in Scenic and exports them to XML requires custom code. [Inference]
- **Simulator-dependent fidelity**: Behaviors that issue low-level actions (throttle, brake, steer) depend on the simulator's vehicle model.
- **Rejection sampling cost**: Rare-event scenarios can need pruning or smarter sampling.

### Comparing OpenSCENARIO and Scenic

| Aspect | OpenSCENARIO XML | OpenSCENARIO DSL | Scenic |
| --- | --- | --- | --- |
| Primary artifact | Concrete scenario document | Abstract scenario library | Probabilistic program |
| Randomness | External, via variation files | Native ranges plus solver | Native distributions plus sampler |
| Behavior specification | Event and trigger storyboard | Declarative composition | Imperative behaviors, interrupts |
| Coverage | Outside the language | `cover` in the language | Via external tools and records |
| Interchange | Standardized, widely supported | Standardized, newer tool support | Python ecosystem, no standard format |
| Best at | Replaying and exchanging concrete tests | Describing scenario families and coverage | Generating and searching large, varied scene sets |

A common combined workflow is: define the logical scenarios and ODD coverage; generate or sample concrete scenarios (with a DSL, Scenic, or a custom generator); export each concrete scenario to OpenSCENARIO XML; execute on one or more simulators; compute criticality metrics; and feed results back into the next sampling round.

### Criticality Metrics for Scenario Evaluation

Scenario files define stimuli, and metrics computed from the resulting traces show how demanding a concrete scenario was. For a follower with speed $v_f$ behind a lead vehicle with speed $v_l$, separated by a gap $d$:

**Time-to-collision** (defined only while closing, $v_f > v_l$):

$$TTC = \frac{d}{v_f - v_l}$$

**Time headway:**

$$THW = \frac{d}{v_f}$$

**Required deceleration** to avoid collision (assuming the lead keeps a constant speed):

$$a_{req} = \frac{(v_f - v_l)^2}{2d}$$

Compare $a_{req}$ with the maximum deceleration the vehicle can achieve. Also record minimum distance, post-encroachment time at crossing points, maximum lateral and longitudinal acceleration, and whether a collision occurred. These constant-speed metrics are approximations, because real actors accelerate and steer.

### Parameter-Space Exploration

| Strategy | Description | Use When |
| --- | --- | --- |
| Grid | Cartesian product of discrete values; size $N = \prod_i n_i$ | Few parameters, systematic coverage |
| Random | Independent sampling from each distribution | Quick exploration, high dimension |
| Latin hypercube / Sobol | Space-filling designs that cover each dimension evenly | Better coverage than random at the same budget |
| Importance / adaptive sampling | Concentrate samples near critical regions | Rare-event estimation |
| Optimization-based falsification | Minimize a robustness measure to find violations | Searching for failures with a limited budget |
| Combinatorial testing | Cover all $t$-way parameter interactions with few cases | Many categorical parameters |

Grid size grows exponentially with parameter count. Ten parameters at five values each give $5^{10} \approx 9.8$ million cases. This is why logical scenarios, coverage definitions, and guided search matter.

### Integration into Simulation and Digital-Twin Pipelines

```mermaid
flowchart TD
    REQ["Requirements and ODD"] --> LOG["Logical scenarios (DSL / Scenic / templates)"]
    MAP["Road network / workspace model (OpenDRIVE, digital twin map)"] --> LOG
    LOG --> GEN["Concretization: grid, random, or search-based"]
    GEN --> CONC["Concrete scenario files (OpenSCENARIO XML)"]
    CONC --> VAL["Schema + semantic validation"]
    VAL --> SIMS["Execution: simulators, HIL, test track"]
    SIMS --> TRACE["Traces and logs"]
    TRACE --> EVAL["Metrics and verdicts (TTC, collisions, KPIs)"]
    EVAL --> COV["Coverage and failure analysis"]
    COV --> LOG
    TRACE --> TWIN["Digital twin calibration (real vs. simulated)"]
```

**Practical guidelines:**

- **Version everything**: scenario files, map files, simulator build, ego software build, and random seed. Store these with each result.
- **Keep generated and handwritten scenarios apart**, and record the generator version and parameters in each generated file (as the script above does in `FileHeader`).
- **Validate maps and scenarios together**: A scenario that is valid XML can still reference a nonexistent lane, so run a semantic check against the actual map.
- **Fix the time base**: Simulation step size, simulator time versus wall-clock time, and the ego's control rate all affect results. Record them.
- **Calibrate against reality**: When a digital twin of a real site or robot exists, compare simulated traces of replayed real scenarios with the recordings, to quantify the simulation-to-reality gap.
- **Separate stimulus from verdict**: Keep scenario descriptions free of system-specific pass/fail logic where possible, so one scenario can be evaluated against several requirements.

### Common Pitfalls

- **Assuming full specification coverage**: Tools implement subsets of OpenSCENARIO. Test that every element you use is honored, and does not just parse without effect.
- **Version mismatch**: Schema, element names, and enumerations differ between releases, so scenarios authored for one version may fail validation or behave differently under another.
- **Under-specified behavior**: Vague descriptions leave the actor's behavior to simulator defaults, which causes run-to-run and tool-to-tool differences.
- **Ambiguous coordinate conventions**: Lane id signs, heading direction, and the direction of lateral offsets differ across formats and tools. Confirm them on a trivial scenario first.
- **Trigger ordering bugs**: Conditions evaluated at a rising edge fire once. A condition already true at start can miss its edge, so check initial states.
- **Unreachable or degenerate samples**: Ranges that produce infeasible scenes (overlapping actors, positions off the road) waste budget. Add constraints that reject them.
- **Hard constraints with tiny acceptance probability**: Rejection sampling stalls. Reformulate with relative specifiers or add pruning.
- **Over-trusting a single simulator**: A scenario that passes in one simulator may fail in another because of different vehicle dynamics or perception models.
- **No coverage feedback**: Generating many scenarios without measuring which parts of the ODD they cover gives false confidence.
- **Evaluating only collisions**: Near misses, comfort violations, and rule violations are informative failures.

### Design Checklist

1. Define the ODD and the safety requirements the scenarios must exercise.
2. Write functional scenarios, then refine them to logical scenarios with explicit parameter ranges and distributions.
3. Choose the primary authoring language: a DSL or Scenic for families, XML for exchange.
4. Select a road network or workspace model and verify that its elements (roads, lanes, regions) match what the scenarios reference.
5. Define the concretization strategy (grid, random, space-filling, or search) and the coverage target.
6. Generate concrete scenarios and validate them against the schema and the map.
7. Fix simulator configuration, step size, seeds, and ego software version.
8. Define metrics and verdict logic separately from stimulus descriptions.
9. Execute, collect traces, compute metrics, and store results with full provenance.
10. Analyze failures and coverage gaps, and feed them back into scenario refinement.

**Key Points**

- Scenarios move through abstraction levels (functional, logical, concrete), and a good SDL workflow makes each transition explicit and reproducible.
- OpenSCENARIO XML is the interchange format for **concrete** scenarios. Its storyboard hierarchy (Story, Act, ManeuverGroup, Maneuver, Event, Action) is driven by triggers and conditions, and its parameters and catalogs enable reuse.
- OpenSCENARIO DSL targets **abstract** scenario families with constraints and coverage, and Scenic targets **probabilistic** scenario and scene generation with imperative behaviors.
- Scenic's `require` constrains which scenarios are valid. It does not express pass/fail verdicts for the system under test.
- Generating concrete scenarios programmatically, with validation, is the practical way to work with verbose formats at scale.
- Metrics such as TTC, THW, and required deceleration turn executed scenarios into evidence, and coverage measures show what remains untested.
- Always check tool support and language version, because both OpenSCENARIO and Scenic have evolved and their feature sets differ across releases.

**Related Topics**

- OpenDRIVE Road Network Modeling
- Scenario-Based Testing and ODD Specification
- Parameter Space Exploration and Falsification
- Criticality Metrics (TTC, PET, DRAC) and Safety KPIs
- Co-Simulation and Simulator Interfaces (FMI, ROS, CARLA)
- Hardware-in-the-Loop and Software-in-the-Loop Test Benches
- Digital Twin Calibration and Sim-to-Real Validation
- Synthetic Data Generation for Perception Testing
- Behavior Trees and Finite-State Machines for Actor Behavior
- Coverage-Driven Verification for Autonomous Systems
- Test Result Traceability and Scenario Databases