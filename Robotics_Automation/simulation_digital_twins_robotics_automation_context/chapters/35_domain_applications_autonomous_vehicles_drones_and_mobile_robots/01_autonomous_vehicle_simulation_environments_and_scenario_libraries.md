## Autonomous Vehicle Simulation Environments and Scenario Libraries


### Overview

An **autonomous vehicle (AV) simulation environment** is a software system that reproduces the road network, traffic participants, sensors, vehicle dynamics, and environmental conditions needed to exercise an AV stack (perception, prediction, planning, control) without physical road testing. A **scenario** is a formal description of a dynamic situation over time: the static scene (map, lanes, signage), dynamic actors and their behaviors, environmental conditions, and the ego vehicle's goal. A **scenario library** is a curated, versioned, queryable collection of scenarios with metadata, parameters, and pass/fail criteria.

Simulation matters because real-world validation alone is statistically impractical. Demonstrating a failure rate below $\lambda$ per mile with confidence $1-\alpha$ using failure-free miles requires roughly:

$$n \approx \frac{-\ln(\alpha)}{\lambda}$$

For example, demonstrating a fatality rate at or below about $1$ per $10^8$ miles with $95\%$ confidence requires on the order of $3 \times 10^8$ failure-free miles, which is infeasible by fleet driving alone. Simulation, combined with targeted scenario generation, addresses this by concentrating test effort on rare and safety-critical events.

**Key Points**

- Simulation supports development (rapid iteration), verification (requirements coverage), validation (safety argument evidence), and regression testing (CI gating).
- Fidelity is multi-dimensional: sensor realism, vehicle dynamics, traffic behavior, map accuracy, and timing each vary independently.
- Scenario libraries are the shared currency between simulation, closed-track testing, and on-road validation.
- Robotics and automation context: the same simulation stack patterns (physics engine, sensor models, scenario description, closed-loop harness) transfer to drones, mobile robots, and warehouse AMRs.

### Test Levels and X-in-the-Loop Taxonomy

| Level | Ego Stack | Vehicle/Plant | Sensors | Use |
| --- | --- | --- | --- | --- |
| MIL (Model-in-the-Loop) | Algorithm model | Simulated | Ideal/abstract | Early algorithm design |
| SIL (Software-in-the-Loop) | Production code, host PC | Simulated | Simulated | Functional verification, CI regression |
| HIL (Hardware-in-the-Loop) | Target ECU/compute | Simulated | Simulated (injected) | Timing, real-time, ECU integration |
| VIL (Vehicle-in-the-Loop) | Real vehicle | Real | Real + virtual injection | Mixed reality on proving grounds |
| DIL (Driver-in-the-Loop) | Human + vehicle sim | Simulated | Simulated | HMI and takeover studies |

### Simulation Architecture

```mermaid
flowchart LR
    subgraph Library["Scenario Library"]
        SD[Scenario Descriptions: OpenSCENARIO / logical params]
        MP[Maps: OpenDRIVE / Lanelet2]
        AS[Assets: 3D models, materials]
        CR[Criteria: KPIs, pass/fail]
    end
    subgraph Sim["Simulator Core"]
        WS[World State Manager]
        TR[Traffic & Actor Behavior]
        VD[Vehicle Dynamics]
        SM[Sensor Models: camera, lidar, radar, GNSS/IMU]
        ENV[Environment: weather, lighting]
        CLK[Simulation Clock & Scheduler]
    end
    subgraph AV["AV Stack Under Test"]
        PER[Perception]
        PRE[Prediction]
        PLN[Planning]
        CTL[Control]
    end
    subgraph Eval["Evaluation"]
        MET[Metrics & Oracles]
        RPT[Reports & Coverage]
    end
    Library --> WS
    WS --> TR --> WS
    WS --> SM --> PER --> PRE --> PLN --> CTL --> VD --> WS
    ENV --> SM
    CLK --> WS
    WS --> MET --> RPT
    CR --> MET
```

**Component responsibilities**

- **World state manager**: authoritative scene graph and actor states at each timestep.
- **Traffic and actor behavior**: scripted trajectories, rule-based models (e.g., IDM car-following), or learned/reactive agents.
- **Vehicle dynamics**: ego motion model from simple kinematic bicycle to multibody models with tire and suspension dynamics.
- **Sensor models**: generate synthetic camera images, lidar point clouds, radar detections, and GNSS/IMU signals from the world state.
- **Simulation clock**: fixed-step or event-driven; synchronous (lockstep with the stack) or asynchronous (real-time).

### Modeling Foundations

#### Vehicle Dynamics

The **kinematic bicycle model** is a common low-cost ego/actor model:

$$\dot{x} = v \cos(\psi + \beta), \quad \dot{y} = v \sin(\psi + \beta), \quad \dot{\psi} = \frac{v}{l_r}\sin\beta, \quad \dot{v} = a$$

with slip angle:

$$\beta = \arctan\!\left(\frac{l_r}{l_f + l_r}\tan\delta_f\right)$$

where $(x, y)$ is position, $\psi$ heading, $v$ speed, $a$ acceleration, $\delta_f$ front steering angle, and $l_f, l_r$ the distances from the center of mass to the front and rear axles. This model is adequate at low lateral acceleration; at the handling limit, dynamic models with tire force curves (e.g., Pacejka) are needed.

#### Car-Following: Intelligent Driver Model (IDM)

A standard microscopic traffic model for background actors:

$$\dot{v} = a_{\max}\left[1 - \left(\frac{v}{v_0}\right)^{\delta} - \left(\frac{s^*(v, \Delta v)}{s}\right)^2\right], \quad s^*(v,\Delta v) = s_0 + vT + \frac{v\,\Delta v}{2\sqrt{a_{\max} b}}$$

where $v_0$ is desired speed, $T$ desired time headway, $s_0$ minimum gap, $s$ actual gap, $\Delta v$ approach rate, $a_{\max}$ maximum acceleration, and $b$ comfortable deceleration.

#### Sensor Simulation Fidelity Tiers

| Tier | Approach | Fidelity | Cost |
| --- | --- | --- | --- |
| Ground-truth / object-level | Emit ground-truth objects with injected noise/dropouts | Low (bypasses perception) | Very low |
| Raycast / geometric | Raycast lidar, depth, simple radar cross-section | Medium | Low to medium |
| Rasterized rendering | Rasterization-based camera (game-engine pipelines) | Medium to high (visual) | Medium |
| Physically based / ray-traced | Path-traced camera, physically based lidar/radar (multipath, materials) | High | High |
| Neural / data-driven | NeRF or Gaussian-splat reconstruction of real drives, generative sensor models | High realism on replayed scenes | High training cost |

**Sim-to-real gap** refers to systematic differences between simulated and real sensor data or behavior that cause stack performance in simulation to diverge from on-road performance. Mitigations include domain randomization, sensor model calibration against measured data, neural reconstruction of real logs, and validating perception on real data while using simulation for planning and behavior evaluation.

### Simulation Environment Landscape

| Simulator | Type | Notable Characteristics |
| --- | --- | --- |
| CARLA | Open source, Unreal Engine | Python/C++ API, ScenarioRunner, Leaderboard, OpenDRIVE and OpenSCENARIO support, ROS bridge |
| LGSVL Simulator | Open source, Unity (development discontinued) | Historically paired with Apollo and Autoware; [Unverified] maintenance status, verify before adopting |
| AirSim | Open source, Unreal/Unity (archived by Microsoft) | Cars and drones; [Unverified] current maintenance status, community forks exist |
| SUMO | Open source, microscopic traffic | Large-scale traffic flow, co-simulation with visual simulators via TraCI |
| BeamNG.tech | Commercial, soft-body physics | High-fidelity vehicle dynamics and crash physics; research licensing |
| NVIDIA DRIVE Sim / Omniverse | Commercial, RTX ray-tracing | Physically based sensors, USD-based assets, neural reconstruction workflows |
| CarMaker / ASM / VTD / dSPACE | Commercial, OEM/Tier-1 tooling | HIL integration, OpenSCENARIO, standards compliance workflows |
| Waymo Open Sim Agents / nuPlan / Waymax | Data-driven, log-based | Replay-based and reactive-agent evaluation on real driving logs |
| MetaDrive, SMARTS, Highway-env | Lightweight open source | Fast RL and multi-agent research, procedural map generation |
| Apollo / Autoware simulation | Stack-integrated | Bundled scenario and dashboard tools for their respective stacks |

[Unverified] Feature sets, licensing, and maintenance status change frequently; verify against current project documentation before selection.

### Scenario Description Standards

#### ASAM Standards

- **OpenDRIVE (.xodr)**: static road network description (geometry, lanes, junctions, signals, objects).
- **OpenSCENARIO 1.x (.xosc)**: XML-based dynamic scenario description with storyboard, acts, maneuvers, events, and triggers.
- **OpenSCENARIO 2.x (.osc)**: domain-specific language with abstraction for reusable, parameterized, constraint-based scenarios; supports scenario composition and coverage goals.
- **OpenLABEL**: annotation format for labeling scenario and sensor data.
- **OpenCRG**: detailed road surface description.

#### Scenario Abstraction Levels (PEGASUS / Menzel et al.)

| Level | Description | Example |
| --- | --- | --- |
| Functional | Natural-language / semantic description | "Ego follows a lead vehicle that brakes hard on a highway" |
| Logical | Parameter ranges and distributions over the functional scenario | Lead deceleration in $[2, 9]\ \mathrm{m/s^2}$, initial gap in $[10, 60]\ \mathrm{m}$ |
| Concrete | Specific parameter values, executable in a simulator | Deceleration $= 6.5\ \mathrm{m/s^2}$, gap $= 25\ \mathrm{m}$ |

A single functional scenario expands into a logical scenario, which expands into many concrete scenarios through sampling.

#### Example: Concrete OpenSCENARIO 1.x Fragment (Cut-In)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<OpenSCENARIO>
  <FileHeader revMajor="1" revMinor="2" date="2026-09-28T00:00:00"
              description="Cut-in from adjacent lane" author="example"/>
  <ParameterDeclarations>
    <ParameterDeclaration name="EgoSpeed" parameterType="double" value="25.0"/>
    <ParameterDeclaration name="CutInDistance" parameterType="double" value="20.0"/>
    <ParameterDeclaration name="CutInSpeed" parameterType="double" value="20.0"/>
  </ParameterDeclarations>
  <CatalogLocations/>
  <RoadNetwork>
    <LogicFile filepath="highway_3lane.xodr"/>
  </RoadNetwork>
  <Entities>
    <ScenarioObject name="Ego">
      <Vehicle name="ego_vehicle" vehicleCategory="car">
        <ParameterDeclarations/>
        <BoundingBox>
          <Center x="1.4" y="0.0" z="0.75"/>
          <Dimensions width="1.9" length="4.7" height="1.5"/>
        </BoundingBox>
        <Performance maxSpeed="60" maxAcceleration="6" maxDeceleration="10"/>
        <Axles>
          <FrontAxle maxSteering="0.5" wheelDiameter="0.65" trackWidth="1.6" positionX="2.8" positionZ="0.3"/>
          <RearAxle maxSteering="0.0" wheelDiameter="0.65" trackWidth="1.6" positionX="0.0" positionZ="0.3"/>
        </Axles>
        <Properties/>
      </Vehicle>
    </ScenarioObject>
    <ScenarioObject name="CutInCar">
      <Vehicle name="target_vehicle" vehicleCategory="car">
        <ParameterDeclarations/>
        <BoundingBox>
          <Center x="1.4" y="0.0" z="0.75"/>
          <Dimensions width="1.9" length="4.7" height="1.5"/>
        </BoundingBox>
        <Performance maxSpeed="60" maxAcceleration="6" maxDeceleration="10"/>
        <Axles>
          <FrontAxle maxSteering="0.5" wheelDiameter="0.65" trackWidth="1.6" positionX="2.8" positionZ="0.3"/>
          <RearAxle maxSteering="0.0" wheelDiameter="0.65" trackWidth="1.6" positionX="0.0" positionZ="0.3"/>
        </Axles>
        <Properties/>
      </Vehicle>
    </ScenarioObject>
  </Entities>
  <Storyboard>
    <Init>
      <Actions>
        <Private entityRef="Ego">
          <PrivateAction>
            <TeleportAction>
              <Position><LanePosition roadId="1" laneId="-2" offset="0" s="50"/></Position>
            </TeleportAction>
          </PrivateAction>
          <PrivateAction>
            <LongitudinalAction>
              <SpeedAction>
                <SpeedActionDynamics dynamicsShape="step" value="0" dynamicsDimension="time"/>
                <SpeedActionTarget><AbsoluteTargetSpeed value="${$EgoSpeed}"/></SpeedActionTarget>
              </SpeedAction>
            </LongitudinalAction>
          </PrivateAction>
        </Private>
        <Private entityRef="CutInCar">
          <PrivateAction>
            <TeleportAction>
              <Position><LanePosition roadId="1" laneId="-3" offset="0" s="${50 + $CutInDistance}"/></Position>
            </TeleportAction>
          </PrivateAction>
          <PrivateAction>
            <LongitudinalAction>
              <SpeedAction>
                <SpeedActionDynamics dynamicsShape="step" value="0" dynamicsDimension="time"/>
                <SpeedActionTarget><AbsoluteTargetSpeed value="${$CutInSpeed}"/></SpeedActionTarget>
              </SpeedAction>
            </LongitudinalAction>
          </PrivateAction>
        </Private>
      </Actions>
    </Init>
    <Story name="CutInStory">
      <Act name="CutInAct">
        <ManeuverGroup maximumExecutionCount="1" name="CutInGroup">
          <Actors selectTriggeringEntities="false">
            <EntityRef entityRef="CutInCar"/>
          </Actors>
          <Maneuver name="CutInManeuver">
            <Event name="LaneChangeEvent" priority="overwrite">
              <Action name="LaneChange">
                <PrivateAction>
                  <LateralAction>
                    <LaneChangeAction>
                      <LaneChangeActionDynamics dynamicsShape="sinusoidal" value="3.0" dynamicsDimension="time"/>
                      <LaneChangeTarget><AbsoluteTargetLane value="-2"/></LaneChangeTarget>
                    </LaneChangeAction>
                  </LateralAction>
                </PrivateAction>
              </Action>
              <StartTrigger>
                <ConditionGroup>
                  <Condition name="TimeTrigger" delay="0" conditionEdge="rising">
                    <ByValueCondition>
                      <SimulationTimeCondition value="2.0" rule="greaterThan"/>
                    </ByValueCondition>
                  </Condition>
                </ConditionGroup>
              </StartTrigger>
            </Event>
          </Maneuver>
        </ManeuverGroup>
        <StartTrigger>
          <ConditionGroup>
            <Condition name="ActStart" delay="0" conditionEdge="rising">
              <ByValueCondition><SimulationTimeCondition value="0" rule="greaterThan"/></ByValueCondition>
            </Condition>
          </ConditionGroup>
        </StartTrigger>
      </Act>
    </Story>
    <StopTrigger>
      <ConditionGroup>
        <Condition name="EndTime" delay="0" conditionEdge="rising">
          <ByValueCondition><SimulationTimeCondition value="20.0" rule="greaterThan"/></ByValueCondition>
        </Condition>
      </ConditionGroup>
    </StopTrigger>
  </Storyboard>
</OpenSCENARIO>
```

[Unverified] Parameter expression syntax (`${...}`) and attribute details vary between OpenSCENARIO 1.x minor revisions and simulator implementations; validate against the target simulator's supported version.

### Scenario Sources and Generation Methods

```mermaid
flowchart TD
    A[Scenario Sources] --> B[Real-World Data]
    A --> C[Knowledge / Standards]
    A --> D[Synthetic Generation]
    B --> B1[Fleet & naturalistic driving logs]
    B --> B2[Crash databases: NHTSA CIREN, GIDAS, CISS]
    B --> B3[Disengagement and near-miss events]
    C --> C1[Regulations: UN R157 ALKS, Euro NCAP, NHTSA]
    C --> C2[Ontologies and taxonomies: ODD, BSI PAS 1883]
    C --> C3[Expert-defined hazard analysis: HARA, STPA, SOTIF]
    D --> D1[Parametric sweeps / combinatorial testing]
    D --> D2[Search-based: genetic algorithms, Bayesian optimization]
    D --> D3[Adversarial / RL-based agent generation]
    D --> D4[Generative models and LLM-assisted authoring]
    B1 --> E[Scenario Extraction & Parameterization]
    B2 --> E
    B3 --> E
    C1 --> F[Functional Scenarios]
    C2 --> F
    C3 --> F
    D1 --> G[Concrete Scenarios]
    D2 --> G
    D3 --> G
    D4 --> G
    E --> H[Scenario Library]
    F --> H
    G --> H
```

#### Data-Driven Extraction

Segment logged drives into scenario instances by detecting maneuvers (cut-in, hard brake, unprotected turn) via rule-based or learned classifiers, then fit parameter distributions (relative speed, time-to-collision at trigger, gaps) to form logical scenarios whose priors reflect real exposure.

#### Knowledge-Based Generation

Derive scenarios from regulations, test protocols, and hazard analyses. Examples: Euro NCAP AEB tests, UN R157 lane-keeping/ALKS scenarios (cut-in, cut-out, deceleration), and SOTIF triggering-condition analysis.

#### Search-Based and Adversarial Testing

Treat the scenario parameter space as a search space and a criticality metric as the objective. For a logical scenario with parameter vector $\theta \in \Theta$ and simulated outcome function $\rho(\theta)$ (e.g., minimum signed safety margin, where negative means violation):

$$\theta^{*} = \arg\min_{\theta \in \Theta} \; \rho(\theta)$$

Common optimizers include genetic algorithms, Bayesian optimization, and reinforcement-learning-trained adversarial agents. Search finds failures efficiently but yields scenarios that may be unrealistically extreme, so realism filters and likelihood weighting are needed.

#### Importance Sampling for Rare-Event Estimation

To estimate failure probability $P_f = \mathbb{E}_{p}[\mathbf{1}\{\rho(\theta) < 0\}]$ under the naturalistic distribution $p$, sample from a proposal $q$ that over-weights risky regions and reweight:

$$\hat{P}_f = \frac{1}{N}\sum_{i=1}^{N} \mathbf{1}\{\rho(\theta_i) < 0\}\,\frac{p(\theta_i)}{q(\theta_i)}, \quad \theta_i \sim q$$

This recovers unbiased estimates of real-world failure rates with far fewer simulations than crude Monte Carlo, provided $q$ has support wherever $p \cdot \mathbf{1}\{\text{failure}\} > 0$.

#### Combinatorial and Coverage-Driven Generation

Use covering arrays (t-way combinatorial testing) across scenario dimensions (road type, weather, actor types, maneuvers) to guarantee that all $t$-wise combinations appear at least once with far fewer cases than exhaustive enumeration.

### Operational Design Domain and Coverage

An **Operational Design Domain (ODD)** specifies the conditions under which an automated system is designed to operate: road types, speed range, weather, lighting, geography, and traffic conditions. Scenario libraries are organized and audited against the ODD.

**Coverage dimensions**

- **ODD coverage**: fraction of ODD attribute combinations exercised.
- **Scenario-class coverage**: functional scenario categories (following, cut-in, junction crossing, pedestrian crossing, emergency vehicle, construction zone).
- **Parameter-space coverage**: how densely logical scenario parameter ranges are sampled, including boundary regions.
- **Requirements coverage**: traceability from safety requirements to scenarios that verify them.
- **Behavioral coverage**: diversity of actor interactions, including non-compliant road users.

### Criticality Metrics and Pass/Fail Criteria

**Time-to-Collision (TTC)** for a following configuration with gap $s$ and closing speed $\Delta v = v_{ego} - v_{lead}$:

$$TTC = \frac{s}{\Delta v}, \quad \Delta v > 0$$

**Responsibility-Sensitive Safety (RSS)** defines a minimum safe longitudinal following distance assuming the lead vehicle brakes at up to $a_{\max,brake}$ and the ego responds after $\rho$ seconds with acceleration up to $a_{\max,accel}$ then braking at least $a_{\min,brake}$:

$$d_{\min} = \left[ v_r\rho + \tfrac{1}{2}a_{\max,accel}\rho^2 + \frac{(v_r + \rho\, a_{\max,accel})^2}{2 a_{\min,brake}} - \frac{v_f^2}{2 a_{\max,brake}} \right]_+$$

where $v_r$ is the rear (ego) vehicle speed, $v_f$ the front vehicle speed, and $[\cdot]_+$ clips at zero.

| Category | Metrics |
| --- | --- |
| Safety | Collision (binary), minimum TTC, post-encroachment time (PET), minimum distance, RSS violation, required deceleration |
| Comfort | Peak/RMS longitudinal and lateral acceleration, jerk |
| Rule compliance | Traffic-rule violations, speed-limit adherence, stop-line compliance (often formalized in temporal logic) |
| Progress | Route completion, time-to-goal, average speed |
| Perception | Detection recall/precision, tracking error, localization error |
| Prediction | Average/final displacement error (ADE/FDE), miss rate |
| Planning | Trajectory feasibility, cost, plan stability |

**Formal oracles** can express requirements in Signal Temporal Logic (STL), yielding a quantitative robustness value $\rho$. For example, "always maintain a gap of at least $d_{\min}$ while moving":

$$\varphi = \mathbf{G}_{[0,T]}\big(\text{gap}(t) \ge d_{\min}\big)$$

with robustness $\rho(\varphi) = \min_{t \in [0,T]} \big(\text{gap}(t) - d_{\min}\big)$; positive robustness means satisfaction with margin, negative means violation.

### Closed-Loop vs Open-Loop and Reactive Agents

| Mode | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Open-loop replay | Feed recorded sensor data to the stack; compare outputs to logs | Real sensor data, cheap | Ego actions do not affect the world; compounding error is invisible |
| Log replay, closed-loop ego | Replay recorded actors, ego drives freely | Real actor motion, tests ego control | Non-reactive actors can collide unrealistically or ignore ego |
| Closed-loop with reactive agents | Actors respond to ego via rule-based or learned models | Tests interaction and negotiation | Agent realism is a modeling burden and a validity threat |
| Fully synthetic | Generated scenes and behaviors | Unlimited coverage | Largest sim-to-real gap |

### Worked Example: CARLA Scenario Runner Harness

The following Python example spawns an ego vehicle and a cut-in actor in CARLA, runs synchronous stepping, and computes minimum TTC. It assumes CARLA 0.9.x with a running server and the `carla` Python package.

**Example**

```python
import math
import carla

def compute_ttc(ego, other):
    """Longitudinal TTC using relative position projected on ego heading."""
    e_t, o_t = ego.get_transform(), other.get_transform()
    e_v, o_v = ego.get_velocity(), other.get_velocity()
    fwd = e_t.get_forward_vector()
    dx, dy = o_t.location.x - e_t.location.x, o_t.location.y - e_t.location.y
    gap = dx * fwd.x + dy * fwd.y                       # signed longitudinal gap
    dvx, dvy = e_v.x - o_v.x, e_v.y - o_v.y
    closing = dvx * fwd.x + dvy * fwd.y                 # ego speed minus other, along heading
    if gap > 0 and closing > 0.1:
        return gap / closing
    return math.inf

def run_scenario(cut_in_gap=20.0, cut_in_speed=20.0, ego_speed=25.0, duration_s=20.0):
    client = carla.Client("localhost", 2000)
    client.set_timeout(20.0)
    world = client.load_world("Town04")

    settings = world.get_settings()
    settings.synchronous_mode = True
    settings.fixed_delta_seconds = 0.05                 # 20 Hz deterministic stepping
    world.apply_settings(settings)

    bp_lib = world.get_blueprint_library()
    ego_bp = bp_lib.find("vehicle.tesla.model3")
    tgt_bp = bp_lib.find("vehicle.audi.tt")

    spawn_points = world.get_map().get_spawn_points()
    ego_tf = spawn_points[0]
    fwd = ego_tf.get_forward_vector()
    right = ego_tf.get_right_vector()
    tgt_tf = carla.Transform(
        carla.Location(
            x=ego_tf.location.x + fwd.x * cut_in_gap + right.x * 3.5,
            y=ego_tf.location.y + fwd.y * cut_in_gap + right.y * 3.5,
            z=ego_tf.location.z + 0.5,
        ),
        ego_tf.rotation,
    )

    ego = world.spawn_actor(ego_bp, ego_tf)
    tgt = world.spawn_actor(tgt_bp, tgt_tf)

    actors = [ego, tgt]
    min_ttc, collided = math.inf, False

    col_sensor = world.spawn_actor(
        bp_lib.find("sensor.other.collision"), carla.Transform(), attach_to=ego
    )
    def on_collision(_event):
        nonlocal collided
        collided = True
    col_sensor.listen(on_collision)
    actors.append(col_sensor)

    try:
        steps = int(duration_s / settings.fixed_delta_seconds)
        for step in range(steps):
            t = step * settings.fixed_delta_seconds

            # Simple scripted ego: hold speed with the stack under test normally plugged in here.
            ego.set_target_velocity(carla.Vector3D(fwd.x * ego_speed, fwd.y * ego_speed, 0))

            # Scripted target: maintain speed, apply lateral shift toward ego lane after t = 2 s.
            lateral = -right.x * 1.2 if t > 2.0 else 0.0
            lateral_y = -right.y * 1.2 if t > 2.0 else 0.0
            tgt.set_target_velocity(
                carla.Vector3D(fwd.x * cut_in_speed + lateral, fwd.y * cut_in_speed + lateral_y, 0)
            )

            world.tick()
            min_ttc = min(min_ttc, compute_ttc(ego, tgt))
            if collided:
                break
    finally:
        for a in reversed(actors):
            a.destroy()
        settings.synchronous_mode = False
        world.apply_settings(settings)

    return {"collision": collided, "min_ttc_s": min_ttc,
            "params": {"gap": cut_in_gap, "v_cut": cut_in_speed, "v_ego": ego_speed}}

if __name__ == "__main__":
    print(run_scenario())
```

**Key Points**

- Synchronous mode with a fixed timestep gives deterministic, reproducible stepping (subject to simulator and hardware determinism guarantees; [Unverified] bit-exact reproducibility across GPUs and driver versions is not guaranteed).
- In practice the scripted ego is replaced by the AV stack connected through a bridge (e.g., ROS 2), and scripted actors by ScenarioRunner or OpenSCENARIO execution.
- Behavior of CARLA API calls varies by version; verify against the installed release's documentation.

### Worked Example: Parametric Sweep and Failure Search

```python
import itertools
import numpy as np

def evaluate(theta):
    """theta = (gap_m, lead_decel_mps2, ego_speed_mps). Returns robustness (min gap margin)."""
    gap, decel, v_ego = theta
    result = run_scenario(cut_in_gap=gap, cut_in_speed=v_ego - 5.0, ego_speed=v_ego)
    return -1.0 if result["collision"] else result["min_ttc_s"] - 1.5   # margin vs 1.5 s TTC threshold

# 1) Grid sweep over the logical scenario
gaps = np.linspace(10, 60, 6)
decels = np.linspace(2, 9, 5)
speeds = np.linspace(15, 33, 4)
grid = list(itertools.product(gaps, decels, speeds))
scores = [(theta, evaluate(theta)) for theta in grid]
failures = [(t, s) for t, s in scores if s < 0]
print(f"{len(failures)} / {len(grid)} concrete scenarios violated the criterion")

# 2) Refine near the boundary with Bayesian optimization (e.g., scikit-optimize)
from skopt import gp_minimize
res = gp_minimize(
    lambda x: evaluate(tuple(x)),
    dimensions=[(10.0, 60.0), (2.0, 9.0), (15.0, 33.0)],
    n_calls=40, random_state=0,
)
print("Most critical parameters found:", res.x, "robustness:", res.fun)
```

**Output** (illustrative shape only)

```plaintext
N / 120 concrete scenarios violated the criterion
Most critical parameters found: [gap, decel, v_ego] robustness: <negative or near-zero value>
```

Each evaluation should be run over multiple seeds when stochastic elements (sensor noise, agent behavior) are present, and failing scenarios exported back into the library as regression tests.

### Scenario Library Design

#### Metadata Schema (Example)

```json
{
  "scenario_id": "hwy-cutin-0007",
  "version": "1.3.0",
  "functional_class": "cut_in",
  "abstraction": "logical",
  "odd": {
    "road_type": "motorway",
    "speed_range_kph": [80, 130],
    "weather": ["clear", "rain"],
    "lighting": ["day", "dusk"]
  },
  "parameters": {
    "cut_in_gap_m": {"dist": "uniform", "min": 10, "max": 60},
    "cut_in_speed_delta_mps": {"dist": "normal", "mu": -4.0, "sigma": 1.5},
    "ego_speed_mps": {"dist": "uniform", "min": 20, "max": 35}
  },
  "assets": {"map": "highway_3lane.xodr", "scenario_file": "cutin.xosc"},
  "criteria": [
    {"metric": "collision", "op": "==", "value": false},
    {"metric": "min_ttc_s", "op": ">=", "value": 1.5}
  ],
  "provenance": {"source": "fleet_log_extraction", "log_ids": ["..."], "created": "2026-09-01"},
  "tags": ["UN-R157", "regression", "safety-critical"],
  "exposure_weight": 0.0031
}
```

#### Library Engineering Practices

- **Versioning**: semantic versions for scenarios, maps, and asset bundles; pin the library version in each test report.
- **Provenance and traceability**: link each scenario to its source (log, regulation, hazard analysis) and to the requirements it verifies.
- **Deduplication and clustering**: cluster concrete scenarios by trajectory or feature embeddings to remove redundancy and preserve diversity.
- **Exposure weighting**: attach real-world frequency estimates so aggregate metrics can be weighted toward realistic operation rather than uniformly over synthetic edge cases.
- **Regression tiers**: a small fast smoke suite on every commit, a broader suite nightly, and an exhaustive suite before release.
- **Storage and query**: index by ODD attributes, functional class, criticality, and tags; support faceted search.

### Public Datasets, Benchmarks, and Scenario Collections

| Resource | Content / Purpose |
| --- | --- |
| CARLA Leaderboard and ScenarioRunner | Pre-defined NHTSA pre-crash typology scenarios and routes for closed-loop evaluation |
| nuPlan | Large-scale real-world planning benchmark with closed-loop evaluation on logs |
| Waymo Open Motion Dataset / Waymax | Motion forecasting data and a JAX-based data-driven simulator |
| nuScenes / Argoverse 2 | Perception and forecasting datasets with map data, often used as scenario sources |
| highD / inD / rounD / exiD | Drone-recorded naturalistic trajectory datasets (highways, intersections, roundabouts) for logical-scenario parameter fitting |
| CommonRoad | Scenario and benchmark collection with a formal scenario/solution format and a validity/cost-checking toolchain |
| NHTSA pre-crash scenario typology | Crash-based functional scenario taxonomy |
| PEGASUS / SET Level / ENABLE-S3 (projects) | Methodology and scenario-based validation frameworks from European research programs |

[Unverified] Dataset licenses and versions change; verify terms of use before incorporating into commercial pipelines.

### CI/CD Integration for Simulation-Based Testing

```mermaid
flowchart LR
    A[Commit / PR] --> B[Build AV stack container]
    B --> C[Smoke scenarios: N=50, minutes]
    C -->|pass| D[Nightly regression: N=10^4, parallel on cluster]
    C -->|fail| X[Block merge + report]
    D --> E[Metrics aggregation & statistical comparison vs baseline]
    E -->|regression detected| X
    E -->|no regression| F[Release candidate: full library + search-based falsification]
    F --> G[Safety case evidence: coverage + KPI report]
    D --> H[New failures triaged into library]
    F --> H
```

**Practices**

- Containerize the simulator and the stack for reproducibility; parallelize scenarios across a cluster with one simulator instance per GPU or per core group.
- Compare against a baseline using statistical tests over many scenarios rather than single-run pass/fail to avoid flaky-gate noise.
- Record seeds, versions, configuration, and full logs for every run to enable replay and debugging.
- Automatically convert real-world disengagements and simulation failures into new library scenarios (closing the loop between road testing and simulation).

### Validity of the Simulation Itself

Simulation evidence supports a safety case only if the simulator is itself credible. Relevant frameworks include ISO 34502 (scenario-based safety evaluation), ISO 21448 (SOTIF), ISO 26262 (functional safety), UL 4600 (safety case for autonomous products), and ISO/PAS 8800 (AI in road vehicles) [Unverified: confirm current edition and scope].

**Simulator credibility assessment**

- **Model validation**: compare simulated vehicle dynamics and sensor outputs against measured proving-ground data for a set of reference maneuvers.
- **Statistical validation**: compare distributions of KPIs from simulation and matched real tests (e.g., two-sample tests such as Kolmogorov-Smirnov) rather than single-trajectory matching.
- **Sensitivity analysis**: identify which simulator parameters (friction, sensor noise, actor reaction time) most influence outcomes, and bound the associated uncertainty.
- **Tool qualification**: document intended use, known limitations, and validation evidence for the simulator as a tool in the safety process.
- **Uncertainty propagation**: treat simulator-model error as an epistemic uncertainty term when converting simulated failure rates into claims about real-world risk.

### Common Pitfalls

- **Overfitting to the library**: tuning the stack to pass a fixed scenario set without generalization; mitigate with held-out scenarios and randomized regeneration.
- **Unrealistic adversaries**: search or adversarial generation producing physically or behaviorally implausible scenarios that waste triage effort.
- **Non-reactive actors**: replayed agents ignoring ego behavior, producing false collisions or masking real interaction failures.
- **Coverage illusions**: large scenario counts with low diversity, or high ODD coverage on attributes that do not affect behavior.
- **Sim-to-real perception gap**: trusting perception results from insufficiently realistic sensor models.
- **Nondeterminism**: unseeded randomness, thread scheduling, or GPU nondeterminism producing irreproducible failures.
- **Map and asset mismatch**: differences between the simulation map and the stack's HD map causing localization artifacts.
- **Ignoring timing**: lockstep simulation hides latency effects that appear on real-time hardware; validate with HIL and real-time modes.

**Conclusion**

AV simulation environments provide the execution substrate, and scenario libraries provide the test content, for scalable verification and validation of automated driving systems. Effective practice combines standardized scenario formats (OpenDRIVE/OpenSCENARIO), multi-source scenario generation (real logs, regulations, search-based and importance-sampled synthesis), quantitative criticality metrics with formal oracles, coverage measured against the ODD, and rigorous validation of the simulator itself. Results and tool behavior vary by simulator version, model fidelity, and configuration.

**Related Topics**

- OpenSCENARIO 2.x DSL authoring and constraint-based scenario composition
- Neural scene reconstruction (NeRF / Gaussian splatting) for sensor simulation
- Learned reactive traffic agents and behavior models
- Importance sampling and rare-event simulation for safety validation
- Formal verification and STL falsification tools (e.g., S-TaLiRo, Breach)
- ISO 34502, ISO 21448 (SOTIF), and UL 4600 safety-case construction
- HIL rig design and real-time co-simulation (FMI/FMU)
- Drone and UAV simulation (PX4/ArduPilot SITL, Gazebo, AirSim forks)
- Mobile robot and AMR simulation (Isaac Sim, Gazebo, Webots)
- Operational Design Domain specification (BSI PAS 1883, ISO 34503)
- Scenario mining with vector databases and embedding-based retrieval
- ROS 2 integration for AV stack simulation bridges