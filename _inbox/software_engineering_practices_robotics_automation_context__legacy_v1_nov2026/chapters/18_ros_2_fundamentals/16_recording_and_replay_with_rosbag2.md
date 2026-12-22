## Recording and Replay with rosbag2


### Overview

**rosbag2** is the ROS 2 data recording and playback system. It subscribes to topics (and optionally services) on a running graph, serializes each message with a timestamp, and writes it to persistent storage called a **bag**. Later it reads the bag and republishes the messages with their original relative timing.

Typical uses in robotics and automation:

- **Field data capture**: sensor streams from test runs, deployments, and failures.
- **Offline development**: algorithms (SLAM, perception, localization) run against recorded data without hardware.
- **Regression testing**: a known bag is replayed into a node under test, and the outputs are asserted in CI.
- **Incident analysis**: a black-box recorder keeps a rolling window of data and saves it when a fault occurs.
- **Dataset building**: bags are converted, filtered, merged, and handed to training or analysis pipelines.

**Key Points**

- A bag is a **directory** containing one or more data files plus a `metadata.yaml`, not a single file.
- rosbag2 stores messages in their **serialized wire form** (CDR by default for DDS-based middleware). Recording does not need to deserialize messages.
- Storage is **pluggable**. The two bundled plugins are `mcap` (`.mcap` files) and `sqlite3` (`.db3` files). The default plugin depends on the distribution (see *Storage Plugins*).
- Recording **adapts QoS** to the publishers it discovers, and the offered QoS profiles are saved in the bag metadata. Replay uses them to publish with compatible QoS.
- Replay preserves **relative timing**, not absolute timing. Node clocks only follow the bag when the player publishes `/clock` and the nodes use simulated time.
- CLI options, services, defaults, and metadata schema versions change between ROS 2 distributions. Confirm with `ros2 bag <verb> --help` on the installed distribution.

### Refreshers for Dependent Concepts

**Quality of Service (QoS).** QoS profiles (reliability, durability, history and depth, deadline, lifespan, liveliness) control whether a publisher and a subscription can connect and how messages are delivered. Incompatible profiles silently produce no connection.

**CDR (Common Data Representation).** The binary serialization format DDS uses to encode ROS 2 messages on the wire. rosbag2 stores these bytes as-is by default.

**TF.** The ROS 2 transform system. `/tf` carries time-varying transforms, and `/tf_static` carries fixed transforms published with transient-local durability so late subscribers still receive them.

**Simulated time.** When a node's `use_sim_time` parameter is `true`, its clock follows the `/clock` topic instead of the system clock.

### Architecture

| Component | Role |
| --- | --- |
| `ros2bag` | `ros2 bag` CLI verbs: `record`, `play`, `info`, `convert`, `reindex`, `list` |
| `rosbag2_transport` | `Recorder` and `Player` ROS nodes: discovery, subscriptions, publishers, services |
| `rosbag2_cpp` | `Writer`, `Reader`, cache layers, converters, and the bag rewrite (convert) API |
| `rosbag2_storage` | Storage plugin interface and metadata I/O |
| `rosbag2_storage_mcap`, `rosbag2_storage_sqlite3` | Bundled storage plugins |
| `rosbag2_compression`, `rosbag2_compression_zstd` | Compression framework and the zstd implementation |
| `rosbag2_py` | Python bindings for reading, writing, and rewriting bags |
| `rosbag2_interfaces` | Service definitions for runtime control (pause, resume, snapshot, seek, and others) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" font-family="Helvetica, Arial, sans-serif">
<title>rosbag2 Record and Replay Data Path (svg_diagram)</title>
<rect width="720" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="10" y="20" font-size="13" font-weight="bold" fill="#222222">rosbag2 Record and Replay Data Path (svg_diagram)</text>
<text x="20" y="48" font-size="11" font-weight="bold" fill="#3367d6">RECORD</text>
<rect x="20" y="56" width="120" height="62" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="80" y="82" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Publishers</text>
<text x="80" y="98" font-size="9" text-anchor="middle" fill="#333333">sensors, nodes (DDS)</text>
<rect x="160" y="56" width="120" height="62" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="220" y="78" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Recorder node</text>
<text x="220" y="93" font-size="9" text-anchor="middle" fill="#333333">discovery + QoS-adapted</text>
<text x="220" y="105" font-size="9" text-anchor="middle" fill="#333333">generic subscriptions</text>
<rect x="300" y="56" width="120" height="62" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="360" y="78" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Message cache</text>
<text x="360" y="93" font-size="9" text-anchor="middle" fill="#333333">--max-cache-size</text>
<text x="360" y="105" font-size="9" text-anchor="middle" fill="#333333">(ring buffer in snapshot mode)</text>
<rect x="440" y="56" width="120" height="62" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="500" y="78" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Writer thread</text>
<text x="500" y="93" font-size="9" text-anchor="middle" fill="#333333">split by size/duration</text>
<text x="500" y="105" font-size="9" text-anchor="middle" fill="#333333">optional zstd</text>
<rect x="580" y="56" width="120" height="62" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="640" y="78" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Storage plugin</text>
<text x="640" y="93" font-size="9" text-anchor="middle" fill="#333333">mcap or sqlite3</text>
<line x1="140" y1="87" x2="158" y2="87" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="280" y1="87" x2="298" y2="87" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="420" y1="87" x2="438" y2="87" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="560" y1="87" x2="578" y2="87" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<rect x="200" y="140" width="320" height="44" rx="5" fill="#f5f5f5" stroke="#777777" stroke-width="1.5" />
<text x="360" y="159" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Bag directory on disk</text>
<text x="360" y="175" font-size="9" text-anchor="middle" fill="#333333">metadata.yaml + *.mcap / *.db3 (+ compression suffix)</text>
<line x1="640" y1="118" x2="640" y2="162" stroke="#555555" stroke-width="1.5" />
<line x1="640" y1="162" x2="522" y2="162" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<text x="20" y="214" font-size="11" font-weight="bold" fill="#e65100">REPLAY</text>
<rect x="20" y="222" width="120" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="80" y="244" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Reader</text>
<text x="80" y="259" font-size="9" text-anchor="middle" fill="#333333">auto-detects storage,</text>
<text x="80" y="271" font-size="9" text-anchor="middle" fill="#333333">decompresses</text>
<rect x="160" y="222" width="120" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="220" y="244" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Read-ahead queue</text>
<text x="220" y="259" font-size="9" text-anchor="middle" fill="#333333">-q / --read-ahead-</text>
<text x="220" y="271" font-size="9" text-anchor="middle" fill="#333333">queue-size</text>
<rect x="300" y="222" width="120" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="360" y="244" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Player scheduler</text>
<text x="360" y="259" font-size="9" text-anchor="middle" fill="#333333">rate, delay, offset,</text>
<text x="360" y="271" font-size="9" text-anchor="middle" fill="#333333">pause, loop</text>
<rect x="440" y="222" width="120" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="500" y="244" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Publishers</text>
<text x="500" y="259" font-size="9" text-anchor="middle" fill="#333333">recorded QoS, remaps</text>
<text x="500" y="271" font-size="9" text-anchor="middle" fill="#333333">topic filters</text>
<rect x="580" y="222" width="120" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="640" y="244" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">/clock (optional)</text>
<text x="640" y="259" font-size="9" text-anchor="middle" fill="#333333">--clock drives nodes</text>
<text x="640" y="271" font-size="9" text-anchor="middle" fill="#333333">with use_sim_time</text>
<line x1="80" y1="184" x2="80" y2="220" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="140" y1="253" x2="158" y2="253" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="280" y1="253" x2="298" y2="253" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="420" y1="253" x2="438" y2="253" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<line x1="560" y1="253" x2="578" y2="253" stroke="#555555" stroke-width="1.5" marker-end="url(#rb2arr)" />
<text x="10" y="316" font-size="10" fill="#555555">Messages are stored serialized (CDR by default); the player publishes them without needing the original publishers.</text>
</svg>

### Bag Anatomy

#### Directory layout

```text
rosbag2_2026_10_01-10_00_00/
├── metadata.yaml
├── rosbag2_2026_10_01-10_00_00_0.mcap
├── rosbag2_2026_10_01-10_00_00_1.mcap      # present when splitting is enabled
└── ...
```

With file-mode compression, data files carry a compression suffix (for example `.mcap.zstd`). If `-o` is not given, the directory name is a timestamp. If the directory already exists, recording fails, so output names must be unique per run.

#### metadata.yaml

The following is illustrative. Field set and `version` differ between distributions.

```yaml
rosbag2_bagfile_information:
  version: 9
  storage_identifier: mcap
  duration:
    nanoseconds: 120003000000
  starting_time:
    nanoseconds_since_epoch: 1790848800120000000
  message_count: 41250
  topics_with_message_count:
    - topic_metadata:
        name: /scan
        type: sensor_msgs/msg/LaserScan
        serialization_format: cdr
        offered_qos_profiles: "- history: 1\n  depth: 5\n  reliability: 2\n  durability: 2\n  ..."
      message_count: 3000
  compression_format: ""
  compression_mode: ""
  relative_file_paths:
    - rosbag2_2026_10_01-10_00_00_0.mcap
  files:
    - path: rosbag2_2026_10_01-10_00_00_0.mcap
      starting_time:
        nanoseconds_since_epoch: 1790848800120000000
      duration:
        nanoseconds: 120003000000
      message_count: 41250
  custom_data: {}
```

Fields that matter operationally:

| Field | Meaning |
| --- | --- |
| `storage_identifier` | Plugin needed to read the files |
| `topics_with_message_count` | Topic name, type, serialization format, **offered QoS**, and count |
| `compression_mode` / `compression_format` | Whether and how files or messages are compressed |
| `relative_file_paths` / `files` | Ordered list of data files; a missing file breaks reading |
| `custom_data` | User key-value pairs written at record time (recent distributions) |

Newer distributions may also record the ROS distribution that produced the bag. Deleting or hand-editing `metadata.yaml` risks an unreadable bag. If it is lost, `ros2 bag reindex` can regenerate it.

#### Inspecting a bag

```bash
ros2 bag info my_bag
```

**Output** (representative; layout varies by version)

```text
Files:             rosbag2_2026_10_01-10_00_00_0.mcap
Bag size:          1.2 GiB
Storage id:        mcap
Duration:          120.003s
Start:             Oct  1 2026 10:00:00.120 (1790848800.120)
End:               Oct  1 2026 10:02:00.123 (1790848920.123)
Messages:          41250
Topic information: Topic: /scan | Type: sensor_msgs/msg/LaserScan | Count: 3000 | Serialization Format: cdr
                   Topic: /imu  | Type: sensor_msgs/msg/Imu       | Count: 24000 | Serialization Format: cdr
                   Topic: /tf   | Type: tf2_msgs/msg/TFMessage    | Count: 12000 | Serialization Format: cdr
                   Topic: /tf_static | Type: tf2_msgs/msg/TFMessage | Count: 1 | Serialization Format: cdr
```

`ros2 bag info --verbose` (where available) adds per-topic QoS details.

### Storage Plugins

| Property | `mcap` | `sqlite3` |
| --- | --- | --- |
| File extension | `.mcap` | `.db3` |
| Format | Append-friendly container with chunks, indexes, schemas, and optional chunk compression | SQLite database (messages and topics tables) |
| Seeking and random access | Chunk index supports efficient time-range reads | Indexed by timestamp in a database |
| Self-describing schemas | Message definitions can be embedded, which helps external tools | Types stored by name only |
| Crash tolerance | Format is designed for recovery of data written so far (external recovery tools exist) | Depends on SQLite journaling and durability settings |
| Tooling ecosystem | Foxglove, the `mcap` CLI, many log tools | Standard SQLite tooling can open the file |
| Default | Default in current distributions per the upstream repository (changelog shows MCAP set as default in the 0.19 release line, which corresponds to Iron and newer) | Default in Humble and older |

Check which plugin is the default on a given installation with `ros2 bag record --help` or by reading `Storage id` from a freshly recorded bag. Select explicitly with `-s mcap` or `-s sqlite3` for reproducible behavior. Reading auto-detects the plugin from the bag, but `-s` on any verb forces one.

Plugins are discovered through the ament index (`ros2 bag list storage`). On a distribution where `mcap` is not installed by default, install `ros-<distro>-rosbag2-storage-mcap`.

**Plugin configuration.** `--storage-config-file` points to a YAML file of plugin-specific settings (for example, chunk size and compression for `mcap`, or journaling and page settings for `sqlite3`). `--storage-preset-profile` selects a named preset where the plugin defines them (for example `zstd_fast` or `zstd_small` for `mcap`, and `resilient` or `optimize_for_performance` for `sqlite3`). Preset and key names are plugin-version-dependent, so consult the plugin README for the installed version.

### Installation

```bash
# Full CLI plus transport, bundled storage plugins, and Python bindings
sudo apt install ros-$ROS_DISTRO-ros2bag ros-$ROS_DISTRO-rosbag2

# Minimal footprint
sudo apt install ros-$ROS_DISTRO-ros2bag ros-$ROS_DISTRO-rosbag2-transport

# Plugin availability
ros2 bag list storage
ros2 bag list compressor
ros2 bag list converter
```

For source builds, clone `ros2/rosbag2` on the branch that matches the installed distribution and build it in an overlay workspace with `colcon build`. Mixing a rosbag2 branch from a different distribution than the rest of the workspace is unsupported.

### Recording

#### Core workflow

```bash
# Record specific topics
ros2 bag record -o run_001 /scan /imu /tf /tf_static /odom

# Record everything currently on the graph, discovering new topics as they appear
ros2 bag record -a -o run_002

# Choose storage explicitly
ros2 bag record -s mcap -o run_003 /scan /imu
```

Stop recording with `Ctrl+C` (SIGINT). The recorder flushes its cache, closes the files, and writes `metadata.yaml`.

#### Topic selection

| Option | Effect |
| --- | --- |
| positional topic names | Record only those topics. They need not exist at start, and they are recorded once discovered |
| `-a`, `--all` | Record all discovered topics, excluding hidden ones unless asked |
| `-e`, `--regex` | Record topics matching a regular expression |
| `-x`, `--exclude-regex` | Exclude topics matching a regular expression |
| `--include-hidden-topics` | Include hidden topics (names with a leading underscore after a namespace separator, such as action internals) |
| `--include-unpublished-topics` | Include topics that have no publishers yet |
| `--no-discovery` | Disable continuous discovery. Only topics present at start are recorded |
| `--polling-interval` | Discovery polling period in milliseconds |

Newer distributions add explicit exclusion lists such as `--exclude-topics` and `--exclude-topic-types`. Confirm with `--help`.

**Discovery latency.** The recorder cannot subscribe before it discovers a publisher, so the first messages from a late-discovered publisher can be missed. Start the recorder before the publishers when the first seconds matter, and use explicit topic names with discovery enabled.

#### QoS adaptation

When recording, rosbag2 inspects the QoS profiles that existing publishers offer on each topic and chooses a compatible subscription profile:

- If every publisher is `reliable`, the subscription is `reliable`. If any publisher is `best_effort`, the subscription is `best_effort`.
- If every publisher is `transient_local`, the subscription requests `transient_local` so it can receive latched data such as `/tf_static`. Otherwise it uses `volatile`.

The offered profiles are saved in `metadata.yaml`. During replay, the player republishes each topic with those recorded profiles, so subscribers that required, for example, transient-local `/tf_static` continue to work.

Override profiles with a YAML file when adaptation is wrong, for example when a topic has no publisher at start:

```yaml
# override.yaml
/camera/image_raw:
  history: keep_last
  depth: 5
  reliability: best_effort
  durability: volatile
/map:
  history: keep_last
  depth: 1
  reliability: reliable
  durability: transient_local
```

```bash
ros2 bag record --qos-profile-overrides-path override.yaml -o run_004 /camera/image_raw /map
ros2 bag play   --qos-profile-overrides-path override.yaml run_004
```

#### Splitting

By default, all data goes into one file. Splitting limits file size and caps the loss when a file is corrupted.

```bash
ros2 bag record -a -b 1073741824 -o split_by_size        # split near 1 GiB
ros2 bag record -a -d 600        -o split_by_time        # split every 600 s
```

- `-b`, `--max-bag-size` is in **bytes**, and a nonzero value must exceed a small minimum (the upstream documentation cites 86016 bytes).
- `-d`, `--max-bag-duration` is in seconds.
- When both are set, the split occurs at whichever threshold is reached first.
- A running recorder can also be told to split on demand through a service on recent distributions (see *Runtime Control*).

#### Compression

```bash
# Compress each finished file with zstd
ros2 bag record -a -o run_005 -b 536870912 \
  --compression-mode file --compression-format zstd

# Compress each message individually
ros2 bag record -a -o run_006 \
  --compression-mode message --compression-format zstd \
  --compression-threads 2 --compression-queue-size 100
```

| Mode | Behavior | Trade-offs |
| --- | --- | --- |
| `none` (default) | No rosbag2-level compression | Lowest CPU, largest files |
| `file` | Each data file is compressed when it is closed | Typically better ratio on large files. Pair with splitting, otherwise compression happens only at the end of a long recording. Uncompressed data exists on disk until the file closes |
| `message` | Each message is compressed as it is written | Spreads CPU across the recording. The ratio on small messages is typically lower. [Inference] Per-message compression adds CPU load to the writer path and can contribute to cache overflow under heavy load |

`zstd` is the compression format provided by the bundled compression plugin. `mcap` also supports its own chunk-level compression through plugin configuration, which is the more common choice for MCAP bags and avoids rosbag2-level file decompression on replay. Compression ratio depends on content: raw images and point clouds compress well, while already compressed payloads (JPEG, H.264) barely compress.

#### Cache and write behavior

The recorder decouples subscription callbacks from disk I/O with an in-memory message cache that a writer thread drains.

```bash
ros2 bag record -a -o run_007 --max-cache-size 268435456   # 256 MiB
```

- `--max-cache-size` is in bytes. A value of `0` disables caching, and messages are written as they arrive. A larger cache absorbs disk stalls at the cost of memory.
- If the cache fills because the writer cannot keep up, messages are **dropped** and the recorder logs warnings. Dropped messages are not recoverable.
- In **snapshot mode**, the cache acts as a ring buffer instead of a write queue (see *Snapshot Mode*).

#### Snapshot mode

Snapshot mode keeps only the most recent window of data in memory and writes it to disk on demand. This is the standard "black box" pattern for rare faults.

```bash
ros2 bag record --snapshot-mode --max-cache-size 536870912 \
  /scan /imu /tf /camera/image_raw/compressed

# Later, on a fault trigger
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot
```

The covered duration is not fixed. It equals the cache size divided by the incoming data rate:

$$T_{window} \approx \frac{S_{cache}}{R_{in}}$$

where $S_{cache}$ is the cache size in bytes and $R_{in}$ is the aggregate recorded data rate in bytes per second. Size the cache for the required pre-trigger window.

#### Runtime control

On recent distributions the recorder node (default name `rosbag2_recorder`) exposes services from `rosbag2_interfaces`, typically including `pause`, `resume`, `is_paused`, `split_bagfile`, and `snapshot`. Keyboard shortcuts (for example `SPACE` for pause and resume) are available when the recorder runs in an interactive terminal, and `--disable-keyboard-controls` turns them off for unattended runs. Service names and availability vary by distribution.

```bash
ros2 service call /rosbag2_recorder/pause  rosbag2_interfaces/srv/Pause
ros2 service call /rosbag2_recorder/resume rosbag2_interfaces/srv/Resume
ros2 service list | grep rosbag2
```

#### Other recording options

| Option | Purpose |
| --- | --- |
| `-o`, `--output` | Bag directory name |
| `-f`, `--serialization-format` | Convert to a given serialization format when recording (CDR is the default and the only format commonly used) |
| `--use-sim-time` | Run the recorder node on ROS time so it follows `/clock` during simulation |
| `--custom-data KEY=VALUE` | Write user metadata (robot ID, software version, test case) into the bag (recent distributions) |
| `--log-level` | Recorder log verbosity |
| `--storage-config-file`, `--storage-preset-profile` | Plugin tuning |

### Capacity Planning

Recording fails quietly when data rate exceeds sustained write throughput. Compute the budget first.

The aggregate data rate for $n$ recorded topics, with average serialized message size $s_i$ bytes and publish rate $f_i$ hertz, is:

$$R_{in} = \sum_{i=1}^{n} s_i\,f_i$$

An image of width $w$, height $h$, and $b$ bytes per pixel has $s \approx w\,h\,b$ bytes plus a small header.

**Example** (sizes are computed or assumed for illustration):

| Topic | Payload | Size $s$ | Rate $f$ | Data rate |
| --- | --- | --- | --- | --- |
| `/camera/image_raw` | 1920×1080 `rgb8` | 6.22 MB | 30 Hz | 186.6 MB/s |
| `/camera/image_raw/compressed` | JPEG (assumed ~0.25 MB) | 0.25 MB | 30 Hz | 7.5 MB/s |
| `/points` | 100 000 points × 16 B | 1.6 MB | 10 Hz | 16.0 MB/s |
| `/scan` | 1080 ranges + 1080 intensities (`float32`) | ~8.7 KB | 25 Hz | 0.22 MB/s |
| `/imu` | `sensor_msgs/Imu` (~0.3 KB) | 0.3 KB | 200 Hz | 0.06 MB/s |

- **Raw camera plus the rest:** $186.6 + 16.0 + 0.22 + 0.06 \approx 202.9$ MB/s, about 12.2 GB per minute.
- **Compressed camera plus the rest:** $7.5 + 16.0 + 0.22 + 0.06 \approx 23.8$ MB/s, about 1.4 GB per minute.

The minimum cache size to ride out a storage stall of duration $T_{stall}$ seconds is:

$$S_{cache} \ge R_{in}\,T_{stall}$$

For the raw-camera profile with a 1 s stall, $S_{cache} \ge 203$ MB. For the compressed profile with a 2 s stall, $S_{cache} \ge 48$ MB. The first case shows that very high-bandwidth recording needs a fast NVMe device and often a different representation (compressed images) rather than just a bigger cache.

**Practical guidance**

- Record **compressed** image topics (`.../compressed`) or encoded video streams instead of raw frames whenever the consumer can tolerate it.
- Write to local NVMe or equivalent, not a network share, SD card, or the same disk that serves the OS.
- Benchmark sustained sequential write speed with the real recorder, not just a synthetic test.
- Raise the cache to cover expected stalls, and watch for dropped-message warnings in logs.
- Keep large inter-process transfers local. Recording over a congested Wi-Fi link loses messages in the middleware before rosbag2 sees them.
- Reduce load by selecting only the necessary topics, not `-a`.

### Replay

#### Core usage

```bash
ros2 bag play run_001                         # play at recorded speed
ros2 bag play run_001 --rate 0.5              # half speed
ros2 bag play run_001 --loop                  # repeat
ros2 bag play run_001 --start-paused          # begin paused, resume interactively
ros2 bag play run_001 --clock                 # also publish /clock
```

The player reads messages in timestamp order and publishes them on the original topic names and types, using the QoS profiles saved in the bag.

#### Timing model

Let $t_0$ be the timestamp of the first message in the playback window, $t_i$ the timestamp of message $i$, $r$ the playback rate, and $T_{start}$ the wall-clock time playback starts. The scheduled publication time is:

$$T_{pub}(i) = T_{start} + \frac{t_i - t_0}{r}$$

- At $r = 2$, all gaps halve and the aggregate message throughput doubles. Subscribers and the middleware must sustain it.
- Actual publish times deviate from $T_{pub}$ because of OS scheduling and middleware latency, so replay reproduces **average** timing, not exact microsecond timing.
- The timestamps in the bag are the **recorder's receive times**, not the original `header.stamp` values. Header stamps inside the messages are replayed unchanged.

#### Replay options

| Option | Purpose |
| --- | --- |
| `-r`, `--rate` | Playback speed multiplier |
| `-l`, `--loop` | Loop playback |
| `-d`, `--delay` | Wait before starting (seconds), useful for letting subscribers connect |
| `--start-offset` | Start playback at an offset (seconds) from the bag start |
| `--playback-duration` | Stop after a given duration |
| `--playback-until-timestamp` | Stop at an absolute bag timestamp |
| `-p`, `--start-paused` | Begin in the paused state |
| `--topics` | Play only the listed topics |
| `--exclude-topics`, `--exclude-regex` | Exclude topics (availability varies) |
| `-m`, `--remap` | Remap names, like ROS remapping: `--remap /scan:=/scan_replay` |
| `--clock [HZ]` | Publish `/clock` from bag time at the given frequency |
| `-q`, `--read-ahead-queue-size` | Number of messages the reader prefetches |
| `--qos-profile-overrides-path` | Override recorded QoS profiles |
| `--wait-for-all-acked` | Wait (milliseconds) for reliable subscribers to acknowledge before exiting |
| `--disable-keyboard-controls` | Required for non-interactive runs where stdin is unavailable |

Some options (service playback, exclusion lists, playback-until limits) exist only on newer distributions.

#### Runtime control

During playback, interactive keys typically pause and resume (`SPACE`), adjust rate (arrow keys), and step one message while paused. The player node (default name `rosbag2_player`) also provides services such as pause, resume, toggle, `is_paused`, rate get and set, `play_next`, `burst`, and `seek` on recent distributions.

```bash
ros2 service call /rosbag2_player/pause  rosbag2_interfaces/srv/Pause
ros2 service call /rosbag2_player/resume rosbag2_interfaces/srv/Resume
ros2 service call /rosbag2_player/set_rate rosbag2_interfaces/srv/SetRate "{rate: 0.25}"
```

#### Time handling and simulated time

Recorded header stamps refer to the **recording session's** clock. A live node using the system clock will see messages that appear to come from the past. This breaks TF lookups, message synchronization, timeouts, and filters.

The standard solution is simulated time:

```bash
# Terminal 1: player publishes /clock
ros2 bag play run_001 --clock

# Terminal 2: nodes follow /clock
ros2 run my_pkg localizer --ros-args -p use_sim_time:=true
```

Rules:

- When nodes use sim time, exactly **one** `/clock` publisher must exist. If `/clock` was recorded in the bag **and** `--clock` is given, there are two publishers and time jumps. Exclude the recorded `/clock` (`--topics` whitelist or exclusion) or omit `--clock`.
- With `--clock`, the published clock advances at $r$ times wall speed, so rate changes scale simulated time consistently.
- Pause stops the clock. Nodes depending on timers freeze as well, which is the intended behavior.
- Nodes that read the system clock directly (not through ROS time) are unaffected.

#### Avoiding replay conflicts

- **Duplicate publishers.** If the bag includes `/tf` and a live `robot_state_publisher` also runs, two sources publish conflicting transforms. Replay only what the stack under test needs, and exclude topics the live system produces.
- **Late subscribers and latched data.** Replay publishes `/tf_static` once at the start with transient-local durability. When the player process exits, its publishers are destroyed, and late subscribers cannot receive that data. Keep the player alive (loop, long-running test) or provide static transforms from a launch file.
- **Subscriber start order.** Start consumers before playback, and use `--delay` or `--start-paused` so early messages are not lost to discovery.
- **Reliable delivery at exit.** Use `--wait-for-all-acked` in tests so the process does not terminate before reliable subscribers have received the tail of the bag.
- **Missing message types.** The player must load the message type support for every replayed topic. If a type package is not installed or sourced, that topic cannot be published. Source the workspace that built the message packages.
- **Hardware-in-the-loop caution.** Never replay `cmd_vel`, motor commands, or other actuator topics on a robot connected to live hardware unless that is intended.

### Manipulating Bags

#### Reindex

If `metadata.yaml` is missing or inconsistent (for example, the recorder was killed with SIGKILL or the machine lost power), regenerate it from the data files:

```bash
ros2 bag reindex run_001 -s mcap
```

This recovers what the data files contain. Data that was only in the in-memory cache at the time of failure is lost.

#### Convert (merge, split, filter, recompress)

`ros2 bag convert` reads one or more input bags and writes one or more output bags described by a YAML file with a top-level `output_bags` list.

```yaml
# merge.yaml : merge two bags, only selected topics, recompressed
output_bags:
  - uri: merged_run
    storage_id: mcap
    topics: [/scan, /imu, /tf, /tf_static]
    compression_mode: file
    compression_format: zstd
    max_bagfile_size: 1073741824
```

```bash
ros2 bag convert -i run_001 -i run_002 -o merge.yaml
```

```yaml
# split_by_topic.yaml : one input, two outputs
output_bags:
  - uri: perception_only
    topics: [/camera/image_raw/compressed, /points]
  - uri: state_only
    topics: [/odom, /imu, /tf, /tf_static]
```

Each output bag requires `uri` (and a `storage_id` when not using the default). Other keys include `all`, `topics`, `regex`, `exclude`, `max_bagfile_size`, `max_bagfile_duration`, `compression_mode`, `compression_format`, `storage_preset_profile`, `include_hidden_topics`, and `include_unpublished_topics`. An output bag with no topic selection is empty.

Input bags may be given a storage plugin explicitly as a second value after the URI. Without one, the plugin is detected from the bag.

**Merge caveats.** Merged messages are ordered by their recorded timestamps. Bags recorded on different machines carry different clocks, so merging them yields misordered data unless clocks were synchronized (for example with PTP or NTP).

### Programmatic Access

#### Reading in Python

```python
import rosbag2_py
from rclpy.serialization import deserialize_message
from rosidl_runtime_py.utilities import get_message


def read_topic(bag_uri: str, topic: str, storage_id: str = ""):
    reader = rosbag2_py.SequentialReader()
    reader.open(
        rosbag2_py.StorageOptions(uri=bag_uri, storage_id=storage_id),   # "" = auto-detect
        rosbag2_py.ConverterOptions(
            input_serialization_format="cdr",
            output_serialization_format="cdr",
        ),
    )
    reader.set_filter(rosbag2_py.StorageFilter(topics=[topic]))

    type_map = {t.name: t.type for t in reader.get_all_topics_and_types()}
    msg_type = get_message(type_map[topic])

    while reader.has_next():
        name, data, t_ns = reader.read_next()      # t_ns: recorder receive time in nanoseconds
        yield t_ns, deserialize_message(data, msg_type)


for t_ns, scan in read_topic("run_001", "/scan"):
    print(t_ns, min(scan.ranges))
```

Reading deserializes only the requested topic because of the storage filter. For large bags, avoid loading all messages into memory, and process them as a stream.

#### Writing in Python

```python
import rosbag2_py
from rclpy.serialization import serialize_message
from std_msgs.msg import String

writer = rosbag2_py.SequentialWriter()
writer.open(
    rosbag2_py.StorageOptions(uri="synthetic_bag", storage_id="mcap"),
    rosbag2_py.ConverterOptions(input_serialization_format="", output_serialization_format=""),
)

# The TopicMetadata constructor differs between distributions (newer ones add an `id`
# argument). Check help(rosbag2_py.TopicMetadata) for the installed version.
writer.create_topic(
    rosbag2_py.TopicMetadata(
        name="/chatter",
        type="std_msgs/msg/String",
        serialization_format="cdr",
    )
)

for i in range(10):
    msg = String(data=f"sample {i}")
    writer.write("/chatter", serialize_message(msg), i * 100_000_000)   # timestamp in ns

del writer   # closes the bag when the writer is destroyed
```

Synthetic bags are useful for deterministic unit and integration tests.

#### Writing in C++

```cpp
#include <memory>
#include "rclcpp/rclcpp.hpp"
#include "rclcpp/serialized_message.hpp"
#include "rosbag2_cpp/writer.hpp"
#include "std_msgs/msg/string.hpp"

class BagRecorderNode : public rclcpp::Node {
public:
  BagRecorderNode() : Node("bag_recorder"), writer_(std::make_unique<rosbag2_cpp::Writer>()) {
    writer_->open("chatter_bag");
    // A serialized-message callback receives raw bytes, so no deserialization cost.
    subscription_ = create_subscription<std_msgs::msg::String>(
      "chatter", 10,
      [this](std::shared_ptr<rclcpp::SerializedMessage> msg) {
        writer_->write(msg, "chatter", "std_msgs/msg/String", this->now());
      });
  }

private:
  std::unique_ptr<rosbag2_cpp::Writer> writer_;
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr subscription_;
};
```

For the standard recording and replay behavior, prefer the stock `ros2 bag` executables or the `rosbag2_transport` recorder and player, since they already handle discovery, QoS adaptation, caching, and compression. The `Writer` API suits recorders that must capture custom data paths. Header include paths and API signatures are version-dependent, so build against the installed distribution's headers.

#### Launching a recorder

```python
from datetime import datetime

from launch import LaunchDescription
from launch.actions import ExecuteProcess

TOPICS = ["/scan", "/imu", "/tf", "/tf_static", "/odom",
          "/joint_states", "/camera/image_raw/compressed", "/diagnostics"]


def generate_launch_description():
    out = "bags/run_" + datetime.now().strftime("%Y%m%d_%H%M%S")
    return LaunchDescription([
        ExecuteProcess(
            cmd=["ros2", "bag", "record", "-s", "mcap", "-o", out,
                 "--max-cache-size", "268435456",
                 "-b", "1073741824",
                 "--custom-data", "robot_id=amr_07",
                 *TOPICS],
            output="screen",
            # Give the recorder time to flush and write metadata on shutdown
            sigterm_timeout="30",
            sigkill_timeout="30",
        ),
    ])
```

Launch stops child processes with SIGINT first, then escalates to SIGTERM and SIGKILL after the configured timeouts. Short timeouts can kill the recorder before it writes `metadata.yaml`. Use `--custom-data` only on distributions that support it. Some distributions also provide the recorder and player as composable components, which allows in-process zero-serialization-copy deployment, but node plugin names and parameters vary by version.

### Robotics Workflows

#### What to record on a mobile robot

| Group | Topics | Notes |
| --- | --- | --- |
| Transforms | `/tf`, `/tf_static` | Always required to interpret any spatial data. Replay both |
| State | `/odom`, `/joint_states`, `/imu`, `/battery_state` | Small and high value |
| Perception | `/scan`, `/points`, `/camera/*/compressed`, `/camera/*/camera_info` | Prefer compressed images. Record `camera_info` for calibration |
| Planning and control | `/cmd_vel`, `/plan`, `/goal_pose`, `/map` | `/map` is transient-local, so rely on QoS adaptation or an override |
| Health | `/diagnostics`, `/rosout`, `/parameter_events` | Cheap and essential for post-mortems |
| Simulation | `/clock` | Record it only when replaying with the same sim stack |

Record the **inputs** needed to reproduce behavior and the **outputs** needed to judge it. Missing inputs make replay impossible, and missing outputs make comparison impossible.

#### Regression test with replay

A `launch_testing` scenario replays a fixed bag into a node and asserts on its output.

```python
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest
import rclpy
from geometry_msgs.msg import PoseStamped
from launch.actions import ExecuteProcess, TimerAction

BAG = "/data/regression/corridor_run"


@pytest.mark.launch_test
def generate_test_description():
    dut = launch_ros.actions.Node(
        package="my_pkg", executable="localizer",
        parameters=[{"use_sim_time": True}],
    )
    player = ExecuteProcess(
        cmd=["ros2", "bag", "play", BAG, "--clock",
             "--topics", "/scan", "/imu", "/tf_static",
             "--wait-for-all-acked", "2000",
             "--disable-keyboard-controls"],
        output="screen",
    )
    # Start playback after the node under test has had time to come up
    return launch.LaunchDescription([
        dut,
        TimerAction(period=3.0, actions=[player]),
        launch_testing.actions.ReadyToTest(),
    ])


class TestLocalizer(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()
        cls.node = rclpy.create_node("test_listener")

    @classmethod
    def tearDownClass(cls):
        cls.node.destroy_node()
        rclpy.shutdown()

    def test_pose_published(self):
        received = []
        self.node.create_subscription(PoseStamped, "/pose", received.append, 10)
        deadline = time.time() + 30.0
        while time.time() < deadline and len(received) < 50:
            rclpy.spin_once(self.node, timeout_sec=0.1)
        self.assertGreaterEqual(len(received), 50)
```

Guidelines for stable replay tests:

- Use a **small, curated bag** with a known purpose, stored with its expected outputs.
- Replay only inputs. Never replay the topics the test asserts on.
- Prefer assertions on **tolerances** (pose error within a bound) over exact values, because timing differs run to run.
- Pin the bag and the software version together, and record the `custom_data` or a sidecar manifest.

#### Fault capture

For rare field faults, run the recorder in snapshot mode with a pre-trigger window sized by $T_{window} \approx S_{cache} / R_{in}$. Wire the snapshot service call into the supervisor or the fault handler of the robot application. Pair snapshots with `/diagnostics` and `/rosout` so the cause is visible in the capture.

### Visualization and Tooling

| Tool | Use |
| --- | --- |
| `ros2 bag info` | Summary: duration, counts, types, QoS |
| RViz2 | Visualize replayed topics with `use_sim_time:=true` and `--clock` |
| `rqt_bag` | GUI timeline browsing (rosbag2 support depends on distribution and package version) |
| Foxglove | Browses MCAP bags directly, plots, 3D panels, and image panels |
| PlotJuggler | Time-series plotting of numeric fields, including from rosbag2 |
| `mcap` CLI | Inspect, filter, and recover `.mcap` files outside ROS |
| `rosbag2_py` | Scripted analysis, dataset extraction, and conversion |

External tools that read `.mcap` files can often work without a ROS installation, which makes MCAP convenient for sharing data with collaborators.

### Data Management

- **Naming.** Use sortable, unique directory names that encode date, robot, and test (`2026-10-01_amr07_corridor_r03`).
- **Metadata.** Store robot ID, software commit, map version, and operator notes using `--custom-data` or a sidecar manifest file.
- **Time synchronization.** Synchronize clocks between machines (PTP or NTP) when merging bags or correlating them with external logs.
- **Integrity.** Compute checksums when archiving. Treat bags missing `metadata.yaml` as suspect until reindexed.
- **Retention.** Keep raw bags for a defined period, then keep a filtered, compressed derivative (selected topics, zstd).
- **Privacy and security.** Camera, microphone, GPS, and network-derived data may be sensitive. Apply data-handling policy before sharing bags, and filter topics with `convert` when necessary.
- **Long-term readability.** Record the distribution name and message package versions. Custom message types change over time, so a bag is readable only when the matching message definitions are available. MCAP's embedded schemas help external tools but do not remove the need for type support when replaying through ROS 2.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `ros2 bag play` publishes but a node receives nothing | QoS mismatch, or subscriber started after latched data was sent | Compare QoS with `ros2 topic info -v`. Use overrides, start the subscriber first, or use `--delay` |
| TF errors such as "extrapolation into the past" during replay | Nodes on wall time while stamps are from the recording | Use `--clock` and `use_sim_time:=true` on all consuming nodes |
| Time jumps backward or oscillates | Two `/clock` publishers (recorded `/clock` plus `--clock`) | Remove one source |
| Duplicate or conflicting TF | Live `robot_state_publisher` plus replayed `/tf` | Exclude `/tf` from replay or stop the live publisher |
| Missing first seconds of a topic | Discovery latency at record start | Start the recorder before publishers. Name topics explicitly |
| Recorder logs dropped or discarded messages | Cache full, disk or CPU too slow, heavy per-message compression | Raise `--max-cache-size`, use faster storage, record compressed images, drop `message` compression |
| Recorded file is empty or tiny | Topic type or QoS prevented subscription, or topic never published | Check `ros2 topic hz`. Use a QoS override. Check topic names and namespaces |
| `metadata.yaml` missing | Recorder killed or crashed | `ros2 bag reindex <bag> -s <plugin>` |
| "failed to load type support" or unknown type on play | Message package not built or sourced | Source the workspace that provides the message packages |
| `Storage plugin not found` | Plugin package not installed | Install the plugin package. Verify with `ros2 bag list storage` |
| Playback cannot keep up at high rate | Subscribers or middleware saturated | Lower `--rate`, increase `--read-ahead-queue-size` if reading is the limit, replay fewer topics |
| Bag will not read on another machine | Different distribution or storage plugin | Install matching plugins and message packages. Convert to a common format with `ros2 bag convert` |
| Recording over Wi-Fi misses messages | Loss in the transport layer | Record on the robot, then transfer the bag |
| Output directory already exists error | Reused `-o` name | Use unique names per run (timestamped) |

### Best Practices

- Record **on the robot**, to local fast storage, with a cache sized by the capacity formulas.
- Select topics deliberately. Reserve `-a` for exploration.
- Always include `/tf_static` and `camera_info` or calibration data, because bags without them are often unusable.
- Prefer MCAP with chunk compression for large field recordings, and split into bounded files.
- Shut down the recorder with SIGINT and generous timeouts, and verify with `ros2 bag info` after each run.
- Run replay with `--clock` and `use_sim_time:=true`, and make sure exactly one `/clock` source exists.
- Replay only inputs into a stack under test. Never replay actuator commands onto live hardware.
- Treat bags as versioned artifacts: pair them with the software version, message definitions, and a manifest.
- Automate bag-based regression tests in CI with small curated bags.

### Limitations

- **Timing fidelity.** Replay reproduces average timing, not exact scheduling. It cannot reproduce OS jitter or the original publisher's executor behavior.
- **Receive-time stamps.** The bag timestamp is the time the recorder received a message, which includes discovery and transport delay.
- **Middleware dependence.** Messages recorded in a middleware-specific serialization may need conversion for a different middleware, and CDR is the practical interchange format.
- **Loss under overload.** Messages dropped in the middleware or the cache are not recorded, and the bag gives no direct record of what was lost beyond logs.
- **Non-determinism.** Replay into a stateful system with external inputs (clocks, random seeds, parallel callbacks) can still produce different outputs on each run.
- **Services and actions.** Recording and replaying service requests and action traffic has limited and version-dependent support. Action internals are hidden topics, and replaying them does not reconstruct a coherent action client-server interaction.
- **Schema drift.** Changing a message definition invalidates the bag's interpretability under the new definition unless the old definition remains available.

**Conclusion**

rosbag2 provides a pluggable pipeline for capturing serialized ROS 2 message streams into bags and publishing them back with preserved relative timing. Reliable use depends on three disciplines. The first is capacity planning, meaning data-rate math, cache sizing, and fast local storage. The second is QoS and time correctness, meaning offered-QoS capture, QoS overrides where needed, and `--clock` with `use_sim_time` so consumers interpret old data on the right clock. The third is operational hygiene, meaning controlled shutdown, reindexing for recovery, topic selection, metadata, and conflict avoidance during replay. With those in place, bags serve as field recorders, development fixtures, and regression-test inputs for robot software.

**Related Topics**

- ROS 2 Quality of Service policies and compatibility rules
- Simulated time, `/clock`, and clock synchronization (NTP and PTP) in multi-machine systems
- TF2 buffering, static transforms, and lookup behavior with historical data
- MCAP format internals: chunks, indexes, schemas, and recovery tooling
- Service introspection and recording service traffic
- Foxglove, PlotJuggler, and `rqt_bag` workflows for log analysis
- `launch_testing` and CI pipelines with bag-based regression tests
- Composable-node recorders and zero-copy transport considerations
- Dataset curation: filtering, labeling, and export from bags for machine learning
- Fleet logging architectures: on-robot recording, upload policies, and retention