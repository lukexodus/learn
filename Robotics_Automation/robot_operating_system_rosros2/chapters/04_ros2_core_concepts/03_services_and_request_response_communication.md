## Services and Request Response Communication

### Overview

Services provide ROS2's synchronous, one-to-one request/response communication pattern, complementing topics' asynchronous many-to-many model. A service is appropriate when a node needs to ask another node to perform a specific, typically quick, well-bounded operation and receive a direct result — a discrete function call across process boundaries, rather than a continuous data stream. This section covers `.srv` interface definitions, the service client/server API in both C++ and Python, synchronous vs asynchronous calling patterns, and the architectural boundary between services and topics/actions.

### Service Interface Definition (`.srv`)

A `.srv` file defines a request and response message pair, separated by three dashes, compiled by `rosidl` alongside `.msg` files.

**Example — a custom service definition**

```plaintext
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum
```

**Key Points**

- The request fields (above the `---`) and response fields (below it) are compiled into two distinct generated message types (`AddTwoInts::Request`, `AddTwoInts::Response`), which the client populates and the server returns respectively.
- Unlike topics, a service has no persistent "history" or QoS-driven durability concerns in the same sense — each call is a discrete transaction, though the underlying transport still uses DDS request/response mechanisms with their own (typically less commonly tuned) QoS settings.

### Service Server Implementation

**Example — C++ service server**

```cpp
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"

void handle_add(
  const std::shared_ptr<example_interfaces::srv::AddTwoInts::Request> request,
  std::shared_ptr<example_interfaces::srv::AddTwoInts::Response> response)
{
  response->sum = request->a + request->b;
}

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = rclcpp::Node::make_shared("add_two_ints_server");
  auto service = node->create_service<example_interfaces::srv::AddTwoInts>(
    "add_two_ints", &handle_add);
  rclcpp::spin(node);
  rclcpp::shutdown();
  return 0;
}
```

**Example — Python service server**

```python
from example_interfaces.srv import AddTwoInts
import rclpy
from rclpy.node import Node


class AddTwoIntsServer(Node):
    def __init__(self):
        super().__init__('add_two_ints_server')
        self.srv = self.create_service(AddTwoInts, 'add_two_ints', self.handle_add)

    def handle_add(self, request, response):
        response.sum = request.a + request.b
        return response


def main():
    rclpy.init()
    node = AddTwoIntsServer()
    rclpy.spin(node)
```

**Key Points**

- A service callback must return the populated response object (Python) or populate it via the passed shared pointer (C++) before returning; the client's call remains pending until this happens, so a callback that blocks indefinitely or crashes leaves the client waiting (subject to whatever timeout the client applies, if any).
- Only one server can be registered per service name at a time in the normal case — unlike topics, where many publishers can coexist, a service name is expected to resolve to exactly one provider, since a request/response model has no natural way to reconcile multiple simultaneous responses to the same request.

### Service Client: Synchronous vs Asynchronous Calling

This distinction is the most operationally significant aspect of using services correctly in ROS2.

**Example — asynchronous call (the generally recommended pattern)**

```cpp
auto client = node->create_client<example_interfaces::srv::AddTwoInts>("add_two_ints");

while (!client->wait_for_service(std::chrono::seconds(1))) {
  RCLCPP_INFO(node->get_logger(), "Waiting for service...");
}

auto request = std::make_shared<example_interfaces::srv::AddTwoInts::Request>();
request->a = 2;
request->b = 3;

auto future = client->async_send_request(request);
// Control returns immediately; the result is retrieved later via the future,
// e.g. inside spin's callback processing or via rclcpp::spin_until_future_complete
```

**Example — Python asynchronous call**

```python
future = self.client.call_async(request)
future.add_done_callback(self.handle_response)

def handle_response(self, future):
    response = future.result()
    self.get_logger().info(f'Result: {response.sum}')
```

**Key Points**

- **Calling a service synchronously from within a node's own callback under a `SingleThreadedExecutor` will deadlock**: the synchronous call blocks the only thread the executor has, but that same thread is required to process the incoming response — the response can never be processed because the thread that would process it is stuck waiting on itself. This is one of the most commonly documented ROS2 beginner pitfalls.
- The asynchronous pattern (`async_send_request`/`call_async` plus a future) avoids this deadlock because it returns control to the executor immediately, allowing the executor to continue processing other callbacks (including, eventually, the response) while the future remains pending.
- A synchronous, blocking call (`client->call(request)` style APIs, where available) is safe only when invoked from a context *outside* any node's own spinning callback — for instance, from `main()` before `spin()` begins, or from a separate thread not shared with the executor.

### Waiting for Service Availability

**Key Points**

- `wait_for_service(timeout)` blocks (or polls, depending on API) until a server for the given name becomes available, or the timeout elapses — necessary because service servers, like all nodes, may start up in any order, and calling a client before its corresponding server exists will otherwise fail immediately or hang depending on the specific API and timeout behavior.
- Production code typically wraps this in a loop with logging (as in the C++ example above) so that a missing or slow-starting server produces an informative, repeated log message rather than an opaque hang.

### Services vs Topics vs Actions: Architectural Decision

| Criterion | Topic | Service | Action |
| --- | --- | --- | --- |
| Communication shape | Many-to-many, continuous | One-to-one, single request/response | One-to-one, long-running, cancellable |
| Blocking | N/A (async delivery) | Can be sync or async | Always async, with feedback |
| Typical duration | Ongoing stream | Fast, bounded | Potentially long (seconds to minutes) |
| Cancellation support | N/A | No | Yes |
| Progress reporting | N/A | No | Yes (feedback messages) |
| Example use | Sensor data, robot state | "Compute this transform," "get current pose" | "Navigate to this pose," "execute this trajectory" |

**Key Points**

- The deciding question when choosing between a Service and an Action is typically: *could this operation take long enough, or need to be interrupted, that the caller would want to check progress or cancel it?* If yes, an Action is the appropriate fit even if the operation "sounds like" a simple request; if the operation is reliably fast and atomic, a Service suffices.
- A common anti-pattern is implementing a long-running operation (e.g., a multi-second calibration routine) as a Service, which forces the client to block (or manage its own timeout/cancellation logic manually) for an operation ROS2 Actions already model natively.

### Request/Response Flow

```mermaid
sequenceDiagram
    participant Client
    participant Executor
    participant Server

    Client->>Server: async_send_request(AddTwoInts::Request)
    Note over Client: Returns immediately with a future
    Client->>Executor: continues processing other callbacks
    Server->>Server: handle_add() computes response
    Server-->>Client: AddTwoInts::Response delivered
    Executor->>Client: future.result() available / done callback fires
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Node hangs indefinitely on a service call | Synchronous blocking call made from within the node's own callback under a `SingleThreadedExecutor` | Use `async_send_request`/`call_async` with a future or done-callback instead |
| Client fails immediately with "service not available" | Server node not yet started, or wrong service name/namespace | Use `wait_for_service` with a timeout loop; verify name via `ros2 service list` |
| Two nodes both claim to serve the same service name | Duplicate server registration under an identical, non-namespaced name | Namespace each server distinctly, or ensure only one instance runs |
| Long-running operation implemented as a Service causes client-side timeouts or unresponsive UI | Operation duration mismatched to the Service pattern's assumption of fast, atomic requests | Refactor as an Action to support cancellation and progress feedback |
| Response callback (Python `add_done_callback`) never fires | `rclpy.spin()` not running, or future not properly tracked in a context the executor is actively processing | Ensure the node is actively spinning when the response is expected to arrive |

**Related Topics**

- **Actions: Goals, Feedback, Results, and Cancellation**
- **Topics and Publish/Subscribe Messaging**
- **Writing Custom `.srv` Interfaces and `rosidl` Code Generation**
- **Executors and Callback Groups: Avoiding Deadlocks in Multi-Callback Nodes**
- **Parameter Services: `get_parameters`/`set_parameters` as a Built-In Service Example**