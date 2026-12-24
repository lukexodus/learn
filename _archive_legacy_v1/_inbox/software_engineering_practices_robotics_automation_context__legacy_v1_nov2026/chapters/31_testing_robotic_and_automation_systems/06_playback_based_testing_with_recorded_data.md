## Playback Based Testing with Recorded Data


### Overview

Playback based testing (also called replay testing, log-replay testing, or record-and-replay testing) validates robotic and automation software by feeding it previously recorded sensor, state, and command data instead of live hardware or a physics simulator. The system under test (SUT) consumes the recorded stream as if it were live, and its outputs are checked against an oracle: a golden recording, numeric tolerances, invariants, or metrics.

**Key Points**

- Replay converts field failures and nominal runs into repeatable, automatable regression tests.
- Replay is **open-loop**: the SUT's outputs cannot influence the recorded inputs. It validates perception, estimation, filtering, parsing, and planning-on-fixed-scenes. It cannot validate closed-loop control behavior on its own.
- Determinism is the central engineering problem. Time handling, scheduling, message ordering, and random seeds decide whether replay results are trustworthy.
- Recorded datasets are assets and need versioning, metadata, and curation like source code.

### Where Playback Testing Fits

| Test level | Input source | Closed loop | Hardware needed | Typical use |
| --- | --- | --- | --- | --- |
| Unit test | Hand-built fixtures | No | No | Pure algorithms, math, parsers |
| **Playback test** | Recorded real data | **No** | No | Regression, perception/estimation quality, edge-case reproduction |
| Simulation test | Synthetic physics/sensor models | Yes | No | Control, planning, behavior under actuation |
| Hardware-in-the-loop | Real devices plus simulated world | Partial | Yes | Timing, drivers, actuator integration |
| Field test | Real world | Yes | Yes | Final validation |

### Core Concepts

- **Recording (bag/log):** A time-indexed, append-only container of serialized messages with per-topic metadata (name, type, QoS, serialization format).
- **Two timestamps per message:** The **log (receive) time** is when the recorder stored the message. The **header/source time** (`header.stamp`) is when the sensor says the measurement was taken. Algorithms like sensor fusion and TF lookups depend on the header time. The player schedules publication by the log time.
- **Sim time vs wall time:** During replay, nodes should read a clock driven by the recording (`/clock`) rather than the machine's wall clock. Otherwise, header stamps from the past will fail time-window checks, TF lookups, and message filters.
- **Oracle:** The mechanism that decides pass/fail (golden files, thresholds, invariants, differential comparison against a reference build).
- **SUT boundary:** The set of nodes or functions replaced by recorded data (upstream) versus those under test.

### Recording Formats and Tooling

| Ecosystem | Format / tool | Notes |
| --- | --- | --- |
| ROS 1 | `.bag` via `rosbag` | Legacy; replayed with `rosbag play --clock` |
| ROS 2 | `rosbag2` with storage plugins (SQLite3, MCAP) | Default storage plugin varies by distribution; set `--storage` explicitly |
| Cross-framework | MCAP (container format) | Indexed, supports compression and multiple schema encodings; readable by Foxglove and other tools |
| PX4 | ULog | Used with PX4's EKF replay tooling |
| Apollo | `cyber_recorder` | Framework-native recorder |
| Custom | Protobuf/Parquet/JSON-lines logs | Requires a custom player and a clock abstraction |

Behavior, flags, and defaults vary by distribution and `rosbag2` version. Verify with `ros2 bag record --help` and `ros2 bag play --help` on the target distribution.

### Recording Strategy

A recording is only useful for testing if it captured everything the SUT needs to reproduce its behavior.

**What to record**

- All SUT input topics (raw sensors, odometry, commands from upstream).
- `/tf_static` and `/tf`. `/tf_static` is published with transient-local durability, so the recorder must capture it, and the player must republish it with matching QoS.
- `/clock`, if the recording was made in simulation or with sim time.
- SUT **outputs** as a separate reference set. Store them so they can be compared later, but keep them out of the replay input set (see Pitfalls).
- Parameters and configuration (YAML files, calibration, map files), plus the software version (git SHA, container image digest).
- Diagnostics and state topics that help explain failures (`/diagnostics`, `/rosout`).

**Example**

```bash
# Record inputs and outputs, split into manageable files, compress with zstd
ros2 bag record \
  --storage mcap \
  --output run_2026_10_05_dock_approach \
  --max-bag-duration 300 \
  --compression-mode file --compression-format zstd \
  /scan /odom /imu/data /camera/image_raw/compressed /tf /tf_static \
  /cmd_vel /localization/pose
```

```bash
# Inspect what was captured
ros2 bag info run_2026_10_05_dock_approach
```

**Recording QoS caveat:** If a publisher uses a QoS profile (for example transient-local or best-effort) that the recorder cannot match, messages may be missed. The `--qos-profile-overrides-path` option lets you force profiles per topic.

### Replay Mechanics

```bash
# Replay inputs only, publish /clock, run at real-time rate
ros2 bag play run_2026_10_05_dock_approach \
  --clock \
  --rate 1.0 \
  --topics /scan /odom /imu/data /tf /tf_static

# Start the SUT using the replayed clock
ros2 run my_pkg localizer --ros-args -p use_sim_time:=true
```

Common `ros2 bag play` options (availability varies by version):

| Option | Purpose |
| --- | --- |
| `--clock [hz]` | Publish `/clock` derived from message timestamps |
| `-r, --rate` | Playback speed multiplier |
| `-l, --loop` | Loop playback (causes backward time jumps; see Pitfalls) |
| `--start-offset` | Skip the first N seconds |
| `-p, --start-paused` | Start paused so subscribers can connect first |
| `--topics` | Restrict replay to a topic whitelist |
| `--remap` | Rename topics at replay (e.g., `/scan:=/scan_replay`) |
| `--qos-profile-overrides-path` | Override recorded QoS profiles |
| `--read-ahead-queue-size` | Reader buffering depth |

**Timing model.** For replay rate $r$, a message with recorded log time $t_m$ is scheduled at wall time

$$t_{wall}(m) = t_{wall,0} + \frac{t_m - t_{m,0}}{r}$$

where $t_{m,0}$ is the first message's recorded time and $t_{wall,0}$ is the wall time at which playback started. At $r > 1$, the SUT must process data faster than real time. If it cannot, queues overflow and the test measures backpressure, not correctness. [Inference] For reproducible functional tests, $r \le 1$ is usually safer unless the SUT is verified to keep up.

### Test Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" font-family="monospace" font-size="12">
<title>Playback Test Pipeline (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-weight="bold">Playback Test Pipeline (svg_diagram)</text>
<rect x="10" y="60" width="120" height="60" fill="#e8f0fe" stroke="#333" />
<text x="70" y="86" text-anchor="middle">Recorded Bag</text>
<text x="70" y="104" text-anchor="middle">(MCAP/SQLite3)</text>
<rect x="170" y="60" width="120" height="60" fill="#fff4e5" stroke="#333" />
<text x="230" y="86" text-anchor="middle">Player</text>
<text x="230" y="104" text-anchor="middle">(/clock + topics)</text>
<rect x="330" y="60" width="130" height="60" fill="#e6f4ea" stroke="#333" />
<text x="395" y="86" text-anchor="middle">System Under Test</text>
<text x="395" y="104" text-anchor="middle">(use_sim_time)</text>
<rect x="500" y="60" width="120" height="60" fill="#fff4e5" stroke="#333" />
<text x="560" y="86" text-anchor="middle">Output</text>
<text x="560" y="104" text-anchor="middle">Recorder</text>
<rect x="660" y="60" width="110" height="60" fill="#fce8e6" stroke="#333" />
<text x="715" y="86" text-anchor="middle">Comparator</text>
<text x="715" y="104" text-anchor="middle">(Oracle)</text>
<rect x="800" y="60" width="90" height="60" fill="#f3e8fd" stroke="#333" />
<text x="845" y="95" text-anchor="middle">Verdict</text>
<line x1="130" y1="90" x2="170" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="290" y1="90" x2="330" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="460" y1="90" x2="500" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="620" y1="90" x2="660" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="770" y1="90" x2="800" y2="90" stroke="#333" marker-end="url(#arr)" />
<rect x="640" y="170" width="150" height="55" fill="#e8f0fe" stroke="#333" />
<text x="715" y="193" text-anchor="middle">Golden outputs,</text>
<text x="715" y="211" text-anchor="middle">thresholds, invariants</text>
<line x1="715" y1="170" x2="715" y2="120" stroke="#333" marker-end="url(#arr)" />
</svg>

### Determinism

An ideal playback test satisfies: for fixed input recording $x$, fixed parameters $\theta$, and fixed random seed $s$, outputs $y = f(x, \theta, s)$ are identical across runs (exactly, or within a stated tolerance).

$$\forall\, \text{runs } i,j:\quad \lVert y_i - y_j \rVert \le \varepsilon$$

**Sources of nondeterminism**

| Source | Mitigation |
| --- | --- |
| Wall-clock reads inside nodes | Use the ROS clock (`node.get_clock()`); never `time.time()` or `std::chrono::system_clock` in logic |
| Multi-threaded executors, callback ordering | Use a single-threaded executor for tests, or design logic to be order-independent |
| DDS delivery timing, drops under load | Lockstep replay (below), reliable QoS, reduced rate |
| Unseeded RNG (particle filters, RANSAC) | Expose a `seed` parameter and set it in tests |
| GPU/parallel floating-point reduction order | Compare with tolerances; [Inference] bit-exact equality is unrealistic on GPUs |
| Concurrent processes sharing CPU | Pin CPUs, constrain container resources, or run at $r < 1$ |
| Time jumps from looping | Avoid `--loop` in assertions |

**Flaky test arithmetic.** If a flaky failure appears with probability $p$ per run, the probability that at least one of $N$ repeated runs exposes it is

$$P_{detect} = 1 - (1 - p)^N$$

For $p = 0.05$ and $N = 20$, $P_{detect} \approx 0.64$. Repeating a test is therefore a weak flakiness detector unless $N$ is large.

### Replay Strategies

#### 1. Real-time replay with sim clock (system-level)

The player publishes messages and `/clock` at recorded timing. This exercises the whole node graph, including middleware, serialization, and callbacks. It is the most realistic strategy but the least deterministic.

#### 2. Lockstep (acknowledged) replay

The harness publishes one message (or one time slice), waits until the SUT has produced the expected response or acknowledged consumption, then advances the clock. This trades speed for determinism and is not tied to wall-clock timing.

```mermaid
sequenceDiagram
    participant H as Test Harness
    participant C as /clock
    participant S as SUT
    participant R as Output Capture
    loop for each message m in bag
        H->>C: publish t_m
        H->>S: publish input m
        S->>R: publish output y_m
        R-->>H: output received (or timeout)
    end
    H->>H: compare outputs to oracle
```

Recent `ros2 bag play` versions offer options for waiting on acknowledgements; support depends on version and QoS, so verify before relying on it. A custom harness built on `rosbag2_py` (publishing messages itself) gives full control.

#### 3. In-process (offline) replay

Read the bag directly in a test and call the algorithm's core function without ROS middleware. This is the fastest and most deterministic approach and suits unit-scale regression tests. It requires separating business logic from the ROS node wrapper (a ports-and-adapters design).

#### Strategy comparison

| Strategy | Speed | Determinism | Covers middleware/QoS | Best for |
| --- | --- | --- | --- | --- |
| Real-time with sim clock | Slow ($r \approx 1$) | Low–medium | Yes | Integration, latency, drops |
| Lockstep | Medium | High | Partially | Pipeline regression |
| In-process offline | Fast | Highest | No | Algorithm regression, metrics |

### Example: In-Process Replay with pytest

**Example**

```python
# tests/test_obstacle_detector_replay.py
import json
import math
from pathlib import Path

import pytest
import rosbag2_py
from rclpy.serialization import deserialize_message
from rosidl_runtime_py.utilities import get_message

from my_pkg.obstacle_detector import ObstacleDetector  # pure-Python core, no rclpy node

DATA = Path(__file__).parent / "data"
BAG = DATA / "corridor_nominal"
GOLDEN = DATA / "corridor_nominal.golden.json"


def read_messages(bag_path, topics, storage_id="mcap"):
    storage_options = rosbag2_py.StorageOptions(uri=str(bag_path), storage_id=storage_id)
    converter_options = rosbag2_py.ConverterOptions(
        input_serialization_format="cdr", output_serialization_format="cdr"
    )
    reader = rosbag2_py.SequentialReader()
    reader.open(storage_options, converter_options)
    reader.set_filter(rosbag2_py.StorageFilter(topics=topics))
    type_map = {t.name: t.type for t in reader.get_all_topics_and_types()}
    while reader.has_next():
        topic, raw, t_ns = reader.read_next()
        yield topic, deserialize_message(raw, get_message(type_map[topic])), t_ns


def run_detector():
    detector = ObstacleDetector(seed=1234, min_range=0.15, max_range=12.0)
    results = []
    for _, scan, t_ns in read_messages(BAG, ["/scan"]):
        results.append({"t_ns": t_ns, "nearest_m": detector.nearest_obstacle(scan)})
    return results


def test_outputs_match_golden():
    actual = run_detector()
    golden = json.loads(GOLDEN.read_text())
    assert len(actual) == len(golden)
    for a, g in zip(actual, golden):
        assert a["t_ns"] == g["t_ns"]
        assert math.isclose(a["nearest_m"], g["nearest_m"], abs_tol=1e-3)


def test_invariants_hold():
    last_t = -1
    for r in run_detector():
        assert r["t_ns"] > last_t, "timestamps must be strictly increasing"
        last_t = r["t_ns"]
        assert not math.isnan(r["nearest_m"])
        assert 0.0 <= r["nearest_m"] <= 12.0
```

**Output**

```text
tests/test_obstacle_detector_replay.py::test_outputs_match_golden PASSED
tests/test_obstacle_detector_replay.py::test_invariants_hold PASSED
============ 2 passed in 3.41s ============
```

### Example: System-Level Replay with launch_testing

**Example**

```python
# test/test_localizer_replay.py
import os
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import pytest
import rclpy
from geometry_msgs.msg import PoseStamped
from launch.actions import ExecuteProcess, TimerAction

BAG = os.path.join(os.path.dirname(__file__), "data", "corridor_nominal")


@pytest.mark.launch_test
def generate_test_description():
    sut = launch_ros.actions.Node(
        package="my_pkg", executable="localizer",
        parameters=[{"use_sim_time": True, "seed": 1234}],
    )
    # Input topics only; the recorded /localization/pose is excluded from replay
    player = ExecuteProcess(
        cmd=["ros2", "bag", "play", BAG, "--clock",
             "--topics", "/scan", "/odom", "/tf_static"],
        output="screen",
    )
    return (
        launch.LaunchDescription([
            sut,
            TimerAction(period=2.0, actions=[player]),  # let SUT and subscriber come up
            launch_testing.actions.ReadyToTest(),
        ]),
        {"player": player},
    )


class TestLocalizerReplay(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()
        cls.node = rclpy.create_node("replay_test_probe")
        cls.poses = []
        cls.node.create_subscription(
            PoseStamped, "/localization/pose", cls.poses.append, 10
        )

    @classmethod
    def tearDownClass(cls):
        cls.node.destroy_node()
        rclpy.shutdown()

    def test_pose_stream_produced(self, proc_info, player):
        deadline = time.time() + 120.0
        while time.time() < deadline and not self._player_done(proc_info, player):
            rclpy.spin_once(self.node, timeout_sec=0.1)
        for _ in range(20):  # drain trailing messages
            rclpy.spin_once(self.node, timeout_sec=0.05)
        self.assertGreater(len(self.poses), 100)
        self.assertTrue(all(p.header.frame_id == "map" for p in self.poses))

    @staticmethod
    def _player_done(proc_info, player):
        try:
            proc_info.assertWaitForShutdown(process=player, timeout=0.01)
            return True
        except AssertionError:
            return False


@launch_testing.post_shutdown_test()
class TestShutdown(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(
            proc_info, allowable_exit_codes=[0, -2, -15]  # SIGINT/SIGTERM from teardown
        )
```

Subscriber/publisher discovery is asynchronous, so the fixed delay is a heuristic. A more robust harness waits for a known subscriber count (`get_publishers_info_by_topic` / `count_subscribers`) before starting the player. Behavior of launch_testing helper APIs may vary by distribution.

### Oracles and Assertions

| Oracle type | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Golden comparison | Compare outputs to a stored reference | Catches any change | Brittle; must be re-baselined on intentional changes |
| Metric thresholds | Compute a quality metric and assert a bound | Robust to small numeric drift | Metric may not capture all failure modes |
| Invariants/properties | Check always-true conditions | Needs no reference outputs | May miss subtle regressions |
| Differential testing | Run two builds on the same bag and compare | Ideal for refactors | Needs a trusted baseline build |
| Ground-truth comparison | Compare to external truth (motion capture, surveyed map) | Measures real accuracy | Ground truth is costly to obtain |

**Common invariants for robotics data**

- Output timestamps are monotonic and within a bound of input timestamps.
- No `NaN`/`Inf` in numeric fields; covariance matrices are symmetric positive semi-definite.
- Frame IDs are as expected and TF chains resolve.
- Output rate stays within a band (e.g., $\pm 10\%$ of nominal).
- Safety-related outputs (e.g., stop commands) occur within a latency bound of triggering input.
- Quaternions are normalized: $\lVert q \rVert = 1 \pm \varepsilon$.

**Standard quality metrics**

Position RMSE against reference positions $p_i$ with estimates $\hat{p}_i$ over $N$ samples:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\lVert \hat{p}_i - p_i \rVert^2}$$

Latency for output $k$ derived from input $k$:

$$L_k = t^{out}_k - t^{in}_k$$

Assert on percentiles ($L_{50}$, $L_{95}$, $L_{99}$), not only the mean. Because the replay clock affects what $t$ means, compute latency from header stamps (event time) and separately from clock readings (processing time).

**Tolerances.** Use both absolute and relative tolerances, such as `math.isclose(a, b, rel_tol=1e-6, abs_tol=1e-9)` or `numpy.allclose`. Pick tolerances from the observed run-to-run spread of the SUT (e.g., a multiple of the standard deviation over repeated runs) rather than guessing.

### Dataset Curation and Management

**Slicing and filtering**

```bash
ros2 bag info big_run
ros2 bag convert -i big_run -o slice.yaml
```

```yaml
# slice.yaml (schema may vary by rosbag2 version)
output_bags:
  - uri: slice_dock_approach
    storage_id: mcap
    topics: [/scan, /odom, /tf, /tf_static]
```

Shorter slices make better tests. Keep each scenario to the minimal window that exhibits the behavior, plus a warm-up margin so filters can converge before the assertion window.

**Manifest per scenario.** Keep a sidecar file so datasets remain self-describing and auditable:

```yaml
# corridor_nominal.manifest.yaml
id: corridor_nominal
description: Straight corridor traverse, no dynamic obstacles
source: field_run_2026_09_30
duration_s: 94.2
topics: [/scan, /odom, /tf, /tf_static]
recorded_with:
  git_sha: 3f9c2ab
  distro: jazzy
  storage: mcap
tags: [nominal, lidar, indoor]
sha256: "<digest of the bag file>"
expected:
  golden: corridor_nominal.golden.json
  metrics: {position_rmse_m_max: 0.05, p95_latency_ms_max: 40}
```

**Storage and versioning**

- Do not commit large bags directly to a standard Git history. Use Git LFS, DVC, or an object store, and reference datasets by content hash.
- Verify checksums before each run to detect corruption or accidental replacement.
- Keep a retention policy: pin "gold" scenarios permanently and expire exploratory recordings.
- Review recordings for sensitive content (camera images with identifiable people, location traces, credentials in parameter dumps) before sharing or archiving, and anonymize where required.

**Schema evolution.** Recorded messages are serialized with the message definition that existed at record time. After interface changes (renamed or reordered fields, new fields), old bags may fail to deserialize or may deserialize with defaults. Store message definitions with the recording (MCAP stores schemas in-file), and write migration scripts or re-record when interfaces change.

### Scenario Catalog and Coverage

Organize recordings along dimensions that map to failure modes:

| Dimension | Example values |
| --- | --- |
| Environment | Indoor, outdoor, low light, glare, rain, reflective surfaces |
| Dynamics | Static scene, pedestrians, other robots, aggressive maneuvers |
| Sensor health | Nominal, dropout, noise burst, miscalibration, frozen output |
| System state | Cold start, relocalization, battery low, mode transitions |
| Timing | Nominal, jitter, bursty delivery, clock jump |
| Provenance | Planned test run, field incident, customer report |

Coverage can be tracked as the fraction of defined dimension combinations that have at least one scenario. [Inference] This is a proxy: it counts scenario classes, not code paths or input-space volume.

**Bug-to-test workflow.** When a field incident occurs: (1) preserve the recording, (2) slice it to the minimal reproducing window, (3) confirm the failure reproduces on the faulty build, (4) fix the code, (5) confirm the test passes, and (6) add the slice and its assertion to the permanent regression suite.

### Fault Injection into Recordings

Mutating a recording creates scenarios that are hard to capture in the field: dropouts, jitter, delays, duplicated messages, and frozen sensors.

**Example**

```python
# tools/mutate_bag.py -- drop a fraction of /scan messages deterministically
import random
import rosbag2_py


def mutate(src, dst, drop_topic="/scan", drop_prob=0.2, seed=42, storage_id="mcap"):
    rng = random.Random(seed)

    reader = rosbag2_py.SequentialReader()
    reader.open(
        rosbag2_py.StorageOptions(uri=src, storage_id=storage_id),
        rosbag2_py.ConverterOptions("cdr", "cdr"),
    )

    writer = rosbag2_py.SequentialWriter()
    writer.open(
        rosbag2_py.StorageOptions(uri=dst, storage_id=storage_id),
        rosbag2_py.ConverterOptions("cdr", "cdr"),
    )
    for topic_meta in reader.get_all_topics_and_types():
        writer.create_topic(topic_meta)  # reuse metadata object for version compatibility

    dropped = kept = 0
    while reader.has_next():
        topic, data, t_ns = reader.read_next()
        if topic == drop_topic and rng.random() < drop_prob:
            dropped += 1
            continue
        writer.write(topic, data, t_ns)
        kept += 1
    print(f"kept={kept} dropped={dropped}")


if __name__ == "__main__":
    mutate("data/corridor_nominal", "data/corridor_scan_dropout")
```

Useful mutations:

| Mutation | Simulates | Implementation |
| --- | --- | --- |
| Drop messages | Packet loss, driver stall | Skip writes with seeded probability |
| Delay/jitter | Network latency, bus contention | Shift log timestamp $t' = t + \delta$, $\delta \sim \mathcal{U}(0, \delta_{max})$ |
| Header skew | Unsynchronized clocks | Offset `header.stamp` only |
| Duplicate | Retransmission | Write the same payload twice |
| Reorder | Out-of-order delivery | Swap neighboring log times |
| Freeze | Stuck sensor | Repeat the last payload with new timestamps |
| Corrupt | Bit errors, invalid values | Deserialize, inject `NaN`/out-of-range, reserialize |

Seed all mutation randomness, record the seed in the output manifest, and keep the mutated bag derivable from the source plus the mutation script, so only the source needs long-term storage if desired.

### CI Integration

```yaml
# .github/workflows/replay-tests.yml (illustrative)
name: replay-tests
on: [pull_request]
jobs:
  replay:
    runs-on: ubuntu-latest
    container: ros:jazzy   # choose the distribution the project targets
    steps:
      - uses: actions/checkout@v4
      - name: Fetch datasets
        run: dvc pull data/replay   # or git lfs pull / object-store download
      - name: Verify checksums
        run: python tools/verify_manifests.py data/replay
      - name: Build
        run: colcon build --packages-up-to my_pkg
      - name: Replay tests
        run: |
          source install/setup.bash
          colcon test --packages-select my_pkg --event-handlers console_direct+
          colcon test-result --verbose
      - name: Upload artifacts
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: replay-outputs
          path: |
            build/my_pkg/test_results
            out/metrics.json
            out/output_bags
```

**CI practices**

- Split fast in-process tests (every commit) from slower system-level replay (on merge or nightly).
- Shard scenarios across parallel jobs; each scenario should be independent.
- Constrain CPU and memory per job so timing-sensitive checks are comparable between runs.
- Emit machine-readable metrics (JSON) on every run, and track trends to detect slow drift that threshold checks miss.
- Upload output bags and failure artifacts so a failing run can be inspected in a visualization tool without re-running.
- Quarantine confirmed flaky tests explicitly, with an owner and deadline, instead of retrying silently.

### Limitations and Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| **Open-loop limitation** | Planner/controller changes cannot be evaluated since the world does not react | Use simulation or HIL for closed-loop behavior; use replay for perception/estimation |
| **Recorded outputs replayed as inputs** | Duplicate publishers on the same topic, conflicting `/tf`, corrupted comparisons | Whitelist input topics with `--topics`; remap or exclude SUT output topics |
| **Missing `use_sim_time`** | TF lookup extrapolation errors, dropped messages from time-sync filters | Set `use_sim_time:=true` on every SUT node; pass `--clock` to the player |
| **Multiple `/clock` publishers** | Time jumping between sources | Ensure only the player (or only one source) publishes `/clock` |
| **Looping playback** | Backward time jumps reset filters and caches | Do not assert across loop boundaries; restart processes per iteration |
| **Late subscriber start** | Initial messages lost before the SUT is ready | Start the player paused, wait for discovery, or use lockstep |
| **QoS mismatch** | SUT receives nothing though the player is publishing | Apply `--qos-profile-overrides-path`; match reliability/durability |
| **Transient-local topics** | Missing `/tf_static` or map | Confirm the player republishes with transient-local durability and that late joiners receive it |
| **Overload at high rate** | Drops, growing latency, nondeterministic outputs | Reduce rate; verify queue depths; use lockstep |
| **Non-warmed filters** | Early-run errors dominate metrics | Exclude a warm-up window from assertions |
| **Dataset bias** | Tests pass but field behavior regresses | Keep adding field-incident scenarios; track scenario coverage |
| **Stale goldens** | Intentional improvement fails tests | Review diffs deliberately and re-baseline in a dedicated commit |
| **Schema drift** | Deserialization errors on old bags | Store schemas with data; migrate or re-record |

### Best-Practice Checklist

- Separate algorithm core from middleware wrapper so in-process replay is possible.
- Read time from the injected/ROS clock only; never from wall-clock APIs inside logic.
- Expose and fix all RNG seeds in test configuration.
- Whitelist replay topics; never replay SUT outputs as inputs.
- Include `/tf_static` and verify its QoS on replay.
- Keep each scenario small, labeled, checksummed, and described by a manifest.
- Compute tolerances from measured run-to-run variance.
- Assert both golden/regression conditions and invariants.
- Run the same scenario multiple times in a nightly job to measure flakiness explicitly.
- Version datasets, goldens, and the software that produced them together.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| SUT receives no messages | QoS incompatibility or topic remap | `ros2 topic info -v <topic>`, QoS overrides |
| "Lookup would require extrapolation into the future/past" | Sim time not enabled, or `/tf` gaps | `use_sim_time`, `/clock` publisher, TF buffer duration |
| Results differ every run | Wall-clock use, unseeded RNG, multi-threaded ordering | Grep for wall-clock calls; seed RNG; single-threaded executor |
| Output has duplicate or oscillating poses | Recorded outputs replayed alongside live SUT | Print player topic list; restrict with `--topics` |
| Playback much slower than recorded | Disk/decompression bottleneck | Compression mode, `--read-ahead-queue-size`, storage medium |
| Deserialization failure | Message definition changed since recording | Compare recorded schema to current; migrate bag |
| Test passes locally, fails in CI | CPU contention, different distro/RMW | Pin resources, record environment in test logs |

### Related Ecosystems and Variants

- **PX4/ULog replay:** PX4 provides an EKF replay workflow that re-runs the estimator on logged sensor data. Details vary by PX4 version.
- **Apollo `cyber_recorder`:** Framework-native record/play for the Apollo stack.
- **Custom pipelines:** For non-ROS stacks (PLC traces, fieldbus captures, vendor SDK logs), implement a player that injects timestamped samples through the same interface the live driver uses, and a clock abstraction so logic can run on replayed time.
- **Visualization/analysis:** MCAP-compatible viewers and plotting tools help inspect failures; behavior depends on the tool and version.

**Conclusion**

Playback based testing turns recorded real-world data into repeatable regression tests for perception, estimation, and data-processing logic. Its value depends on disciplined time handling (sim clock), isolation of inputs from outputs, controlled randomness, well-curated and versioned datasets, and oracles tuned to measured variance. Because replay is open-loop, it complements rather than replaces simulation, hardware-in-the-loop, and field testing.

**Related Topics**

- Software-in-the-loop and hardware-in-the-loop testing
- Simulation-based scenario testing and domain randomization
- Property-based testing and fuzzing of sensor streams
- Flaky test detection and quarantine strategies
- Time synchronization, clock models, and TF buffering
- MCAP file format internals (chunks, indexes, schemas)
- Dataset versioning with DVC and content-addressed storage
- Trajectory evaluation metrics (ATE, RPE) and benchmarking
- Continuous integration for robotics (containerized, sharded, resource-pinned)
- Anonymization and privacy handling of recorded sensor data