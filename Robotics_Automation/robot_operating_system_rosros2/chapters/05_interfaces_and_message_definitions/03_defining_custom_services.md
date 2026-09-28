## Defining Custom Services


### Overview

Custom services extend the request/response pattern (covered structurally in prior Services material) to application-specific operations not served by any standard interface — computing a domain-specific transform, querying a robot-specific piece of state, triggering a bounded diagnostic routine. This section covers `.srv` file syntax and structure, package/build integration alongside custom messages, using nested message types within a service definition, and conventions for structuring request/response fields.

### `.srv` File Syntax

A `.srv` file defines two field lists — request and response — separated by a line of three dashes, building directly on the `.msg` field syntax already covered.

**Example — a custom service definition**

```plaintext
# ClassifyImage.srv
sensor_msgs/Image image
float32 confidence_threshold
---
string[] labels
float32[] confidences
bool success
```

**Key Points**

- Everything above the `---` becomes the generated `Request` type; everything below becomes the generated `Response` type — these compile to two entirely separate classes/structs (`ClassifyImage::Request`, `ClassifyImage::Response`), not a single combined type, so application code populates and reads them independently.
- The same primitive types, array syntax (fixed/bounded/unbounded), constants, and nested-message-referencing rules from `.msg` files apply identically within both the request and response sections of a `.srv` file — there is no separate syntax to learn beyond the request/response split itself.

### Referencing Custom and Standard Messages in a Service

**Example — a service using both a standard type and a custom nested message**

```plaintext
# PlanTrajectory.srv
geometry_msgs/PoseStamped target_pose
my_msgs/TrajectoryConstraints constraints
---
trajectory_msgs/JointTrajectory trajectory
bool feasible
string failure_reason
```

**Key Points**

- As with `.msg` files, any referenced type from another package requires that package to be declared as a dependency in both `package.xml` and the `DEPENDENCIES` argument of `rosidl_generate_interfaces` — a service referencing types from three different packages (`geometry_msgs`, `my_msgs`, `trajectory_msgs` above) requires all three declared, not merely the package containing the service itself.
- A service referencing a custom message defined in the *same* interfaces package (as `my_msgs/TrajectoryConstraints` might be, if `my_msgs` is the package defining `PlanTrajectory.srv`) does not require a separate `DEPENDENCIES` entry for itself — same-package message references resolve automatically within one `rosidl_generate_interfaces` call, since the whole set of `.msg`/`.srv`/`.action` files listed there is generated together in one pass.

### Package Structure and Build Integration

Custom services live in the same interfaces-package structure as custom messages, typically under an `srv/` directory alongside `msg/`.

**Example — a combined interfaces package with messages and services**

```plaintext
my_msgs/
├── package.xml
├── CMakeLists.txt
├── msg/
│   ├── Detection.msg
│   └── TrajectoryConstraints.msg
└── srv/
    ├── ClassifyImage.srv
    └── PlanTrajectory.srv
```

**Example — `CMakeLists.txt` listing both message and service files**

```cmake
rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/Detection.msg"
  "msg/TrajectoryConstraints.msg"
  "srv/ClassifyImage.srv"
  "srv/PlanTrajectory.srv"
  DEPENDENCIES geometry_msgs sensor_msgs trajectory_msgs
)
```

**Key Points**

- One `rosidl_generate_interfaces` call conventionally lists all of a package's `.msg`, `.srv`, and (if present) `.action` files together — there is no requirement to separate these into multiple calls, and combining them is standard practice since they typically share the same set of external dependencies.

### Designing Request and Response Fields

**Key Points**

- A `success` (or similarly named boolean) field in the response, alongside a `string` explanation field (`failure_reason`, `message`, `error`), is a widely-used convention for services where the operation can meaningfully fail in ways the client should distinguish and potentially act on — this pattern lets a client check `success` first and consult the explanation only when needed, rather than inferring failure from, say, an empty or zero-valued result field, which is often ambiguous (was the result genuinely empty, or did the call fail?).
- Keeping a service's request minimal — only the fields genuinely required to perform the operation — is preferable to a request "just in case" containing every conceivably-relevant field, since an over-broad request couples the client more tightly to the server's internal implementation details and complicates future changes to either side.
- [Inference] Services intended to be called frequently or from performance-sensitive code paths benefit from keeping both request and response payloads small, since (unlike topics, where large messages are amortized in QoS-driven design) a service call's round-trip latency is directly experienced by the blocking or awaiting client, and a bloated payload compounds that cost with every single call.

### Using a Custom Service in Server and Client Code

**Example — server using the generated type (C++)**

```cpp
#include "my_msgs/srv/classify_image.hpp"

void handle_classify(
  const std::shared_ptr<my_msgs::srv::ClassifyImage::Request> request,
  std::shared_ptr<my_msgs::srv::ClassifyImage::Response> response)
{
  // inspect request->image, request->confidence_threshold
  response->labels = {"cone", "barrel"};
  response->confidences = {0.91, 0.78};
  response->success = true;
}
```

**Example — client using the generated type (Python)**

```python
from my_msgs.srv import ClassifyImage

client = self.create_client(ClassifyImage, 'classify_image')
request = ClassifyImage.Request()
request.confidence_threshold = 0.5

future = client.call_async(request)
```

**Key Points**

- The generated import path and class naming follow the same convention established for messages: `ClassifyImage.srv` becomes `my_msgs/srv/classify_image.hpp` (C++ header) or is importable as `from my_msgs.srv import ClassifyImage` (Python) — `Request` and `Response` are then nested/attribute-accessed from that base type in both languages, though the exact syntax differs (`ClassifyImage::Request` in C++, `ClassifyImage.Request()` in Python).

### Service Definition Structure

```mermaid
flowchart TD
    A[".srv file"] --> B["Request section (above ---)"]
    A --> C["Response section (below ---)"]
    B --> D[rosidl code generation]
    C --> D
    D --> E["Generated Request class/struct"]
    D --> F["Generated Response class/struct"]
    E --> G[Populated by client, read by server]
    F --> H[Populated by server, read by client]
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Build fails resolving a nested type in a `.srv` file | Missing `find_package`/`DEPENDENCIES` entry for the referenced package | Add the missing dependency to both `package.xml` and `rosidl_generate_interfaces`'s `DEPENDENCIES` argument |
| Client can't distinguish a genuine empty result from a failed call | No `success`/error-explanation field in the response design | Add a `bool success` (and optionally a `string` explanation) field to the response |
| Service call latency higher than expected for a simple operation | Oversized request or response payload (e.g., embedding a large image or point cloud where a reference/ID would suffice) | Reconsider whether the full data belongs in the service payload, or whether a topic-based or reference-based design fits better |
| Confusion about whether a field belongs to Request or Response | `.srv` file's `---` separator misplaced or fields added to the wrong section | Carefully verify field placement relative to `---`; review generated output structure if uncertain |
| Same-package custom message used in a service isn't found during generation | Message and service not listed together in the same `rosidl_generate_interfaces` call (rare, but possible with manually restructured CMake) | Ensure all `.msg`/`.srv` files intended to reference each other are listed within the same `rosidl_generate_interfaces` invocation |

**Related Topics**

- **Defining Custom Messages: `.msg` Syntax and Package Structure**
- **Defining Custom Actions: `.action` Syntax**
- **Services and Request/Response Communication: Sync vs Async Calling Patterns**
- **`rosidl` Code Generation Pipeline Internals**
- **API/Interface Versioning Strategies for Evolving Service Definitions**