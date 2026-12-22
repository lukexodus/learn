## Data Recording Formats (rosbag2, MCAP)


### Purpose and Scope

A **data recording format** defines how timestamped, heterogeneous robot data (sensor streams, commands, transforms, diagnostics, logs) is laid out in a file so it can be written reliably in real time and read back later for replay, debugging, analysis, simulation, and machine-learning dataset construction.

In ROS 2 systems, two names dominate:

- **rosbag2** is the recording and playback *framework* (CLI, C++/Python APIs, plugin architecture). It does not define a single file format. It delegates persistence to **storage plugins**.
- **MCAP** is an open, container-level *file format* for multimodal timestamped data. It is the storage format used by the `mcap` storage plugin of rosbag2 and is also usable outside ROS.

This topic covers format requirements, the rosbag2 architecture, the SQLite3 and MCAP storage layouts, the MCAP binary structure, configuration and tuning, command-line and programmatic usage, capacity planning, integrity and recovery, migration, and common pitfalls. Command flags, defaults, and metadata versions differ between ROS 2 distributions, so verify them against the documentation of the distribution you deploy.

**Key Points**

- rosbag2 is a framework with pluggable storage backends. MCAP and SQLite3 are the two standard backends. The MCAP plugin has been the default for `ros2 bag record` since ROS 2 Iron, while Humble defaults to SQLite3. Pass `--storage mcap` (or `-s mcap`) explicitly in deployment scripts so behavior does not depend on the distribution.
- A good recording format is append-friendly, crash-tolerant, indexed for random access, self-describing (embedded schemas), compressible without losing seekability, and efficient to write at high data rates.
- MCAP stores messages in optionally compressed **chunks**, with per-chunk **message indexes** and a trailing **summary** section, so tools can seek by time and topic without scanning the whole file.
- rosbag2 records messages in their **serialized** form (CDR for ROS 2) without deserializing them, which keeps the recorder cheap and independent of message definitions at write time.
- Recording options trade write throughput, CPU, file size, and read-time features against each other. Disabling indexes or CRCs speeds up writing but weakens seeking and integrity checking.
- Recording is a best-effort process. Queue overflows, slow storage, and discovery gaps cause lost messages, so capacity planning and loss monitoring are part of the design.

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Bag** | A recording of messages from a set of topics, with metadata. In rosbag2, a bag is a directory (or a single file, for readers that accept it). |
| **Storage plugin** | A rosbag2 component that implements persistence for one on-disk format (`sqlite3`, `mcap`). |
| **Serialization format** | The wire encoding of message payloads. ROS 2 uses **CDR** (Common Data Representation, the OMG encoding used by DDS) for messages. |
| **Serialized message** | The raw encoded bytes of a message, stored without being decoded into a language object. |
| **Topic metadata** | Topic name, type name, serialization format, and offered QoS profiles. |
| **Schema** | The definition of a message type (for example a ROS `.msg` text, a Protobuf descriptor, a JSON Schema). |
| **Channel (MCAP)** | A stream of messages on one topic with one schema and one message encoding. |
| **Chunk (MCAP)** | A block of records, optionally compressed, that is the unit of compression and random access. |
| **Message index** | Per-channel list of message timestamps and offsets within a chunk. |
| **Summary section** | MCAP data at the end of the file (schemas, channels, statistics, chunk indexes) that lets readers avoid a full scan. |
| **Profile (MCAP)** | A named convention for how MCAP fields are used by a given ecosystem (for example `ros2`). |
| **log_time / publish_time** | MCAP message timestamps. `log_time` is when the message was recorded, `publish_time` is when the source published it, if known. |
| **Compression (file-level)** | Compressing the whole bag file after it is closed. Breaks direct indexed access to the compressed file. |
| **Compression (chunk-level)** | Compressing each chunk independently inside the file, preserving random access. |
| **Message loss** | Messages published but not recorded due to discovery gaps, queue overflow, or write bottlenecks. |
| **Snapshot mode** | Recording into an in-memory ring buffer that is only written to disk on demand. |

---

### Requirements for Robotics Recording Formats

| Requirement | Why it matters |
| --- | --- |
| **Append-only, streaming writes** | The recorder cannot rewrite earlier data while the robot is running. |
| **Crash tolerance** | Power loss, e-stop, or a process kill should lose only the most recent data, not the entire file. |
| **High sustained write throughput** | Cameras and LiDAR can produce tens to hundreds of MB/s. |
| **Low recorder overhead** | Recording competes with perception and control for CPU and memory bandwidth. |
| **Random access by time and topic** | Visualization and analysis tools must jump to a time window without reading everything. |
| **Self-describing** | Files should carry or reference schemas so they remain readable years later and by non-ROS tools. |
| **Multiple topics and encodings** | A single file holds ROS, Protobuf, JSON, and other payloads. |
| **Compression without losing seekability** | Disk space is limited on robots and in upload pipelines. |
| **Integrity checking** | CRCs help detect corruption on flaky storage or after transfer. |
| **Extensibility** | Attachments (calibration files, maps) and metadata (robot ID, software version) travel with the data. |
| **Open specification and multi-language libraries** | Avoids lock-in to one tool chain. |

---

### Format Landscape

| Format | Structure | Indexed | Compression | Embedded schemas | Typical use |
| --- | --- | --- | --- | --- | --- |
| **ROS 1 bag (v2.0)** | Chunked binary container with chunk and connection index records | Yes | Per chunk (bz2, lz4) | Message definitions in connection records | ROS 1 systems and legacy data |
| **rosbag2 SQLite3 (`.db3`)** | SQLite database with `messages`, `topics` tables | Yes (SQLite B-tree and a timestamp index) | Optional rosbag2-level file or message compression | No (type names only) | Default in older ROS 2 distributions, simple tooling |
| **rosbag2 MCAP (`.mcap`)** | MCAP container (chunks, indexes, summary) | Yes | Per chunk (zstd, lz4) | Yes (ROS 2 message definitions embedded) | Current default in newer ROS 2 distributions, Foxglove, cross-ecosystem |
| **PX4 ULog / ArduPilot DataFlash** | Domain-specific log formats for flight controllers | Format dependent | Usually none | Self-describing format definitions | Autopilot logs |
| **Columnar formats (Parquet, Arrow, HDF5)** | Table or array oriented | Yes (columnar metadata) | Yes | Column schemas | Post-hoc analytics and ML pipelines, not live multi-schema recording |
| **Text logs, CSV, JSON Lines** | Line-oriented | No | External | No | Low-rate telemetry, event logs, debugging |

Columnar formats are usually produced by *converting* recordings after the fact. They are a poor fit for the recording path itself because incoming data has many different schemas and arrives as a continuous stream.

---

### rosbag2 Architecture

rosbag2 separates concerns into layers so that the storage format can change without changing the recorder or player logic.

```mermaid
flowchart TD
    A[ros2 bag CLI / launch / Python API] --> B[rosbag2_transport: Recorder and Player nodes]
    B --> C[rosbag2_cpp: Writer, Reader, SequentialCompression]
    C --> D[Converter: serialization format conversion]
    C --> E[Storage plugin interface: rosbag2_storage]
    E --> F[sqlite3 plugin: .db3]
    E --> G[mcap plugin: .mcap]
    C --> H[Compression plugins: zstd]
    B --> I[Generic subscriptions: serialized messages]
    I --> J[DDS / RMW topics]
```

#### Recording Data Path

1. **Discovery**: the recorder node discovers topics (a fixed list, a regex, or all topics) and creates *generic subscriptions* that receive messages as raw serialized bytes.
2. **QoS adaptation**: the recorder inspects the QoS profiles offered by publishers and adopts compatible settings, so that topics such as latched transforms are captured. Overrides are possible through a QoS override YAML file.
3. **Message cache**: incoming messages are placed in an in-memory cache. A writer thread drains the cache to the storage plugin in batches.
4. **Storage write**: the plugin writes records (SQLite rows or MCAP records) to the current file.
5. **Splitting**: when a size or duration limit is reached, the writer closes the file and opens the next one, and the bag metadata is updated.
6. **Finalization**: on shutdown, the plugin writes its closing structures (the MCAP summary and footer, or the SQLite commit) and rosbag2 writes `metadata.yaml`.

Since messages stay serialized, recording does not require the message type libraries to decode payloads, and the CPU cost is dominated by copying, compression, and I/O. Playback only needs type support when publishing, because the player publishes the stored bytes through serialized publishers.

#### Bag Directory Layout



```
my_bag/
├── metadata.yaml
├── my_bag_0.mcap
├── my_bag_1.mcap        # present when file splitting is enabled
└── ...
```

**Example**: simplified `metadata.yaml` (field set and version number vary by distribution)

```yaml
rosbag2_bagfile_information:
  version: 9
  storage_identifier: mcap
  relative_file_paths:
    - my_bag_0.mcap
  duration:
    nanoseconds: 120000000000
  starting_time:
    nanoseconds_since_epoch: 1760000000000000000
  message_count: 41520
  topics_with_message_count:
    - topic_metadata:
        name: /scan
        type: sensor_msgs/msg/LaserScan
        serialization_format: cdr
        offered_qos_profiles: "- history: 3\n  depth: 0\n  reliability: 1\n  durability: 2 ..."
      message_count: 1200
    - topic_metadata:
        name: /tf_static
        type: tf2_msgs/msg/TFMessage
        serialization_format: cdr
        offered_qos_profiles: "..."
      message_count: 1
  compression_format: ""
  compression_mode: ""
  files:
    - path: my_bag_0.mcap
      starting_time:
        nanoseconds_since_epoch: 1760000000000000000
      duration:
        nanoseconds: 120000000000
      message_count: 41520
```

The `offered_qos_profiles` entries are what lets the player recreate publishers with compatible QoS (for example transient-local durability for static transforms). Newer distributions also record a type description hash per topic and may support user-defined `custom_data` key-value pairs, which is useful for tagging a bag with a robot ID or software version. Treat these as version-dependent.

---

### Message Serialization (CDR)

ROS 2 messages are serialized with **CDR**. A serialized message starts with a 4-byte encapsulation header (representation identifier and options, for example little-endian CDR), followed by the payload. Primitive fields are aligned to their own size relative to the start of the payload, so padding bytes appear between fields. Strings carry a 4-byte length including the terminating NUL. Sequences carry a 4-byte element count.

Consequences for recording:

- The bytes stored in a bag are exactly what travels over DDS (when the RMW uses CDR), so no re-encoding is needed on the write path.
- Two CDR messages with the same logical content can differ in size because of alignment padding, so size estimates should be based on measured serialized sizes.
- Reading a message requires the exact message definition that produced it. This is why embedding schemas (MCAP) greatly improves long-term readability.

---

### The SQLite3 Storage Plugin

The `sqlite3` plugin stores a bag in a SQLite database file with the extension `.db3`.

#### Schema (conceptual)

| Table | Purpose |
| --- | --- |
| `schema` | Schema version of the bag storage layout. |
| `metadata` | Serialized bag metadata (in newer layouts). |
| `topics` | One row per topic: id, name, type, serialization format, offered QoS profiles. |
| `messages` | One row per message: id, topic id, timestamp (nanoseconds), data (BLOB). An index on the timestamp supports ordered reads. |

**Example**: inspecting a `.db3` bag directly

```bash
sqlite3 my_bag_0.db3 "SELECT id, name, type FROM topics;"
sqlite3 my_bag_0.db3 "SELECT topic_id, COUNT(*) FROM messages GROUP BY topic_id;"
sqlite3 my_bag_0.db3 \
  "SELECT timestamp, length(data) FROM messages WHERE topic_id = 1 ORDER BY timestamp LIMIT 5;"
```

#### Strengths and Limitations

| Aspect | Notes |
| --- | --- |
| **Strengths** | Ubiquitous tooling (any SQLite client), simple mental model, ACID semantics when configured conservatively. |
| **Write modes** | A write-optimized configuration gives higher throughput but risks corruption if recording is interrupted. A more resilient configuration gives safety at the cost of throughput. The plugin accepts a storage configuration file for SQLite pragmas. |
| **Schemas** | Only the type name is stored. Readers must have the message package installed. |
| **Compression** | Not chunk-based. rosbag2 offers file-level or message-level compression, and these are layered on top of the format. |
| **Cross-ecosystem tooling** | Visualization tools often support it, but the format is ROS-specific and not designed for multi-encoding data. |

---

### MCAP Format Deep Dive

MCAP (pronounced "em-cap") is a container format for pub/sub-style timestamped data. It is not tied to ROS and supports any message encoding (ROS 1, ROS 2 CDR, Protobuf, FlatBuffers, JSON, and others).

#### File Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 560" width="100%" role="img" aria-label="MCAP file layout (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>MCAP File Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="560" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">MCAP File Layout (svg_diagram)</text>
<rect x="40" y="40" width="360" height="34" rx="4" fill="#f1f5f9" stroke="#475569" />
<text x="220" y="62" text-anchor="middle" fill="#0f172a">Magic: 89 4D 43 41 50 30 0D 0A (8 bytes)</text>
<rect x="40" y="76" width="360" height="34" rx="4" fill="#e0f2fe" stroke="#475569" />
<text x="220" y="98" text-anchor="middle" fill="#0f172a">Header record (profile, library)</text>
<rect x="40" y="112" width="360" height="250" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="52" y="130" font-weight="bold" fill="#0f172a">Data section</text>
<rect x="56" y="140" width="328" height="30" rx="4" fill="#fef3c7" stroke="#475569" />
<text x="220" y="160" text-anchor="middle" fill="#0f172a">Schema / Channel records (as first used)</text>
<rect x="56" y="174" width="328" height="82" rx="4" fill="#dcfce7" stroke="#475569" />
<text x="68" y="192" fill="#0f172a" font-weight="bold">Chunk (optionally compressed)</text>
<text x="68" y="210" fill="#0f172a">Message, Message, Message, ...</text>
<text x="68" y="228" fill="#0f172a">(may also hold Schema / Channel records)</text>
<text x="68" y="246" fill="#0f172a">fields: start/end time, sizes, CRC, compression</text>
<rect x="56" y="260" width="328" height="30" rx="4" fill="#ede9fe" stroke="#475569" />
<text x="220" y="280" text-anchor="middle" fill="#0f172a">Message Index records (one per channel in chunk)</text>
<rect x="56" y="294" width="328" height="30" rx="4" fill="#dcfce7" stroke="#475569" />
<text x="220" y="314" text-anchor="middle" fill="#0f172a">Chunk, Message Index, Chunk, Message Index, ...</text>
<rect x="56" y="328" width="328" height="26" rx="4" fill="#fce7f3" stroke="#475569" />
<text x="220" y="345" text-anchor="middle" fill="#0f172a">Attachment and Metadata records (optional)</text>
<rect x="40" y="364" width="360" height="30" rx="4" fill="#e0f2fe" stroke="#475569" />
<text x="220" y="384" text-anchor="middle" fill="#0f172a">Data End record (data section CRC)</text>
<rect x="40" y="396" width="360" height="110" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="52" y="414" font-weight="bold" fill="#0f172a">Summary section (optional but recommended)</text>
<text x="56" y="434" fill="#0f172a">Schema and Channel records (repeated)</text>
<text x="56" y="452" fill="#0f172a">Statistics record (counts, time range)</text>
<text x="56" y="470" fill="#0f172a">Chunk Index records (time range, offsets)</text>
<text x="56" y="488" fill="#0f172a">Attachment Index, Metadata Index, Summary Offset</text>
<rect x="40" y="508" width="360" height="26" rx="4" fill="#e0f2fe" stroke="#475569" />
<text x="220" y="525" text-anchor="middle" fill="#0f172a">Footer (summary_start, summary_offset_start, CRC) + Magic</text>
<rect x="470" y="150" width="270" height="170" rx="6" fill="#fffbeb" stroke="#92400e" />
<text x="482" y="170" font-weight="bold" fill="#0f172a">Record framing</text>
<text x="482" y="192" fill="#0f172a">opcode : 1 byte</text>
<text x="482" y="210" fill="#0f172a">length : 8 bytes (uint64, little endian)</text>
<text x="482" y="228" fill="#0f172a">content: length bytes</text>
<text x="482" y="252" fill="#0f172a">strings: uint32 length + UTF-8</text>
<text x="482" y="270" fill="#0f172a">maps / arrays: uint32 byte length prefix</text>
<text x="482" y="294" fill="#0f172a">Readers skip unknown opcodes using length</text>
<line x1="470" y1="450" x2="404" y2="450" stroke="#334155" stroke-width="1.5" marker-end="url(#mcarr)" />
<text x="474" y="440" fill="#0f172a" font-size="11">Readers start here:</text>
<text x="474" y="456" fill="#0f172a" font-size="11">seek to end, read footer,</text>
<text x="474" y="472" fill="#0f172a" font-size="11">jump to summary</text>
</svg>

#### Record Types

| Opcode | Record | Purpose |
| --- | --- | --- |
| `0x01` | Header | Profile string and writer library identification. |
| `0x02` | Footer | Offsets of the summary and summary offset sections, plus a summary CRC. |
| `0x03` | Schema | Schema id, name, encoding, and schema bytes. |
| `0x04` | Channel | Channel id, schema id, topic, message encoding, and a string-to-string metadata map. |
| `0x05` | Message | Channel id, sequence, log time, publish time, and payload bytes. |
| `0x06` | Chunk | Time range, uncompressed size, uncompressed CRC, compression name, and the (possibly compressed) records. |
| `0x07` | Message Index | For one channel in one chunk: pairs of (log time, offset in the uncompressed chunk). |
| `0x08` | Chunk Index | For summary: chunk time range, file offset, sizes, compression, and offsets of message indexes. |
| `0x09` | Attachment | Named binary file with media type and timestamps (calibration, maps, configs). |
| `0x0A` | Attachment Index | Summary index of attachments. |
| `0x0B` | Statistics | Total message, channel, schema, chunk counts, time range, and per-channel message counts. |
| `0x0C` | Metadata | Named key-value map (robot ID, software revision, operator notes). |
| `0x0D` | Metadata Index | Summary index of metadata records. |
| `0x0E` | Summary Offset | Locations of the first record of each summary record group. |
| `0x0F` | Data End | End of the data section and a CRC over it. |

A schema id of `0` is reserved to mean "no schema", which is used by schemaless encodings.

#### Fixed Landmarks

- The file starts and ends with the 8-byte magic sequence `89 4D 43 41 50 30 0D 0A`. The leading `0x89` and the CR-LF pair help detect text-mode transfer corruption.
- The footer record is 29 bytes (1 opcode, 8 length, 20 content) followed by the closing magic, so a reader can find it at a fixed offset of 37 bytes from the end of the file.

#### Indexed Read Algorithm

```mermaid
sequenceDiagram
    participant R as Reader
    participant F as MCAP file
    R->>F: Read leading magic and header
    R->>F: Seek to end minus 37 bytes, read footer
    F-->>R: summary_start, summary_offset_start
    R->>F: Read summary section
    F-->>R: Schemas, channels, statistics, chunk indexes
    R->>R: Select chunks overlapping the time window
    loop For each selected chunk
        R->>F: Read message index records (wanted channels only)
        R->>F: Read chunk, decompress
        R->>R: Extract only messages at indexed offsets
    end
    R->>R: Merge by log time across chunks
```

If the summary is missing (for example after a crash), the reader falls back to a linear scan of the data section, or a recovery tool rebuilds a valid file.

#### Chunking, Indexing, and the Trade-offs

| Feature | Benefit | Cost |
| --- | --- | --- |
| **Chunks** | Unit of compression and random access, bounded memory when reading | Messages in one chunk are written together, so a crash can lose the open chunk |
| **Per-chunk compression (zstd, lz4)** | Smaller files, files remain seekable | CPU use on the recorder |
| **Message index** | Seek by time and read a subset of topics efficiently | Extra bytes per message and extra write work |
| **Summary section** | Instant file overview, no full scan, remote reads with HTTP range requests | Written only at clean close, so a crash leaves a file without a summary |
| **CRCs (chunk, data, summary)** | Detect corruption | CPU use during writing and verification |
| **Unchunked mode** | Lowest write overhead, simple | No compression, no efficient topic filtering |

#### Per-Message Overhead

A Message record has a fixed header: 1 byte opcode, 8 bytes length, 2 bytes channel id, 4 bytes sequence, 8 bytes log time, and 8 bytes publish time, which gives 31 bytes before the payload. A message index entry adds 16 bytes (8 bytes time, 8 bytes offset) per message, plus small per-record framing. For a message payload of $s$ bytes, the approximate uncompressed per-message cost is

$$s_{file} \approx s + 31 + 16$$

The relative overhead is $(31+16)/s$. For a 300-byte IMU message this is roughly 16 percent. For a 1 MiB point cloud it is negligible. High-rate small messages are where the format overhead and index writes become visible, and where compression helps most.

#### ROS 2 Profile Mapping

| MCAP element | ROS 2 usage |
| --- | --- |
| Profile | `ros2` |
| Schema name | ROS type name, for example `sensor_msgs/msg/Imu` |
| Schema encoding | `ros2msg` (concatenated `.msg` definitions of the type and its dependencies, separated by delimiter lines such as `MSG: pkg/Type`). Newer tools may also use an IDL-based encoding. |
| Schema data | The message definition text |
| Channel topic | ROS topic name |
| Message encoding | `cdr` |
| Message data | CDR bytes, including the encapsulation header |
| Channel metadata | May carry QoS-related information written by the plugin |

Embedding the definitions is what allows tools such as Foxglove and the `mcap` CLI to decode ROS 2 messages without a ROS installation.

---

### The MCAP Storage Plugin in rosbag2

The `rosbag2_storage_mcap` plugin writes MCAP through the MCAP C++ library. Its writer is tuned by a YAML file passed with `--storage-config-file`, or by a named preset passed with `--storage-preset-profile`.

#### Writer Options

| Option | Type | Effect |
| --- | --- | --- |
| `noChunking` | bool | Write records directly into the data section without chunks. No compression, no efficient filtering. |
| `chunkSize` | bytes | Target uncompressed payload size per chunk. Smaller chunks reduce latency and loss on crash, larger chunks compress better. |
| `compression` | `None`, `Lz4`, `Zstd` | Chunk compression algorithm. |
| `compressionLevel` | `Fastest`, `Fast`, `Default`, `Slow`, `Slowest` | Trade CPU for compression ratio. |
| `forceCompression` | bool | Compress all chunks even if they do not shrink (by default, incompressible chunks are written uncompressed). |
| `noChunkCRC` | bool | Skip chunk CRC calculation. |
| `noMessageIndex` | bool | Skip message index records. Topic filtering and seeking degrade. |
| `noSummary` | bool | Omit the summary section. |
| `noSummaryCRC`, `noAttachmentCRC`, `enableDataCRC` | bool | Control other CRC computations. |
| `noRepeatedSchemas`, `noRepeatedChannels`, `noChunkIndex`, `noStatistics`, `noMetadataIndex`, `noSummaryOffsets` | bool | Advanced summary-section options. |

**Example**: writer options file

```yaml
# mcap_writer_options.yml
noChunkCRC: false
noChunking: false
noMessageIndex: false
noSummary: false
chunkSize: 786432          # 768 KiB, the documented default at the time of writing
compression: "Zstd"
compressionLevel: "Fast"
forceCompression: false
```

```bash
ros2 bag record -s mcap -o run_001 --all --storage-config-file mcap_writer_options.yml
```

#### Preset Profiles

| Preset | Configuration (per plugin documentation) | Intended use |
| --- | --- | --- |
| `fastwrite` | No chunking, no summary CRC. No message index, no chunk compression. | Resource-constrained robots that need maximum write throughput. Post-process afterward. |
| `zstd_fast` | zstd at the fastest level, no chunk CRC | Good default for on-robot recording with modest CPU cost. |
| `zstd_small` | 4 MiB chunks, zstd at the slowest level, chunk CRCs enabled | Best size. Costly to write, so use it as a post-processing conversion. |

Files written with `fastwrite` lack the message index and are not recommended for long-term storage. Restore indexing and compression afterwards:

```bash
# Option 1: MCAP CLI
mcap compress fast.mcap -o compressed.mcap

# Option 2: rosbag2 conversion
cat > convert.yaml << 'EOF'
output_bags:
  - uri: compressed
    storage_id: mcap
    storage_preset_profile: zstd_small
EOF
ros2 bag convert -i fast.mcap -o convert.yaml
```

#### Choosing Compression Layers

| Approach | Seekable | Notes |
| --- | --- | --- |
| **MCAP chunk compression** (plugin option) | Yes | Recommended for MCAP. Files remain indexable. |
| **rosbag2 file compression** (`--compression-mode file`) | No (until decompressed) | Compresses the finished file. Breaks direct indexed access and tool compatibility. |
| **rosbag2 message compression** (`--compression-mode message`) | Depends on plugin | Per-message compression. Workflows that depend on it are typically kept on the SQLite3 plugin. |

Avoid stacking rosbag2 compression on top of MCAP chunk compression. Compressed bytes do not compress again, and the extra layer costs CPU.

---

### Recording and Playback Workflows

#### Core Commands

```bash
# Record selected topics to MCAP
ros2 bag record -s mcap -o run_001 /tf /tf_static /scan /odom /diagnostics

# Record everything (including a preset for speed)
ros2 bag record -s mcap --storage-preset-profile zstd_fast -a -o run_002

# Regex selection and exclusion
ros2 bag record -s mcap -e "/camera/.*" -x "/camera/.*/debug" -o run_003

# Split files by size or duration
ros2 bag record -s mcap --max-bag-size 2000000000 -a -o run_004
ros2 bag record -s mcap --max-bag-duration 300 -a -o run_005

# Inspect
ros2 bag info run_001

# Play back (rate, loop, publish /clock, start paused)
ros2 bag play run_001 -r 0.5
ros2 bag play run_001 -l --clock -p

# Reconstruct metadata when metadata.yaml is missing or stale (support depends on plugin and distribution)
ros2 bag reindex run_001

# Convert between storage formats or re-apply presets
ros2 bag convert -i old_bag -o convert.yaml
```

**Output**: `ros2 bag info` (illustrative, layout varies by distribution)



```
Files:             run_001_0.mcap
Bag size:          1.2 GiB
Storage id:        mcap
Duration:          120.0s
Start:             Oct 24 2026 10:00:00.000 (1761300000.000)
End:               Oct 24 2026 10:02:00.000 (1761300120.000)
Messages:          41520
Topic information: Topic: /scan | Type: sensor_msgs/msg/LaserScan | Count: 1200 | Serialization Format: cdr
                   Topic: /odom | Type: nav_msgs/msg/Odometry | Count: 6000 | Serialization Format: cdr
```

#### Frequently Used Recorder Options

| Option | Purpose | Notes |
| --- | --- | --- |
| `-s`, `--storage` | Storage plugin id (`mcap`, `sqlite3`) | Set explicitly in scripts. |
| `-a`, `--all` | Record all topics | Large and risky on robots with many high-rate topics. |
| `-e`, `--regex` / `-x`, `--exclude` | Include and exclude topics by regular expression |  |
| `--max-bag-size`, `--max-bag-duration` | Split policy | Limits damage from a single corrupted file and simplifies upload. |
| `--max-cache-size` | Size of the in-memory write cache | Larger cache absorbs I/O stalls, increases memory use and the data-loss window. |
| `--qos-profile-overrides-path` | YAML file overriding the QoS used for subscriptions | Needed when automatic QoS matching is not sufficient. |
| `--storage-config-file`, `--storage-preset-profile` | Plugin-specific tuning |  |
| `--snapshot-mode` | Ring buffer, write on demand | See below. |
| `--include-hidden-topics`, `--include-unpublished-topics`, `--no-discovery` | Discovery control | Behavior varies by distribution. |
| `--compression-mode`, `--compression-format` | rosbag2-level compression | Usually avoided with MCAP. |

Option names and availability differ between ROS 2 releases. Run `ros2 bag record --help` on the target distribution.

#### Snapshot Mode (Triggered Recording)

Snapshot mode keeps the most recent data in memory and writes it only when triggered, which captures the moments leading up to a fault without recording continuously.

```bash
ros2 bag record -s mcap --snapshot-mode --max-cache-size 500000000 -a -o incident
# Trigger a dump (service name and type may vary by distribution)
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot
```

The recorder node also exposes services for pausing, resuming, and splitting the bag. List them with `ros2 service list | grep rosbag2_recorder`.

#### Launch Integration

```python
from launch import LaunchDescription
from launch.actions import ExecuteProcess


def generate_launch_description():
    return LaunchDescription([
        ExecuteProcess(
            cmd=[
                "ros2", "bag", "record",
                "-s", "mcap",
                "--storage-preset-profile", "zstd_fast",
                "--max-bag-duration", "600",
                "-o", "/data/bags/run_001",
                "/tf", "/tf_static", "/scan", "/odom", "/diagnostics",
            ],
            output="screen",
        ),
    ])
```

`/tf_static` is published with transient-local durability. rosbag2 adapts to the offered QoS of publishers by default, so the single latched message is captured when the recorder discovers the publisher. Verify this on your distribution when a bag replays without static transforms.

---

### Programmatic Access

#### Writing a Bag with `rosbag2_py`

```python
import rosbag2_py
from rclpy.serialization import serialize_message
from std_msgs.msg import String

writer = rosbag2_py.SequentialWriter()
writer.open(
    rosbag2_py.StorageOptions(uri="my_bag", storage_id="mcap"),
    rosbag2_py.ConverterOptions(
        input_serialization_format="cdr",
        output_serialization_format="cdr",
    ),
)

writer.create_topic(rosbag2_py.TopicMetadata(
    id=0,                                   # some distributions omit or ignore this field
    name="/chatter",
    type="std_msgs/msg/String",
    serialization_format="cdr",
    offered_qos_profiles="",                # required by some distributions
))

for i in range(100):
    msg = String()
    msg.data = f"hello {i}"
    timestamp_ns = 1_000_000_000 + i * 10_000_000     # integer nanoseconds
    writer.write("/chatter", serialize_message(msg), timestamp_ns)

del writer      # closing the writer finalizes the file (summary, footer, metadata.yaml)
```

The `TopicMetadata` constructor signature and the writer closing semantics differ between distributions. Check the installed `rosbag2_py` documentation.

#### Reading a Bag with `rosbag2_py`

```python
import rosbag2_py
from rclpy.serialization import deserialize_message
from rosidl_runtime_py.utilities import get_message

reader = rosbag2_py.SequentialReader()
reader.open(
    rosbag2_py.StorageOptions(uri="my_bag", storage_id="mcap"),
    rosbag2_py.ConverterOptions(
        input_serialization_format="cdr",
        output_serialization_format="cdr",
    ),
)
reader.set_filter(rosbag2_py.StorageFilter(topics=["/chatter"]))

type_by_topic = {t.name: t.type for t in reader.get_all_topics_and_types()}

while reader.has_next():
    topic, data, t_ns = reader.read_next()
    msg = deserialize_message(data, get_message(type_by_topic[topic]))
    print(t_ns, topic, msg.data)
```

#### Reading a Bag in C++

```cpp
#include <rclcpp/serialization.hpp>
#include <rosbag2_cpp/reader.hpp>
#include <rosbag2_storage/storage_options.hpp>
#include <std_msgs/msg/string.hpp>

int main()
{
  rosbag2_storage::StorageOptions storage_options;
  storage_options.uri = "my_bag";
  storage_options.storage_id = "mcap";

  rosbag2_cpp::ConverterOptions converter_options;
  converter_options.input_serialization_format = "cdr";
  converter_options.output_serialization_format = "cdr";

  rosbag2_cpp::Reader reader;
  reader.open(storage_options, converter_options);

  rclcpp::Serialization<std_msgs::msg::String> serialization;
  while (reader.has_next()) {
    auto bag_msg = reader.read_next();            // serialized message and metadata
    if (bag_msg->topic_name != "/chatter") {continue;}

    std_msgs::msg::String msg;
    rclcpp::SerializedMessage serialized(*bag_msg->serialized_data);
    serialization.deserialize_message(&serialized, &msg);
  }
  return 0;
}
```

Header locations and the exact options struct types shift between releases, so adapt includes to your distribution.

#### MCAP Without ROS (Python `mcap` Library)

The generic library writes any encoding. This example records JSON messages with a JSON Schema.

```python
import json
from mcap.writer import Writer

schema = {
    "type": "object",
    "properties": {"temperature_c": {"type": "number"}, "state": {"type": "string"}},
}

with open("telemetry.mcap", "wb") as f:
    writer = Writer(f)
    writer.start(profile="", library="telemetry-recorder-0.1")

    schema_id = writer.register_schema(
        name="MotorStatus",
        encoding="jsonschema",
        data=json.dumps(schema).encode(),
    )
    channel_id = writer.register_channel(
        schema_id=schema_id,
        topic="/motor/status",
        message_encoding="json",
        metadata={"robot_id": "amr-017"},
    )

    for i in range(10):
        t = 1_000_000_000 + i * 100_000_000
        payload = json.dumps({"temperature_c": 40.0 + i, "state": "RUN"}).encode()
        writer.add_message(channel_id=channel_id, log_time=t, publish_time=t, data=payload)

    writer.finish()          # writes data end, summary, and footer
```

```python
from mcap.reader import make_reader

with open("telemetry.mcap", "rb") as f:
    reader = make_reader(f)
    for schema, channel, message in reader.iter_messages(topics=["/motor/status"]):
        print(message.log_time, channel.topic, message.data)
```

#### Reading ROS 2 MCAP Files Without a ROS Installation

The `mcap-ros2-support` Python package decodes ROS 2 messages using the schemas embedded in the file.

```python
from mcap_ros2.reader import read_ros2_messages

for m in read_ros2_messages("run_001/run_001_0.mcap", topics=["/odom"]):
    print(m.log_time_ns, m.channel.topic, m.ros_msg.pose.pose.position.x)
```

Attribute names in these helper libraries can change between versions, so consult the package documentation.

#### MCAP Command-Line Tool

| Command | Purpose |
| --- | --- |
| `mcap info file.mcap` | Summary: library, profile, message counts, time range, compression statistics, channels |
| `mcap list channels` / `schemas` / `chunks` / `attachments` | Enumerate structures |
| `mcap cat file.mcap --topics /scan` | Print messages |
| `mcap doctor file.mcap` | Validate the file structure and flag problems |
| `mcap recover in.mcap -o fixed.mcap` | Rebuild a file with a valid index from damaged or unindexed data |
| `mcap compress in.mcap -o out.mcap` / `decompress` | Rewrite with or without chunk compression and rebuild indexes |
| `mcap filter in.mcap -o out.mcap` | Extract topics or time ranges |
| `mcap merge a.mcap b.mcap -o merged.mcap` | Combine recordings |
| `mcap convert in.bag out.mcap` | Convert ROS 1 bags (and rosbag2 SQLite3 files, depending on version) to MCAP |
| `mcap add attachment` / `add metadata` | Attach calibration files or key-value metadata to an existing file |

Subcommand names and options vary between CLI versions. Use `mcap --help`.

---

### Capacity Planning and Performance

#### Data Rate and Storage Estimate

For topics $i = 1 \ldots n$ with publication rate $f_i$ (Hz) and serialized message size $s_i$ (bytes), the sustained recording rate and storage per hour are

$$R = \sum_{i=1}^{n} f_i \,(s_i + o_i), \qquad V_{hour} = 3600\,R\,\frac{1}{c}$$

where $o_i$ is the per-message format overhead (about 47 bytes for MCAP with a message index) and $c \ge 1$ is the average compression ratio. Compression ratios depend entirely on the data: already-compressed images gain almost nothing, while point clouds, laser scans, and numeric telemetry often compress well. Measure on representative data rather than assuming a ratio.

**Example**: estimated budget for a mobile robot

| Stream | Rate | Size | Throughput |
| --- | --- | --- | --- |
| 2 cameras (JPEG compressed, about 200 kB each) | 30 Hz each | 0.2 MB | 12.0 MB/s |
| 3D LiDAR (about 1 MiB point cloud) | 10 Hz | 1.05 MB | 10.5 MB/s |
| IMU (about 300 B) | 200 Hz | 0.0003 MB | 0.06 MB/s |
| Transforms, odometry, diagnostics | mixed | small | 0.05 MB/s |
| **Total** |  |  | **about 22.6 MB/s** |

Uncompressed storage is $22.6 \times 3600 \approx 81.4\,\text{GB per hour}$, or about 650 GB for an eight-hour shift. [Inference] Compressing only the point cloud stream by a factor of 2 would reduce the total to roughly 17.4 MB/s, because the JPEG streams barely compress. Confirm with a real recording.

The sustained write rate also determines storage hardware. Consumer SD cards frequently sustain well under this rate under mixed writes, while NVMe SSDs have ample headroom. Test sustained, not burst, throughput.

#### Data-Loss Window After Power Loss

Data not yet flushed when power is lost is gone. An approximate upper bound on the lost interval is

$$T_{loss} \approx \frac{S_{chunk} + S_{cache}}{R}$$

With $S_{chunk} \approx 0.79\,\text{MB}$ (768 KiB), an assumed cache of 100 MB, and $R = 22.6\,\text{MB/s}$, $T_{loss} \approx 4.5\,\text{s}$. [Inference] The operating system page cache can add further unflushed data, so the real window can be larger unless the storage layer syncs aggressively. If the last seconds before a fault are the most valuable, reduce chunk size and cache, protect the supply during shutdown, or use triggered snapshots that are written immediately.

#### Tuning Guidelines

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Recorder reports dropped messages | Writer cannot keep up, subscription queue overflow | Faster storage, `fastwrite` or `zstd_fast`, fewer topics, larger cache, higher recorder priority |
| High CPU in the recorder | Heavy compression level | Use `Fastest`/`Fast`, or record fast and compress offline |
| Recorder competes with control or perception | Shared CPU cores and memory bandwidth | Pin the recorder to dedicated cores, lower its priority, avoid recording raw images when compressed ones exist |
| Slow seeking in viewers | Missing message index, unchunked file, very large chunks | Re-index with `mcap compress` or `ros2 bag convert` |
| Large files | No compression, or recording uncompressed images | Chunk compression, record `compressed` image topics |
| Playback jitter | Slow storage, large messages, subscriber back-pressure | Faster disk, read-ahead queue settings on the player, lower playback rate |
| Wireless-link recorder loses data | Recording remotely across lossy links | Record on the robot, upload afterward |

The rosbag2 recorder subscribes with the QoS it discovers, and a recorder with best-effort QoS can lose messages on a congested network. Run the recorder on the same machine as high-bandwidth publishers where possible, and consider shared-memory transports for large messages. Whether a given RMW supports this varies.

---

### Time Semantics

| Concept | Details |
| --- | --- |
| **Recorded timestamp** | rosbag2 stamps each stored message with the time it was received by the recorder. It is not the same as the `header.stamp` inside the message, which is set by the producer. Plugin mapping to MCAP `log_time` and `publish_time` may vary by version. |
| **Message header time** | The sensor or application time inside the payload. Analysis tools should decide explicitly which clock they use. |
| **Playback time** | The player republishes messages preserving inter-message intervals scaled by the playback rate. |
| **Simulated time** | With `ros2 bag play --clock`, the player publishes `/clock`. Consumers must run with `use_sim_time:=true` so that their timers and message filters follow the bag's time. |
| **Clock jumps** | If the recording machine's wall clock was stepped by NTP or lacked synchronization, recorded time can jump or drift. Record time-sync status and use monotonic clocks for intervals. |

Mixing live nodes and replayed topics, or replaying two bags recorded on unsynchronized machines, can produce non-causal timestamp relationships. Check clock synchronization (PTP or NTP) as part of the recording design.

---

### Integrity, Recovery, and Validation

#### Failure Behavior by Format

| Event | SQLite3 plugin | MCAP plugin |
| --- | --- | --- |
| Clean shutdown | Complete database, metadata written | Summary and footer written, metadata written |
| Process killed / power lost | Risk of corruption depends on write mode, uncommitted data lost | Completed chunks remain intact. Open chunk and cache lost. No summary or footer until repaired. |
| Missing `metadata.yaml` | Reader may fail or require `ros2 bag reindex` | Same, depending on version |
| Bit flips on disk or in transit | Detected by SQLite only partially | Chunk, data, and summary CRCs detect corruption when enabled |
| Truncated transfer | Database likely unreadable | Magic bytes and footer checks flag truncation. Recovery tools salvage complete chunks. |

#### Recovery and Validation Commands

```bash
mcap doctor run_001/run_001_0.mcap                    # structural validation
mcap recover broken.mcap -o recovered.mcap            # rebuild index from readable records
ros2 bag reindex run_001                              # regenerate metadata.yaml (version dependent)
sha256sum run_001/*.mcap > run_001/SHA256SUMS         # transfer integrity
```

#### Automated Round-Trip Test

```python
import rosbag2_py
from rclpy.serialization import serialize_message
from std_msgs.msg import Int32
import tempfile, os


def test_mcap_roundtrip():
    with tempfile.TemporaryDirectory() as d:
        uri = os.path.join(d, "bag")
        expected = []

        w = rosbag2_py.SequentialWriter()
        w.open(rosbag2_py.StorageOptions(uri=uri, storage_id="mcap"),
               rosbag2_py.ConverterOptions("cdr", "cdr"))
        w.create_topic(rosbag2_py.TopicMetadata(
            name="/n", type="std_msgs/msg/Int32",
            serialization_format="cdr", offered_qos_profiles=""))
        for i in range(1000):
            t = i * 1_000_000
            w.write("/n", serialize_message(Int32(data=i)), t)
            expected.append((t, i))
        del w

        r = rosbag2_py.SequentialReader()
        r.open(rosbag2_py.StorageOptions(uri=uri, storage_id="mcap"),
               rosbag2_py.ConverterOptions("cdr", "cdr"))
        got = []
        from rclpy.serialization import deserialize_message
        while r.has_next():
            topic, data, t = r.read_next()
            got.append((t, deserialize_message(data, Int32).data))

        assert got == expected          # count, order, timestamps, and payloads match
```

Further validation practices:

- Keep a small "golden" bag in the repository for regression tests of analysis tools.
- Assert message counts and time ranges after every conversion.
- Run `mcap doctor` (or an equivalent check) in the upload pipeline before accepting a file.
- Fault-inject the recorder (`kill -9`, filesystem full, pulled storage) and confirm that the recovered file contains all chunks written before the fault.

---

### Operations and Data Governance

| Concern | Practice |
| --- | --- |
| **Naming and discovery** | Use a deterministic scheme such as `{robot_id}/{date}/{run_id}`. Record the scheme in a runbook. |
| **Provenance** | Store robot ID, software version (git SHA), map version, and operator in MCAP metadata records or rosbag2 custom data. |
| **Calibration and configuration** | Attach calibration files and launch parameters to the recording (MCAP attachments) so analysis is reproducible. |
| **Retention** | Keep full-rate data short term, keep triggered snapshots and curated clips longer. Apply a lifecycle policy. |
| **Upload** | Upload completed (closed) files, verify checksums, then delete locally. Do not upload a file that is still being written. |
| **Privacy and security** | Camera and microphone data may contain personal data, and maps and logs may contain site secrets. Apply access control, encryption at rest and in transit, and redaction or filtering where required. |
| **Disk protection** | Reserve free space for the recorder, monitor free space with a health check, and stop or rotate recording before the disk is full, so the recorder cannot starve the rest of the system. |
| **Observability of the recorder** | Export recorder health: dropped messages, cache occupancy, file size, free space, current file. Alert when the recorder is not running during missions. |

---

### Migration and Interoperability

```bash
# SQLite3 (.db3) bag to MCAP
cat > to_mcap.yaml << 'EOF'
output_bags:
  - uri: bag_mcap
    storage_id: mcap
    storage_preset_profile: zstd_small
EOF
ros2 bag convert -i bag_sqlite3 -o to_mcap.yaml

# ROS 1 .bag to MCAP
mcap convert input.bag output.mcap
```

| Scenario | Guidance |
| --- | --- |
| Readers on old distributions | Install the MCAP storage plugin package for that distribution (for example `ros-<distro>-rosbag2-storage-mcap`) and pass `-s mcap`. |
| Mixed fleets | Pin `-s` explicitly. Do not rely on the distribution default. |
| Visualization | Foxglove and other tools read MCAP directly and decode ROS 2 messages using embedded schemas. |
| Analytics and ML | Convert selected topics to Parquet, Arrow, or dataset-specific formats after recording. |
| Long-term archive | Prefer MCAP with chunk compression, chunk CRCs, and a summary. Store the exact recorder version and the bag's message definitions alongside. |
| Re-indexing after `fastwrite` | Run `mcap compress` or `ros2 bag convert` to restore the message index and apply compression. |

---

### Selecting a Format and Configuration

```mermaid
flowchart TD
    A[Need to record robot data] --> B{Foxglove, cross-ecosystem tools, or embedded schemas needed?}
    B -- Yes --> C[MCAP plugin]
    B -- No --> D{Legacy tooling requires .db3 or message-level compression?}
    D -- Yes --> E[SQLite3 plugin]
    D -- No --> C
    C --> F{CPU or disk very constrained on robot?}
    F -- Yes --> G[fastwrite, then compress and index offline]
    F -- No --> H{Need small files or fast writes?}
    H -- Small files --> I[zstd_small via offline convert]
    H -- Fast writes --> J[zstd_fast]
```

---

### Common Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on the distribution's default storage plugin | Fleet members record different formats | Pass `-s mcap` (or `-s sqlite3`) explicitly. |
| Stacking rosbag2 file compression on MCAP | Lost seekability and compatibility, wasted CPU | Use MCAP chunk compression only. |
| Keeping `fastwrite` files as the archive | No message index, no compression, weak seeking | Post-process with `mcap compress` or `ros2 bag convert`. |
| Using `zstd_small` or the slowest level live on the robot | Recorder CPU spike, dropped messages | Use `zstd_fast` live, run slow compression offline. |
| Recording raw images when compressed topics exist | Huge data rates, I/O saturation | Record compressed image topics, or encode on the robot. |
| Recording everything (`-a`) in production | Unbounded growth, hidden loss | Curate topics, use regex and exclusion lists. |
| Ignoring message-loss warnings | Silent holes in datasets | Monitor loss counters and fail data-quality checks. |
| Not closing the recorder cleanly | No summary or footer, last chunk lost | Handle SIGINT gracefully, add shutdown delay, use `mcap recover` when needed. |
| Recording on a nearly full or slow disk | Dropped data, corrupted last files | Reserve space, benchmark sustained write speed. |
| Missing static transforms during replay | Broken TF tree in playback | Ensure `/tf_static` is recorded with transient-local QoS handling, or attach a static-transform snapshot. |
| Replaying without simulated time | Nodes mix wall-clock and bag time | Use `--clock` and `use_sim_time:=true`. |
| Treating receive time as sensor time | Analysis errors on latency | Use header stamps for sensor-time analysis, record time-sync health. |
| No schema or version provenance | Unreadable or misinterpreted old data | Embed schemas (MCAP), add metadata with software version. |
| Uploading files still being written | Corrupt or partial uploads | Upload only after the recorder closed the file, verify checksums. |
| Storing personal data without controls | Compliance risk | Apply access policies, encryption, filtering, retention limits. |

---

### Format Design Checklist

1. Choose the storage plugin explicitly (`mcap` unless a legacy constraint forces `sqlite3`).
2. List topics to record, with rates and serialized sizes, and compute $R$ and storage per mission.
3. Benchmark sustained write throughput of the target storage under realistic CPU load.
4. Choose a preset or writer configuration (`zstd_fast` live, `zstd_small` offline), and set chunk size according to the acceptable data-loss window.
5. Configure file splitting by size or duration.
6. Verify QoS handling for latched topics, and test replay of `/tf_static`.
7. Plan time synchronization and record time-sync status.
8. Embed provenance (robot ID, software version, configuration) in metadata or attachments.
9. Monitor recorder health: dropped messages, free disk, cache occupancy.
10. Validate files after recording (`mcap doctor`, message counts, checksums).
11. Define upload, retention, redaction, and access policies.
12. Test crash recovery and storage-full behavior with fault injection.

---

**Conclusion**

rosbag2 provides the recording and playback machinery for ROS 2, and the storage plugin determines the file's durability, indexing, and portability. MCAP's chunked, indexed, self-describing structure suits robotics well: writes stream efficiently, completed chunks survive crashes, readers seek by time and topic through the summary, and embedded schemas keep data readable across tools and years. Reliable recording nonetheless depends on engineering around the format: explicit plugin selection, measured data rates, appropriate presets, loss monitoring, clock synchronization, validation, and a clear policy for storing and governing the data.

**Related Topics**

- Structured logging and log correlation across nodes
- Time synchronization (NTP, PTP) and timestamp semantics
- Health monitoring and heartbeats for recorder supervision
- Message serialization formats (CDR, Protobuf, FlatBuffers) and schema evolution
- Visualization and replay tools (Foxglove, PlotJuggler, RViz) and analysis pipelines
- Data pipelines for robot fleets: upload, indexing, and dataset curation
- Triggered and event-based recording, ring buffers, and incident capture
- Storage hardware, filesystems, and write-endurance planning on embedded computers
- Simulation replay and regression testing from recorded data
- Converting recordings to columnar formats (Parquet, Arrow) for analytics and machine learning
- Privacy, security, and compliance for sensor data