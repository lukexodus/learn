## Bug Reporting with Logs and Recorded Data


A bug report in robotics is only as useful as the **evidence** attached to it. Robots fail in physical, timing-dependent, and often non-repeatable ways, so a written description such as "the arm stopped" rarely lets another engineer reproduce or diagnose the problem. Two kinds of evidence close that gap. **Logs** are timestamped records of events and decisions made by software. **Recorded data** (sensor streams, commands, state, parameters, and network or bus traffic) preserves what the system actually saw and did. This section covers how to design logs for diagnosis, how to record data without overwhelming the system, how to capture evidence at the moment of failure, how to package and protect it, and how to use it to reproduce and analyze defects.

**Key Points**

- Evidence that is missing at the moment of failure usually cannot be recreated. Capture must be designed **before** the failure occurs.
- A good evidence package lets someone who was not present answer three questions: **what happened**, **in what order**, and **under which configuration**.
- Evidence has costs (storage, bandwidth, privacy, runtime overhead), so the goal is *sufficient and targeted* evidence, not everything.

---

### Evidence Types

| Evidence | What it captures | Typical formats and tools | Strength | Weakness |
| --- | --- | --- | --- | --- |
| **Application logs** | Events, decisions, warnings, errors | Text or JSON lines, `journalctl`, ROS 2 `/rosout` | Cheap, human-readable, narrative | Only records what developers chose to log |
| **Recorded messages (bags)** | Timestamped sensor, command, and state messages | ROS 2 bags (MCAP, sqlite3), MCAP files | Enables replay and plotting of real inputs | Large; needs matching message definitions or embedded schemas |
| **Time-series and traces** | Execution timing, scheduling, latency | LTTng or `ros2_tracing`, profiler output | Reveals timing defects | Needs instrumentation; high volume |
| **Bus and network captures** | Fieldbus, CAN, Ethernet traffic | `candump`, pcap files (Wireshark) | Ground truth at the wire level | Needs protocol decoding; may contain sensitive data |
| **Crash artifacts** | Process state at crash | Core dumps (`coredumpctl`), symbolized stack traces | Pinpoints crash location | Needs matching binaries and symbols |
| **Configuration snapshot** | Parameters, calibration, versions, hardware revision | YAML dumps, version and commit identifiers | Explains behavior differences between robots | Often forgotten |
| **System state** | OS, kernel messages, CPU, memory, disk, clock sync | `dmesg`, `chronyc tracking`, resource metrics | Reveals environmental causes | Volatile; lost on reboot |
| **Video and operator notes** | Physical context and what the operator saw | Camera footage, text description | Links software state to the real world | Hard to correlate without timestamps |

---

### Designing Logs for Diagnosability

#### Log Levels

| Level | Meaning | Example |
| --- | --- | --- |
| DEBUG | Detailed internals for developers; usually off in production | Intermediate planner costs |
| INFO | Normal significant events and state transitions | `segment start target_speed=1.80` |
| WARN | Unexpected but handled condition; a possible precursor to failure | `speed above configured max_speed` |
| ERROR | An operation failed; the system continues in a degraded or safe mode | `part_present lost during stop` |
| FATAL | The component cannot continue | `driver initialization failed, shutting down` |

Levels can often be raised at runtime to gather more data, for example in ROS 2 with `--ros-args --log-level debug` or per logger with `--log-level motion_ctrl:=debug`.

#### What to Log

- **State transitions** (mode changes, safety states, task start and end).
- **Decisions with their inputs** (not only "chose profile X" but the values that led to the choice).
- **Parameter and configuration changes** with old value, new value, source, and time.
- **Errors with context** (which component, which operation, relevant identifiers and values, error codes).
- **Version and build identity** at startup (commit, firmware, hardware revision, configuration hash).
- **Correlation identifiers** (a mission, request, or trace identifier carried across components) so one activity can be followed across logs.

#### Structured Logging

Prefer machine-parseable records (for example JSON lines) with consistent fields, since structured logs can be filtered, aggregated, and joined with other data.

```json
{"ts":"2026-10-06T14:02:11.482Z","level":"ERROR","node":"safety_mon","trace":"c-0412","msg":"protective stop requested reason=overspeed"}
```

Recommended fields: UTC timestamp with millisecond or finer resolution, level, component name, correlation identifier, and message. Keep free text for the human-readable part, and put values in `key=value` form so they remain searchable.

#### ROS 2 Logging Patterns

```cpp
// C++ (rclcpp): throttle a repeating warning to once per second
RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 1000,
    "speed %.2f above max_speed %.2f", speed, max_speed);

// Log a one-time condition only once
RCLCPP_ERROR_ONCE(get_logger(), "driver reported fault code %d", code);
```

```python
# Python (rclpy): throttled and one-time logging
self.get_logger().warn("speed above limit", throttle_duration_sec=1.0)
self.get_logger().error("driver fault", once=True)
```

#### Controlling Volume Without Losing Evidence

| Technique | Benefit | Risk |
| --- | --- | --- |
| Rate-limited (throttled) logging | Prevents log floods that fill disks and hide the real event | A short event shorter than the throttle period may be missed if only periodic samples are logged |
| Log on **change** rather than on every cycle | Compact record of state evolution | Needs a reliable change detector |
| Per-component runtime log levels | Raise detail only where needed | Detail is absent for failures that already occurred |
| Rotating files with size limits | Bounds disk use | Old evidence is overwritten; size must cover the longest expected investigation window |
| In-memory ring buffer for DEBUG messages | Keeps recent fine-grained detail without disk cost | Lost on power loss unless dumped on trigger |

**Key Points**

- A throttled log is a **sampled** view. If a phenomenon has duration shorter than the sampling interval, the sample may miss it entirely, so log transitions and peaks as well as periodic values.
- In hard real-time loops, avoid blocking I/O and dynamic allocation in the logging path. A common pattern is to write fixed-size records into a lock-free single-producer, single-consumer queue and let a lower-priority thread format and write them. The exact design depends on the platform and real-time requirements.
- Never log secrets (passwords, tokens, keys) or unnecessary personal data. Scrubbing after the fact is error-prone.

---

### Time, Clocks, and Ordering

Evidence from several components or devices is useful only if events can be placed on one timeline.

| Clock | Properties | Best use |
| --- | --- | --- |
| **Wall clock (UTC)** | Can jump when corrected by synchronization or manual change | Human-readable correlation across systems when synchronized |
| **Monotonic clock** | Never goes backward; arbitrary starting point | Durations, timeouts, latency measurement |
| **Sensor or hardware timestamp** | Assigned at acquisition | True event time for fusion and analysis |
| **ROS time** | Wall time normally; simulated time when a clock topic drives it (during replay or simulation) | Node logic and replay |
| **Receive or log time** | When the logger or recorder saw the message | File ordering; includes transport delay |

Message transport and processing delay can be estimated from the difference between receive time and the message's own timestamp:

$$L = t_{\text{receive}} - t_{\text{stamp}}$$

If two devices have a clock offset $\delta$ and timestamp jitter $j$, events closer together than the uncertainty $u = |\delta| + j$ cannot be reliably ordered. Synchronization services (NTP via chrony for millisecond-level needs, PTP via linuxptp for tighter needs) reduce $\delta$, and `chronyc tracking` reports the current offset, which belongs in the evidence package.

**Key Points**

- Always record the **time zone and clock source** of every timestamp in a bug report. Use UTC.
- Note the **anchor time** (the moment of failure) with the best precision available, and state whether it came from a log, a recording, or a human estimate.
- If clocks were not synchronized, say so, because apparent causality between devices may be wrong.

---

### Recording Data

#### Selecting What to Record

Recording everything is often impossible (bandwidth, storage, CPU), and recording too little makes a failure undiagnosable. A practical approach is **tiered recording by subsystem**:

| Tier | Contents | Always on? |
| --- | --- | --- |
| Core state | Logs, diagnostics, parameter events, coordinate transforms, joint or axis state, commands, safety state, mode state | Yes |
| Perception summaries | Detections, poses, map and localization state, compressed images at reduced rate | Usually |
| Raw high-rate sensors | Full-resolution camera frames, point clouds, raw bus traffic | Only in a rolling buffer or on trigger |
| Debug extras | Planner internals, per-cycle timing traces | On demand |

Always include the data needed to **interpret** the rest: coordinate transforms (including static ones), robot description, parameters, and message definitions or embedded schemas. Without transforms, geometric data in a recording cannot be placed in space.

#### ROS 2 Bag Basics

The `ros2 bag` tool provides verbs including `record`, `play`, `info`, `reindex`, `convert`, and `list`. Options vary by distribution, so confirm with `ros2 bag record --help` on the target system.

```bash
# Targeted recording of core topics, split every 5 minutes, MCAP storage
ros2 bag record -o fail_cell3 \
  /tf /tf_static /joint_states /cmd_vel /diagnostics /parameter_events /rosout \
  --storage mcap --max-bag-duration 300

# Inspect, then replay with simulated time at half speed
ros2 bag info fail_cell3
ros2 bag play fail_cell3 --clock --rate 0.5 --topics /tf /tf_static /joint_states
```

- Rosbag2 uses a plugin architecture for storage formats such as MCAP and sqlite3, picks a default storage plugin at runtime (MCAP in the documentation consulted), and lets the user choose another with the storage option [Version-dependent: the default has differed between distributions, so state the storage format explicitly in scripts]. [algolia](https://docsearch.algolia.com/mcp/docs/repo/ros2/rosbag2)
- Compression is disabled by default, the compression mode (per file or per message) must be set before a format is accepted, and zstd is the format offered by rosbag2 itself; the MCAP plugin has its own compression, which keeps files indexable, unlike rosbag2-level compression. [github](https://github.com/ottojo/rosbag2)
- Recordings can be split into multiple files by size or by duration, which limits the loss from a corrupted file and makes uploads easier. [github](https://github.com/DroneBase/rosbag2)
- Upload the **whole bag directory**, including `metadata.yaml` for formats that use it, not just a single data file. If metadata is missing or stale, `ros2 bag reindex` can rebuild it.
- Topics published with unusual quality-of-service settings may need QoS overrides to be recorded. Check the QoS options of `ros2 bag record` for the distribution in use.

#### Always-On Flight Recorder

A **ring buffer** is a fixed-size circular buffer that overwrites the oldest data when full. A *flight recorder* (black box) keeps the most recent seconds or minutes of data in a ring buffer and persists it only when a trigger fires.

Rosbag2's snapshot mode keeps messages in an in-memory circular buffer bounded by size and/or duration, instead of writing each message to disk; the cache is double-buffered, so memory can reach about twice the configured size, and a snapshot is written when the recorder's snapshot service is called. [algolia](https://docsearch.algolia.com/mcp/docs/repo/ros2/rosbag2)

```bash
# Keep the last 30 seconds in RAM; write to disk only when triggered
ros2 bag record -a --snapshot-mode --max-cache-size 0 --max-cache-duration 30 -o /var/robot/blackbox

# Trigger the dump from another process (service name may vary by distribution)
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot
```

```mermaid
flowchart LR
    A["Sensors, controllers, nodes"] --> B["Always-on ring buffer in RAM"]
    A --> C["Structured log stream"]
    B --> D{"Trigger?"}
    D -->|"No"| B
    D -->|"Fault, e-stop, watchdog, operator button, anomaly"| E["Freeze buffer and keep recording for T_post"]
    E --> F["Write bag to local storage"]
    C --> G["Rotating log files"]
    F --> H["Evidence pack builder"]
    G --> H
    H --> I["Redact and checksum"]
    I --> J["Upload and attach to ticket"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img">
<title>Pre-Trigger and Post-Trigger Capture Window (svg_diagram)</title>
<rect x="0" y="0" width="900" height="260" fill="#ffffff" />
<text x="450" y="22" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">Pre-Trigger and Post-Trigger Capture Window (svg_diagram)</text>
<rect x="200" y="125" width="360" height="40" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<rect x="560" y="125" width="200" height="40" fill="#ffedd5" stroke="#ea580c" stroke-width="1.5" />
<line x1="40" y1="170" x2="860" y2="170" stroke="#111111" stroke-width="2" />
<polygon points="860,164 876,170 860,176" fill="#111111" />
<text x="884" y="174" font-family="sans-serif" font-size="11" fill="#111111">time</text>
<line x1="120" y1="108" x2="120" y2="170" stroke="#b91c1c" stroke-width="1.5" />
<circle cx="120" cy="170" r="5" fill="#b91c1c" />
<text x="120" y="100" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#b91c1c">Older cause (missed)</text>
<line x1="300" y1="108" x2="300" y2="170" stroke="#15803d" stroke-width="1.5" />
<circle cx="300" cy="170" r="5" fill="#15803d" />
<text x="300" y="100" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#15803d">Causal change</text>
<line x1="520" y1="108" x2="520" y2="170" stroke="#ca8a04" stroke-width="1.5" />
<circle cx="520" cy="170" r="5" fill="#ca8a04" />
<text x="520" y="100" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#a16207">First WARN</text>
<line x1="560" y1="58" x2="560" y2="170" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6 4" />
<text x="560" y="50" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#b91c1c">Trigger at t0 (protective stop)</text>
<text x="200" y="190" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">t0 - T_pre</text>
<text x="560" y="190" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">t0</text>
<text x="760" y="190" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">t0 + T_post</text>
<text x="380" y="215" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1d4ed8">Pre-trigger ring buffer, length T_pre</text>
<text x="660" y="215" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#c2410c">Post-trigger recording, T_post</text>
<text x="450" y="245" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#333333">Pin configuration-change events so causes older than T_pre are still captured</text>
</svg>

#### Sizing the Buffer and the Upload

For topics with message rate $r_i$ (messages per second) and average size $b_i$ (bytes), the total data volume over duration $T$ is

$$S = T \sum_{i} r_i\, b_i$$

The pre-trigger window must be long enough to include the cause and some healthy baseline:

$$T_{\text{pre}} \ge L_{\text{detect}} + T_{\text{context}}$$

where $L_{\text{detect}}$ is the delay between the cause and the trigger, and $T_{\text{context}}$ is the extra lead time needed to see normal behavior beforehand. Time to upload a pack of $S$ bytes over a link of $B$ bits per second is

$$t_{\text{up}} = \dfrac{8S}{B}$$

**Example** (illustrative rates: compressed camera at 30 Hz and 150 kB, lidar at 10 Hz and 600 kB, joint states at 500 Hz and 400 B, other topics totaling 300 kB/s):



```
aggregate rate = 11.00 MB/s
T_pre=10 s -> buffer   110.0 MB, worst case with double buffering   220.0 MB
T_pre=30 s -> buffer   330.0 MB, worst case with double buffering   660.0 MB
T_pre=60 s -> buffer   660.0 MB, worst case with double buffering  1320.0 MB
pack for 30 s pre + 10 s post = 440 MB; upload at 5 Mbit/s = 704 s
```

The double-buffering figure is a worst-case memory bound that depends on how the recorder is configured. Compression ratios vary widely with data type, so measure rather than assume [Unverified for any specific dataset].

#### Non-ROS and Low-Level Sources

| Source | Typical tool | Note |
| --- | --- | --- |
| CAN bus | `candump` (from can-utils), log files | Record raw frames with timestamps and interface names |
| EtherCAT, industrial Ethernet | pcap capture, vendor diagnostic logs | Capture on a mirror port or the master |
| PLC and drive diagnostics | Vendor trace and data-logging tools | Export with controller timestamps and project version |
| Autopilot or controller logs | Platform-specific flight or run logs | Include firmware version and parameter dump |
| Process and OS | `journalctl`, `dmesg`, core dumps | Capture before reboot; bound by time window |
| Tracing | LTTng or `ros2_tracing` | Use for timing and scheduling defects |

---

### Capturing Evidence at Failure Time

#### Triggers

| Trigger | Typical source | Caution |
| --- | --- | --- |
| Safety event | Protective stop, e-stop, safety-controller fault | Always capture; highest priority |
| Software fault | Unhandled exception, watchdog timeout, process crash | Capture must not depend on the failed process |
| Health anomaly | Latency above threshold, localization error, repeated retries | Tune thresholds to avoid trigger storms |
| Operator action | A "report problem" button or voice command | Gives operators a way to flag subtle issues |
| Remote request | Support engineer requests a dump | Needs authentication and an audit record |

Add **rate limits and cool-downs** to automatic triggers so one persistent fault cannot generate hundreds of large dumps.

#### Environment Snapshot

Capture the context in one script at trigger time, because much of it changes on reboot.

```bash
#!/bin/sh
# snapshot_env.sh: collect context for a failure report into the current directory
git -C /opt/robot_app rev-parse HEAD            > app_commit.txt
uname -a                                        > system.txt
head -n 3 /etc/os-release                      >> system.txt
ros2 doctor --report                            > ros_report.txt
ros2 param dump /motion_ctrl                    > motion_ctrl_params.yaml
chronyc tracking                                > time_sync.txt
journalctl -u robot-app --since "2026-10-06 14:00:00" --until "2026-10-06 14:05:00" > journal.txt
dmesg -T | tail -n 200                          > dmesg_tail.txt
coredumpctl list --since "2026-10-06 14:00:00"  > coredumps.txt
```

The node name, service name, and time window above are placeholders to adapt.

---

### Packaging Evidence

An **evidence pack** is a self-describing bundle: the data, a manifest, and checksums. It lets a developer verify integrity, know what is included, and know what was removed.



```
evidence_2026-10-06T140211Z_cell3/
  manifest.json            # anchor time, versions, files, checksums, redactions
  report.md                # human-written description (see template)
  logs/log_excerpt.jsonl   # redacted, windowed log excerpt
  bags/fail_cell3/         # whole bag directory including metadata
  config/                  # parameter dumps, calibration, launch files
  system/                  # versions, clock sync status, journal, dmesg
  media/                   # optional video or photos with timestamps
```

#### Worked Example: Building a Log Excerpt With Redaction

The script below extracts a time window around the failure, **pins** lines matching a pattern even when they fall outside the window (so a causal configuration change is not lost), redacts secrets, email addresses, and IP addresses, and writes a manifest with SHA-256 checksums.

```python
#!/usr/bin/env python3
"""Build a redacted, checksummed evidence excerpt from a JSON-lines robot log."""
import argparse
import hashlib
import json
import re
from collections import Counter
from datetime import datetime, timedelta
from pathlib import Path

REDACTIONS = [
    ("secret", re.compile(r"(?i)\b(password|token|api[_-]?key|secret)=\S+"), r"\1=<REDACTED>"),
    ("email",  re.compile(r"[\w.+-]+@[\w-]+\.[\w.-]+"), "<EMAIL>"),
    ("ipv4",   re.compile(r"\b(?:\d{1,3}\.){3}\d{1,3}\b"), "<IPV4>"),
]


def parse_ts(s):
    return datetime.fromisoformat(s.replace("Z", "+00:00"))


def redact(text, counts):
    for name, pattern, repl in REDACTIONS:
        text, n = pattern.subn(repl, text)
        counts[name] += n
    return text


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--log", required=True)
    ap.add_argument("--anchor", required=True, help="UTC time of the failure (ISO 8601)")
    ap.add_argument("--before", type=float, default=5.0, help="seconds before anchor")
    ap.add_argument("--after", type=float, default=2.0, help="seconds after anchor")
    ap.add_argument("--pin", default="", help="regex; matching lines are kept even outside the window")
    ap.add_argument("--out", required=True)
    a = ap.parse_args()

    anchor = parse_ts(a.anchor)
    lo = anchor - timedelta(seconds=a.before)
    hi = anchor + timedelta(seconds=a.after)
    pin = re.compile(a.pin) if a.pin else None

    counts, levels, kept = Counter(), Counter(), []
    total = in_window = pinned = 0
    first_warn = first_error = None

    for line in Path(a.log).read_text().splitlines():
        if not line.strip():
            continue
        total += 1
        rec = json.loads(line)
        t = parse_ts(rec["ts"])
        inside = lo <= t <= hi
        is_pinned = (not inside) and bool(pin and pin.search(rec["msg"]))
        if not (inside or is_pinned):
            continue
        in_window += inside
        pinned += is_pinned
        levels[rec["level"]] += 1
        if inside and rec["level"] == "WARN" and first_warn is None:
            first_warn = t
        if inside and rec["level"] == "ERROR" and first_error is None:
            first_error = t
        rec["msg"] = redact(rec["msg"], counts)
        rec["pinned"] = is_pinned
        kept.append(rec)

    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    excerpt = out / "log_excerpt.jsonl"
    excerpt.write_text("".join(json.dumps(r) + "\n" for r in kept))

    manifest = {
        "anchor_utc": a.anchor,
        "window_seconds": {"before": a.before, "after": a.after},
        "source": {"name": Path(a.log).name, "sha256": sha256(a.log), "lines": total},
        "excerpt": {"name": excerpt.name, "sha256": sha256(excerpt), "lines": len(kept)},
        "redactions": dict(counts),
    }
    (out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")

    print(f"Source lines: {total}   in window: {in_window}   pinned outside window: {pinned}")
    print("Levels kept:", dict(levels))
    if first_warn and first_error:
        print(f"First WARN -> first ERROR: {(first_error - first_warn).total_seconds():.3f} s")
    print("Redactions:", dict(counts))
    print(f"Wrote {excerpt} and {out / 'manifest.json'}")


if __name__ == "__main__":
    main()
```

Run:

```bash
python3 evidence_pack.py --log robot.jsonl \
  --anchor 2026-10-06T14:02:11.482Z --before 5 --after 2 \
  --pin "param update applied" --out pack
```

**Output**



```
Source lines: 11   in window: 8   pinned outside window: 1
Levels kept: {'INFO': 6, 'WARN': 1, 'ERROR': 2}
First WARN -> first ERROR: 1.002 s
Redactions: {'secret': 1, 'email': 1, 'ipv4': 1}
Wrote pack/log_excerpt.jsonl and pack/manifest.json
```

Redacted excerpt (`log_excerpt.jsonl`, shown as timestamp, level, node, message):



```
14:02:05.130 INFO  param_server  param update applied key=max_speed old=2.0 new=1.2 trace=c-0412   [pinned]
14:02:06.900 INFO  motion_ctrl   profile=fast_approach selected
14:02:09.010 INFO  motion_ctrl   segment start target_speed=1.80 limit_used=2.00
14:02:10.480 WARN  safety_mon    speed 1.79 above configured max_speed 1.20
14:02:10.950 INFO  operator_ui   operator login user=<EMAIL> from <IPV4> token=<REDACTED>
14:02:11.482 ERROR safety_mon    protective stop requested reason=overspeed
14:02:11.490 ERROR gripper_ctrl  part_present lost during stop
14:02:12.200 INFO  motion_ctrl   drives disabled
14:02:13.400 INFO  motion_ctrl   state=PROTECTIVE_STOPPED
```

Manifest (checksums truncated here for display):

```json
{
  "anchor_utc": "2026-10-06T14:02:11.482Z",
  "window_seconds": { "before": 5.0, "after": 2.0 },
  "source":  { "name": "robot.jsonl",       "sha256": "fa3c43d39fda...", "lines": 11 },
  "excerpt": { "name": "log_excerpt.jsonl", "sha256": "1cab6993280f...", "lines": 9 },
  "redactions": { "secret": 1, "email": 1, "ipv4": 1 }
}
```

**Interpretation**

- The 5-second window starts at 14:02:06.482, so the parameter change at 14:02:05.130 would have been **excluded** without the pin. That line is the most informative one: it shows `max_speed` changed from 2.0 to 1.2.
- The motion controller then logs `limit_used=2.00`, while the safety monitor compares speed against the configured 1.20. A reasonable hypothesis is that the motion controller read the limit once and never reloaded it. This is a hypothesis to confirm with the recorded command data and the code, not a conclusion.
- The excerpt records what was redacted (counts only), and the manifest ties it to the original log by checksum.
- Redacting every IPv4 address removes some diagnostic value (for example, which device connected). Choose redaction rules deliberately, and keep an unredacted original under access control if policy allows.

---

### Privacy, Security, and Retention

Recorded data can contain information far beyond what the defect needs.

| Data | Risk | Mitigation |
| --- | --- | --- |
| Camera and microphone data | Faces, voices, workplace details | Exclude by default; reduce resolution; crop or blur; record only on trigger; obtain approval before sharing |
| Location and map data | Facility layout, security-sensitive geometry | Share minimal map regions; control access |
| Credentials and tokens in logs | Account compromise | Never log them; scan and redact packs before upload |
| Operator and user identifiers | Personal data | Pseudonymize identifiers in logs |
| Customer process data | Trade secrets, recipes, part designs | Contractual limits on what leaves the site; share only what the defect requires |
| Network captures | Credentials and payloads in clear text | Filter to relevant protocols and hosts; encrypt packs |

Practical controls: encrypt packs in transit and at rest, restrict access by role, record who accessed what, define a **retention period** after which packs are deleted, and apply data minimization (collect only what the diagnosis needs). Legal and regulatory obligations (for example data protection law) vary by jurisdiction and context. This is engineering guidance, not legal advice, so involve the organization's privacy or legal function for policy decisions.

In regulated or safety-critical work, evidence for incident investigations may need **chain-of-custody** controls: checksums at creation, an immutable record of transfers, and original unmodified data retained separately from redacted copies.

---

### Writing the Report

The evidence supports a clear written report. A short, structured description lets the reader decide quickly which evidence to open first.

```markdown
**Title:** Protective stop on overspeed after speed-limit change (cell 3)

**Summary:** After max_speed was changed from 2.0 to 1.2 at 14:02:05Z, the robot
ran a fast_approach segment at 1.80 m/s and the safety monitor requested a
protective stop at 14:02:11.482Z. The part was dropped during the stop.

**Anchor time:** 2026-10-06T14:02:11.482Z (from safety_mon log, UTC, clocks
synchronized by chrony, offset 2 ms at 14:05Z).

**Environment:** app commit abc1234, firmware 1.9, controller rev C, robot serial
R-0087, calibration file 2026-09-12, configuration profile "cell3_prod".

**Steps to reproduce:**
1. Start the stack with max_speed = 2.0.
2. Update max_speed to 1.2 at runtime through the parameter service.
3. Run profile fast_approach without restarting motion_ctrl.

**Expected:** Commanded speed never exceeds 1.20 m/s.
**Actual:** motion_ctrl logged limit_used=2.00 and commanded 1.80 m/s.
**Reproducibility:** 3 of 3 attempts on this robot; not yet tried on other cells.

**Evidence index:**
| File | Contents | Redactions |
|---|---|---|
| logs/log_excerpt.jsonl | -5 s to +2 s around anchor plus pinned parameter changes | secret, email, IPv4 |
| bags/fail_cell3/ | /tf, /joint_states, /cmd_vel, /diagnostics, /parameter_events | none |
| config/motion_ctrl_params.yaml | Parameter dump at 14:05Z | none |
| manifest.json | Checksums and window definition | n/a |

**Impact:** Dropped part; no personnel exposure observed. Workaround: restart
motion_ctrl after any speed-limit change.
```

**Key Points**

- State **what is known versus suspected**. Put hypotheses in a separate field so they do not bias the reader.
- Describe the evidence **window and what was excluded** (topics not recorded, redacted fields), so the reader knows what absence of evidence means.
- Include a **good reference** when possible (a log or bag from a run where the behavior was correct), since differences between good and bad runs are among the fastest routes to a cause.

---

### Analyzing Submitted Evidence

#### Workflow

1. **Verify integrity**: check checksums, file sizes, and that bag metadata and message definitions are present.
2. **Orient on the timeline**: locate the anchor time, then read logs outward from it, looking for the first anomaly rather than the loudest error.
3. **Check configuration**: compare parameters and versions against a known-good setup.
4. **Cross-check logs against data**: confirm what the logs claim using the recorded signals (for example, compare the logged limit with the maximum commanded speed in the recording).
5. **Reconstruct causality**: build a short ordered chain of events, noting clock uncertainty between sources.
6. **Reproduce**: replay recorded inputs, then try to reproduce live or in simulation.
7. **Convert to a regression asset**: keep a minimal recording or scenario that fails before the fix and passes after.

#### Extracting and Repairing Recordings

```bash
# MCAP command-line tool: inspect, check, recover, and slice by time and topic
# [Unverified: flag spelling varies by tool version; run "mcap <command> --help"]
mcap info fail_cell3_0.mcap
mcap doctor fail_cell3_0.mcap
mcap recover broken.mcap -o recovered.mcap
mcap filter fail_cell3_0.mcap -o slice.mcap \
  --start 2026-10-06T14:02:06Z --end 2026-10-06T14:02:14Z
```

A recording interrupted by a crash or power loss may lack its index or footer. Recovery tools can often salvage the readable portion, which is one reason to split recordings into short files and to write snapshots promptly after a trigger.

#### Replay: What It Does and Does Not Reproduce

Replay publishes recorded messages at their recorded timing. It reproduces **inputs**, not the internal timing of the software that consumes them.

| Replay fact | Consequence |
| --- | --- |
| Inputs are re-published with recorded timestamps | Deterministic logic that depends only on inputs often behaves identically |
| Thread scheduling, CPU load, and callback ordering are not recorded | Race conditions and timing-dependent defects may not reproduce |
| Recorded output topics (commands, state) would collide with live publishers | Exclude or remap outputs during replay to avoid feedback loops |
| Nodes need simulated time to follow the recorded clock | Run analyzed nodes with simulated time enabled, and publish the clock during replay |
| Physical plant behavior is absent | Closed-loop behavior cannot be reproduced from open-loop replay alone |

Replaying only the **sensor and state inputs** into the node under test, and comparing its outputs with the recorded outputs, is a common way to isolate a defect in software logic from a defect in hardware or the environment.

#### Comparing a Good Run and a Bad Run

- Diff the **parameters** and **versions** first, since it is the cheapest check.
- Align the two timelines at a common event (task start, mode change), then compare the signals leading up to the divergence.
- Compare **event counts and orderings** in logs (a missing "reload complete" line is as informative as an extra error).

---

### Automation: CI and Fleet

#### Capturing Evidence From Failed Tests

Automated tests, especially integration and hardware-in-the-loop tests, should preserve logs and recordings **only when they fail**, to limit storage.

```yaml
- name: Run integration tests (records a bag per test)
  run: ./scripts/run_integration_tests.sh --record-dir artifacts/bags
- name: Upload evidence on failure
  if: failure()
  uses: actions/upload-artifact@v4
  with:
    name: failure-evidence-${{ github.run_id }}
    path: |
      artifacts/bags/
      artifacts/logs/
    retention-days: 14
```

The test script name and directories are placeholders. The same pattern applies to other CI systems: archive logs and recordings as build artifacts on failure, with a limited retention period.

#### Fleet and Field Collection

| Tier | Content | When uploaded |
| --- | --- | --- |
| Telemetry | Health counters, versions, uptime, error counts | Continuously, small |
| Structured event log | Warnings, errors, state transitions | Continuously or on connection |
| Snapshot recording | Pre- and post-trigger bag | After a trigger, on a good link, with priority and retry |
| Full data | Everything from a time range | Only on explicit request |

Budget bandwidth (using $t_{\text{up}} = 8S/B$), support resumable uploads, deduplicate repeated triggers by a failure signature, and include the robot identity, software version, and hardware revision in every upload so that reports can be grouped and segmented.

---

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Evidence captured **after** a reboot | Volatile state, buffers, and kernel messages are gone | Trigger-time capture; persist ring buffer on fault |
| Window too narrow | Causal change falls outside the excerpt | Wider windows; pin configuration and mode-change events |
| No timestamps or unclear clock source | Cannot order events or align sources | UTC timestamps, recorded sync status, stated anchor time |
| Missing transforms or message definitions | Recorded data cannot be interpreted or replayed | Always record transforms; use self-describing formats or include definitions and build identity |
| Log floods | Disk fills; real event buried or overwritten | Throttling, log-on-change, rotation sized to the investigation window |
| Over-throttling | Short events vanish from the record | Log transitions and peaks, not only periodic samples |
| Uploading a single data file from a multi-file bag | Incomplete or unreadable recording | Upload the whole bag directory with metadata; verify with an info command |
| Secrets or personal data in packs | Compliance and security incidents | Do not log secrets; scan and redact; encrypt; limit access and retention |
| Redaction destroys signal | Analysis impossible | Choose rules deliberately; keep a controlled original; record what was redacted |
| Trigger storms | Hundreds of dumps from one persistent fault | Cool-downs, rate limits, signature-based deduplication |
| Treating replay as full reproduction | Timing and race defects "cannot be reproduced" | Combine replay with stress tests, tracing, and deterministic simulation |
| Trusting a log message over the data | Logged value may be stale or wrong | Cross-check key claims against recorded signals |

---

### Best Practices

- Define a **minimum evidence set** per subsystem (which logs, topics, parameters, and system facts are always captured) and make capture automatic.
- Use **structured logs** with UTC timestamps, component names, and correlation identifiers.
- Maintain an always-on **ring buffer** with a trigger-based dump, sized by $T_{\text{pre}} \ge L_{\text{detect}} + T_{\text{context}}$.
- **Pin** configuration, version, and mode-change events so they survive windowing.
- Package evidence with a **manifest and checksums**, and state what was redacted and what is missing.
- Redact and encrypt by default, apply retention limits, and give operators a simple way to flag problems.
- Capture a **good reference run** alongside the failing one when feasible.
- Turn a diagnosed failure into a **replayable regression asset**, and keep the minimal recording or scenario with the test suite.
- Review captured evidence periodically: if developers repeatedly ask for the same missing item, add it to the minimum evidence set.

**Conclusion**

Effective bug reporting in robotics depends on evidence designed in advance: structured, time-aligned logs; targeted recordings with transforms and configuration; an always-on buffer that preserves the seconds before a failure; and packaging that protects integrity and privacy. A report that pairs a concise description with a manifest-backed evidence pack lets another engineer verify, order, and replay what happened, while redaction, encryption, and retention limits keep the evidence safe to share. Replay reproduces inputs but not timing, so it works best combined with configuration comparison, tracing, and stress testing. Over time, each diagnosed failure should leave behind a minimal recording or scenario that guards against its return.

**Related Topics**

- ROS 2 Bag Recording, Storage Plugins, and Playback Options
- MCAP File Format and Tooling
- Structured Logging and Log Aggregation for Embedded and Real-Time Systems
- Time Synchronization with NTP and PTP
- Tracing and Latency Analysis with LTTng and ros2_tracing
- Core Dump Analysis and Symbolization
- Record-and-Replay Regression Testing
- Data Privacy, Redaction, and Retention for Robot Telemetry
- Fleet Telemetry and Remote Diagnostics Architecture
- Root Cause Analysis from Log and Trace Evidence