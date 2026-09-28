## Image Processing Pipelines


### Overview

An image processing pipeline in ROS2 is a chain of nodes transforming raw sensor output into progressively higher-level, task-ready data — rectification, color correction, feature extraction, detection — with each stage published as its own topic so that intermediate results remain independently inspectable and reusable across multiple downstream consumers. This section covers how to structure such a pipeline: stage decomposition, message flow, synchronization between multiple inputs, and the composability and QoS choices that keep a multi-stage pipeline both correct and performant.

### Pipeline Stage Decomposition

A well-structured pipeline decomposes processing into discrete, independently useful stages rather than one monolithic node performing every operation internally:

```mermaid
flowchart LR
    A["Raw Camera Driver<br/>/camera/image_raw"] --> B[Rectification<br/>image_proc]
    B --> C["/camera/image_rect"]
    C --> D[Color/Exposure<br/>Normalization]
    D --> E["/camera/image_normalized"]
    E --> F[Feature/Object<br/>Detection]
    F --> G["/detections"]
    C --> H[Direct Visualization<br/>rqt_image_view]
```

**Key Points**

- Publishing each intermediate stage as its own topic (rather than only the final output) allows independent debugging — a rectification bug can be isolated by inspecting `/camera/image_rect` directly, without needing to reason about the detector stage at all — and allows multiple independent downstream consumers (a visualizer, a logger, a detector) to each subscribe to the stage most relevant to them without duplicating upstream computation.
- Over-decomposition has a real cost: each additional stage boundary is a serialization/deserialization point (unless composed into the same process, discussed below) and an additional point where a timestamp or frame ID could be mishandled — the right granularity balances debuggability and reusability against unnecessary transport overhead.

### Multi-Input Synchronization with `message_filters`

Many pipeline stages require multiple time-aligned inputs simultaneously — a detector combining color and depth, or a stereo pair requiring both left and right rectified images. Naively subscribing to each topic independently risks processing mismatched pairs, since messages arrive asynchronously. The `message_filters` package's `TimeSynchronizer` (exact timestamp match) or `ApproximateTimeSynchronizer` (bounded timestamp tolerance) solves this by buffering messages per input and only invoking a callback once a matching set across all inputs is available:

```cpp
#include "message_filters/subscriber.h"
#include "message_filters/synchronizer.h"
#include "message_filters/sync_policies/approximate_time.h"

message_filters::Subscriber<sensor_msgs::msg::Image> color_sub(node, "color/image_rect");
message_filters::Subscriber<sensor_msgs::msg::Image> depth_sub(node, "depth/image_rect");

using SyncPolicy = message_filters::sync_policies::ApproximateTime
    sensor_msgs::msg::Image, sensor_msgs::msg::Image>;
message_filters::Synchronizer<SyncPolicy> sync(SyncPolicy(10), color_sub, depth_sub);

sync.registerCallback(
    [](const sensor_msgs::msg::Image::ConstSharedPtr &color,
       const sensor_msgs::msg::Image::ConstSharedPtr &depth) {
      // color and depth are time-aligned within the policy's tolerance
    });
```

**Key Points**

- `TimeSynchronizer` requires exact timestamp equality across all inputs, which is realistic only when every input genuinely shares one originating capture event with byte-identical stamps (e.g., a stereo pair captured by hardware-synchronized sensors); `ApproximateTimeSynchronizer`, configurable with a tolerance window, is far more commonly used in practice since independently-clocked or independently-processed streams rarely produce bit-identical timestamps even when capturing the same physical instant.
- The queue size parameter (`10` in the example) bounds how many unmatched messages per input are buffered while waiting for a match; too small a queue causes valid pairs to be dropped under bursty or uneven-latency conditions, while too large a queue can increase memory use and introduce unnecessarily stale matches during sustained rate mismatches between inputs.

### Composability and Zero-Copy Chaining

Following the same rationale established for driver and OpenCV-processing composition, a multi-stage pipeline benefits substantially from being composed into a single component container, since every stage boundary in a composed pipeline is a potential zero-copy handoff rather than a full DDS serialize/publish/deserialize round-trip:

```xml
<node_container pkg="rclcpp_components" exec="component_container" name="vision_pipeline">
  <composable_node pkg="image_proc" plugin="image_proc::RectifyNode" name="rectify"/>
  <composable_node pkg="my_pkg" plugin="my_pkg::NormalizeNode" name="normalize"/>
  <composable_node pkg="my_pkg" plugin="my_pkg::DetectorNode" name="detector"/>
</node_container>
```

```mermaid
flowchart TD
    subgraph Composed["Single Process (component container)"]
        R[Rectify] -->|intra-process| N[Normalize] -->|intra-process| D[Detector]
    end
    subgraph NonComposed["Separate Processes"]
        R2[Rectify] -->|DDS serialize/publish| N2[Normalize] -->|DDS serialize/publish| D2[Detector]
    end
```

**Key Points**

- The performance benefit of composition scales with message size and pipeline depth: a long chain of large-image-passing stages benefits considerably more from composition than a short chain of small-message stages, making this a deliberate architectural decision rather than a default applied uniformly to every pipeline.
- Composed nodes still communicate via standard ROS2 topics from an API perspective — external tools (`ros2 topic echo`, `rqt_image_view`) continue to work identically against a composed pipeline's topics, since composition is a deployment/transport optimization rather than a change to the logical graph structure.

### QoS Considerations for Pipeline Stages

Each stage's publisher/subscriber QoS profile affects pipeline behavior under load or network conditions distinct from single-node QoS choices covered elsewhere: a pipeline is only as reliable as its most restrictive stage, and QoS mismatches between adjacent stages silently prevent connection entirely.

| QoS aspect | Common pipeline choice | Rationale |
| --- | --- | --- |
| Reliability | `BEST_EFFORT` for high-rate raw sensor stages; `RELIABLE` for low-rate detection/result stages | Dropping an occasional raw frame under load is often acceptable; dropping a final detection result is usually not |
| History depth | Shallow (1–5) for high-rate image stages | Processing stale frames provides little value once fresher data exists; a deep queue mostly adds latency under load |
| Durability | `VOLATILE` for continuously-republished streaming data | Late-joining subscribers generally want the next fresh frame, not a replay of stale historical ones |

**Key Points**

- A publisher using `BEST_EFFORT` and a subscriber requesting `RELIABLE` fail to connect at all under default ROS2 QoS compatibility rules, which is a common, initially confusing pipeline integration failure that manifests as "no messages arriving" with no explicit error — checking QoS compatibility across stage boundaries is a standard early debugging step when a composed multi-stage pipeline silently produces no output.

### Debugging a Broken Pipeline

```mermaid
flowchart TD
    A[Final pipeline output missing/wrong] --> B{Check each stage's topic independently<br/>with ros2 topic echo/hz}
    B --> C{Data present and correct<br/>at stage N, missing at N+1?}
    C -->|Yes| D[Check QoS compatibility<br/>between stage N and N+1]
    C -->|No, wrong at stage N| E[Isolate to that stage's<br/>own processing logic]
    D --> F{Multi-input stage?}
    F -->|Yes| G[Check message_filters sync policy/tolerance,<br/>verify timestamps are consistent]
    F -->|No| H[Check topic remapping/naming exactly]
```

**Key Points**

- Checking each stage's output topic independently, working from the raw source stage forward, isolates a broken pipeline to a specific stage boundary far faster than reasoning about the final output in isolation — this mirrors the general debugging principle of verifying each layer independently discussed for transform trees and bridge connectivity.

### Pipeline Design Summary

**Key Points**

- Decompose into stages with genuinely independent value, not maximal granularity for its own sake.
- Use `message_filters` for any stage genuinely requiring multiple time-aligned inputs, choosing `ApproximateTime` unless hardware-synchronized capture guarantees exact timestamp equality.
- Compose stages into shared containers when message size and pipeline depth make the zero-copy benefit meaningful.
- Set QoS deliberately per stage rather than accepting defaults uniformly, and verify compatibility explicitly across every stage boundary when debugging a silent pipeline failure.

**Related Topics**

- OpenCV Integration With ROS2
- image_transport and Camera Pipelines
- Depth Cameras and RGBD Data
- Composable Nodes and Intra-Process Communication
- Time Synchronization Across Transforms