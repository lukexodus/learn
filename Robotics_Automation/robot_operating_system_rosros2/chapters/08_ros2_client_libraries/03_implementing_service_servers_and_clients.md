## Implementing Service Servers and Clients

### Overview

Services provide ROS2's synchronous-style, request/response communication pattern, complementing the asynchronous pub/sub model. Unlike topics — where any number of publishers and subscribers exchange one-way streams — a service connects exactly one client's request to exactly one server's response per call, following the pattern of a remote procedure call (RPC). Services are appropriate for on-demand operations with a clear terminal answer (e.g., "compute this," "toggle this setting," "reset this state"), whereas long-running or preemptible operations are better modeled with actions.

### Service Definition (`.srv` files)

A service interface is defined in a `.srv` file, split into request and response sections by a `---` delimiter:



```
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum
```

This is declared as a dependency in `CMakeLists.txt` (C++ packages) via `rosidl_generate_interfaces`, or consumed directly if defined in a separate interface-only package — the common convention being to isolate custom `.srv`/`.msg`/`.action` definitions into a dedicated `_interfaces` or `_msgs` package to avoid circular build dependencies between the interface definitions and the nodes that use them.

### Service Server — rclpy

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts

class MinimalService(Node):
    def __init__(self):
        super().__init__('minimal_service')
        self.srv = self.create_service(
            AddTwoInts, 'add_two_ints', self.add_two_ints_callback)

    def add_two_ints_callback(self, request, response):
        response.sum = request.a + request.b
        self.get_logger().info(
            f'Incoming request: a={request.a} b={request.b}')
        return response

def main(args=None):
    rclpy.init(args=args)
    node = MinimalService()
    rclpy.spin(node)
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

The callback receives a pre-allocated `request` object and a `response` object to populate and return. The server executes this callback synchronously whenever a request arrives, dispatched by the same executor mechanism used for subscription callbacks.

### Service Client — rclpy

```python
import sys
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts

class MinimalClientAsync(Node):
    def __init__(self):
        super().__init__('minimal_client_async')
        self.cli = self.create_client(AddTwoInts, 'add_two_ints')
        while not self.cli.wait_for_service(timeout_sec=1.0):
            self.get_logger().info('service not available, waiting again...')
        self.req = AddTwoInts.Request()

    def send_request(self, a, b):
        self.req.a = a
        self.req.b = b
        self.future = self.cli.call_async(self.req)

def main(args=None):
    rclpy.init(args=args)
    minimal_client = MinimalClientAsync()
    minimal_client.send_request(int(sys.argv[1]), int(sys.argv[2]))

    while rclpy.ok():
        rclpy.spin_once(minimal_client)
        if minimal_client.future.done():
            response = minimal_client.future.result()
            minimal_client.get_logger().info(
                f'Result: {response.sum}')
            break

    minimal_client.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

`call_async()` returns a `Future` immediately without blocking — the actual request/response exchange happens asynchronously under the hood, and the caller must either poll `future.done()` inside a spin loop (as shown) or register a done-callback via `future.add_done_callback()`.

### The Deadlock Pitfall: call_async Inside a Callback

A common and easy-to-hit failure mode is calling `future.result()` (a blocking wait) from **inside another callback** running under a `SingleThreadedExecutor`. Since only one callback executes at a time, blocking inside a callback while waiting for the service response — which itself requires the executor to process an incoming message — deadlocks the node permanently.

```mermaid
flowchart TD
    A[Callback A executing] --> B[Calls future.result - blocks]
    B --> C[Waiting for response message]
    C --> D{Can executor process it?}
    D -->|SingleThreadedExecutor: No, busy in Callback A| E[Deadlock]
    D -->|MultiThreadedExecutor or separate callback group| F[Response processed, unblocks]
```

The correct pattern under a single-threaded executor is to use `call_async()` with a registered done-callback (non-blocking), or to move the blocking client call to a separate callback group under a `MultiThreadedExecutor`.

### Service Server — rclcpp

```cpp
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"
#include <memory>

void add(const std::shared_ptr<example_interfaces::srv::AddTwoInts::Request> request,
         std::shared_ptr<example_interfaces::srv::AddTwoInts::Response> response)
{
  response->sum = request->a + request->b;
  RCLCPP_INFO(rclcpp::get_logger("rclcpp"), "Incoming request a: %ld b: %ld",
              request->a, request->b);
}

int main(int argc, char **argv)
{
  rclcpp::init(argc, argv);
  std::shared_ptr<rclcpp::Node> node = rclcpp::Node::make_shared("add_two_ints_server");
  rclcpp::Service<example_interfaces::srv::AddTwoInts>::SharedPtr service =
    node->create_service<example_interfaces::srv::AddTwoInts>("add_two_ints", &add);
  RCLCPP_INFO(rclcpp::get_logger("rclcpp"), "Ready to add two ints.");
  rclcpp::spin(node);
  rclcpp::shutdown();
}
```

### Service Client — rclcpp

```cpp
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"
#include <chrono>
#include <memory>

using namespace std::chrono_literals;

int main(int argc, char **argv)
{
  rclcpp::init(argc, argv);
  std::shared_ptr<rclcpp::Node> node = rclcpp::Node::make_shared("add_two_ints_client");
  rclcpp::Client<example_interfaces::srv::AddTwoInts>::SharedPtr client =
    node->create_client<example_interfaces::srv::AddTwoInts>("add_two_ints");

  auto request = std::make_shared<example_interfaces::srv::AddTwoInts::Request>();
  request->a = 41;
  request->b = 1;

  while (!client->wait_for_service(1s)) {
    if (!rclcpp::ok()) {
      RCLCPP_ERROR(rclcpp::get_logger("rclcpp"), "Interrupted while waiting.");
      return 0;
    }
    RCLCPP_INFO(rclcpp::get_logger("rclcpp"), "service not available, waiting again...");
  }

  auto result = client->async_send_request(request);
  if (rclcpp::spin_until_future_complete(node, result) ==
      rclcpp::FutureReturnCode::SUCCESS)
  {
    RCLCPP_INFO(rclcpp::get_logger("rclcpp"), "Sum: %ld", result.get()->sum);
  } else {
    RCLCPP_ERROR(rclcpp::get_logger("rclcpp"), "Failed to call service");
  }
  rclcpp::shutdown();
  return 0;
}
```

`rclcpp::spin_until_future_complete(node, result)` is the standalone-script equivalent of `rclpy`'s poll loop — it spins the node's executor only until the given future resolves, then returns. The same deadlock caveat applies if this pattern is used from *within* an existing callback under a `SingleThreadedExecutor`.

### CMakeLists.txt Dependency for Custom Interfaces

```cmake
find_package(example_interfaces REQUIRED)
find_package(rosidl_default_generators REQUIRED)

ament_target_dependencies(server_node rclcpp example_interfaces)
```

If the `.srv` file is defined within the same package rather than imported, `rosidl_generate_interfaces()` must be invoked in `CMakeLists.txt` and the generated headers depended upon via `rosidl_target_interfaces()` (or the more modern `<PackageName>__rosidl_typesupport_cpp` target linkage, depending on ROS2 distribution).

### Command-Line Interaction

```bash
ros2 service list
ros2 service type /add_two_ints
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 2, b: 3}"
```

`ros2 service call` is useful for manually invoking a service during development without writing a client node.

### Service Request/Response Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Service Request/Response (svg_diagram)</text>
<rect x="20" y="60" width="220" height="50" class="box" />
<text x="30" y="80" class="txt">Client Node</text>
<text x="30" y="95" class="txt">call_async(request)</text>
<rect x="400" y="60" width="220" height="50" class="box" />
<text x="410" y="80" class="txt">Server Node</text>
<text x="410" y="95" class="txt">create_service(callback)</text>
<line x1="240" y1="75" x2="400" y2="75" stroke="#38bdf8" />
<text x="260" y="70" class="txt">request -&gt;</text>
<line x1="400" y1="95" x2="240" y2="95" stroke="#38bdf8" />
<text x="270" y="115" class="txt">&lt;- response (Future resolves)</text>
<rect x="20" y="150" width="600" height="35" class="box" />
<text x="30" y="173" class="txt">Blocking future.result() inside a callback -&gt; deadlock risk (SingleThreadedExecutor)</text>
<rect x="20" y="200" width="600" height="35" class="box" />
<text x="30" y="223" class="txt">Safe pattern: call_async + done_callback, or MultiThreadedExecutor</text>
</svg>

### Common Pitfalls

- Calling a blocking future-wait (`future.result()` in a spin loop pattern misapplied, or `rclcpp::spin_until_future_complete`) from inside an already-executing callback under a `SingleThreadedExecutor`, causing deadlock
- Forgetting `wait_for_service()` before the first call, resulting in requests silently queued or lost if the server node hasn't started yet
- Mutating a shared `Request` object across multiple `call_async()` invocations before the prior future resolves, leading to a race where the wrong request data is in flight
- Assuming service calls have built-in timeout/retry semantics — they do not; a server that never responds leaves the client's future unresolved indefinitely unless application code implements its own timeout logic
- Defining `.srv` files in the same package as nodes that consume them without properly separating build stages, causing circular dependency errors during `colcon build`

[Inference] The exact recommended pattern for avoiding executor deadlock (dedicated callback groups vs. separate executor instances vs. async callback registration) has shifted across ROS2 tutorial revisions and distributions, so current best-practice guidance should be checked against the specific ROS2 distribution's official documentation rather than treated as fixed.

**Related Topics**

- Actions: Long-Running, Preemptible, Feedback-Producing Tasks
- Callback Groups and MultiThreadedExecutor Patterns
- Custom `.srv` Interface Package Structuring
- `rclpy.Future` and `rclcpp::Future` Semantics
- Service QoS and Timeout Handling Strategies