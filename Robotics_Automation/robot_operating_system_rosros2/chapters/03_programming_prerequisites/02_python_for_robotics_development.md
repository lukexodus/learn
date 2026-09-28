## Python for Robotics Development


### Overview

Python is one of ROS2's two officially supported client library languages, accessed through `rclpy`, and is favored for rapid prototyping, scripting, high-level state machines, and integration with the broader scientific Python ecosystem (NumPy, OpenCV, PyTorch). This section covers the `rclpy` node lifecycle, packaging conventions distinct from pure-Python projects, Python-specific concurrency considerations, and interoperability patterns with C++ nodes in mixed-language systems.

### Node Structure with `rclpy`

**Example — minimal Python node**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class MinimalPublisher(Node):
    def __init__(self):
        super().__init__('minimal_publisher')
        self.publisher_ = self.create_publisher(String, 'topic', 10)
        self.timer = self.create_timer(0.5, self.timer_callback)
        self.count = 0

    def timer_callback(self):
        msg = String()
        msg.data = f'Hello World: {self.count}'
        self.publisher_.publish(msg)
        self.get_logger().info(f'Publishing: "{msg.data}"')
        self.count += 1


def main(args=None):
    rclpy.init(args=args)
    node = MinimalPublisher()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Key Points**

- Unlike `rclcpp`, `rclpy` nodes don't require explicit `shared_ptr`-style ownership management, since Python's reference-counted garbage collector governs object lifetime — but `node.destroy_node()` should still be called explicitly before `rclpy.shutdown()` to release DDS-level resources (publishers, subscriptions) deterministically rather than waiting on garbage collection timing.
- `self.get_logger()` returns a logger scoped to the node's name, ensuring log output is attributable to the originating node when multiple nodes run in the same process or are aggregated via `ros2 log`.

### Python Package Structure

Python ROS2 packages use the `ament_python` build type, which differs structurally from a typical standalone Python package or a `setuptools`-only project.

**Example — package layout**

```plaintext
my_python_pkg/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── my_python_pkg
├── my_python_pkg/
│   ├── __init__.py
│   ├── minimal_publisher.py
│   └── minimal_subscriber.py
└── test/
    ├── test_copyright.py
    ├── test_flake8.py
    └── test_pep257.py
```

**Example — `setup.py` entry points**

```python
from setuptools import setup

package_name = 'my_python_pkg'

setup(
    name=package_name,
    version='0.0.1',
    packages=[package_name],
    data_files=[
        ('share/ament_index/resource_index/packages',
            [f'resource/{package_name}']),
        (f'share/{package_name}', ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    entry_points={
        'console_scripts': [
            'talker = my_python_pkg.minimal_publisher:main',
            'listener = my_python_pkg.minimal_subscriber:main',
        ],
    },
)
```

**Key Points**

- The `console_scripts` entry points in `setup.py` are what make `ros2 run my_python_pkg talker` resolve to `minimal_publisher.py`'s `main()` function; without a registered entry point, `ros2 run` cannot locate the executable.
- The `resource/my_python_pkg` marker file (referenced in `data_files`) registers the package with the `ament` resource index, allowing tools like `ros2 pkg list` to discover it — this file is typically empty and exists purely as a discovery marker.
- The auto-generated `test/test_flake8.py` and `test/test_pep257.py` run as part of `colcon test`, enforcing PEP 8 and docstring conventions respectively; removing them is possible but forgoes automatic style enforcement in CI.

### Parameters in `rclpy`

**Example — declaring and reading a parameter**

```python
class ConfigurableNode(Node):
    def __init__(self):
        super().__init__('configurable_node')
        self.declare_parameter('update_rate_hz', 10.0)
        rate = self.get_parameter('update_rate_hz').get_parameter_value().double_value
        self.timer = self.create_timer(1.0 / rate, self.tick)

    def tick(self):
        pass
```

**Key Points**

- Parameters must be declared via `declare_parameter` before they can be read; attempting to `get_parameter` an undeclared name raises an exception, a deliberate design choice preventing silent typos from resolving to unexpected defaults.
- `get_parameter_value()` returns a `ParameterValue` message requiring the caller to know and access the correct typed field (`double_value`, `string_value`, `integer_value`, etc.), since ROS2 parameters are dynamically typed at the wire level but the Python API surfaces this explicitly rather than doing implicit coercion.

### Concurrency Considerations: the GIL

Python's Global Interpreter Lock (GIL) is a significant practical difference from C++ nodes when using a `MultiThreadedExecutor`.

**Key Points**

- [Inference] A `MultiThreadedExecutor` running Python callbacks does not achieve true CPU-bound parallelism across those callbacks, since the GIL serializes execution of Python bytecode across threads — concurrency benefits mainly accrue for I/O-bound or blocking-call callbacks (e.g., waiting on a service response, file I/O, network calls), where the GIL is released during the blocking system call.
- CPU-bound Python workloads (heavy NumPy/image processing) that need genuine parallelism typically achieve it either by delegating to C-extension libraries that release the GIL internally (NumPy, OpenCV largely do this for their core operations), or by distributing work across separate OS processes (e.g., separate nodes as separate processes), rather than threads within a single Python `rclpy` node.
- `rclpy.callback_groups.ReentrantCallbackGroup` still has value in Python nodes despite the GIL, since it allows a long-running (potentially blocking, GIL-releasing) callback not to stall unrelated callbacks indefinitely.

### Interoperating with NumPy and OpenCV

A large share of Python's value in ROS2 comes from bridging ROS message types to array/image libraries for perception work.

**Example — converting a ROS `Image` message using `cv_bridge`**

```python
from cv_bridge import CvBridge
import cv2

class ImageProcessor(Node):
    def __init__(self):
        super().__init__('image_processor')
        self.bridge = CvBridge()
        self.subscription = self.create_subscription(
            Image, 'camera/image_raw', self.image_callback, 10)

    def image_callback(self, msg):
        cv_image = self.bridge.imgmsg_to_cv2(msg, desired_encoding='bgr8')
        gray = cv2.cvtColor(cv_image, cv2.COLOR_BGR2GRAY)
        edges = cv2.Canny(gray, 100, 200)
        # further processing...
```

**Key Points**

- `cv_bridge` converts between `sensor_msgs/msg/Image` (ROS2's wire format) and OpenCV's `numpy.ndarray`-backed `Mat`-equivalent representation, handling encoding differences (`bgr8`, `rgb8`, `mono8`, etc.) so pixel data isn't misinterpreted across the boundary.
- This conversion involves a data copy; for very high-throughput pipelines, [Inference] some teams avoid `cv_bridge` and manipulate the raw `msg.data` byte buffer directly via NumPy's zero-copy array views, though this requires manually handling encoding and stride logic that `cv_bridge` otherwise manages.

### Mixed Python/C++ Systems

It is common for a single ROS2 system to combine Python nodes (rapid iteration, scripting, ML inference) with C++ nodes (performance-critical control loops, drivers), communicating purely through the standard ROS2 graph (topics/services/actions) rather than any language-specific bridge.

**Key Points**

- Because message serialization is language-agnostic (defined by `.msg`/`.srv`/`.action` IDL-like files and implemented via `rosidl` code generation for each language), a Python publisher and a C++ subscriber interoperate transparently with no special handling required beyond both depending on the same message package.
- [Inference] A common architectural pattern places Python nodes at higher levels of a system (mission planning, behavior trees, ML-based perception) and C++ nodes at lower, latency-sensitive levels (motor control, real-time state estimation), though this is a convention driven by each language's performance characteristics rather than a ROS2 requirement.

### Python Node Lifecycle and Package Structure

```mermaid
flowchart TD
    A[rclpy.init] --> B[Instantiate Node subclass]
    B --> C[declare_parameter for each config value]
    C --> D[create_publisher / create_subscription / create_timer]
    D --> E[rclpy.spin - blocks, dispatches callbacks]
    E --> F[Callback executes: timer_callback, image_callback, etc.]
    F --> E
    E --> G[KeyboardInterrupt or shutdown signal]
    G --> H[node.destroy_node]
    H --> I[rclpy.shutdown]
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `ParameterNotDeclaredException` on `get_parameter` | Parameter read before `declare_parameter` call | Always `declare_parameter` in `__init__` before any `get_parameter` |
| `ros2 run` reports "No executable found" | Missing or misspelled `console_scripts` entry point in `setup.py` | Verify entry point name matches exactly, rebuild with `colcon build --symlink-install` |
| Node appears to hang under `MultiThreadedExecutor` with CPU-bound callback | GIL contention; one callback holding the GIL starves others | Offload CPU-bound work to a separate process, or a C-extension that releases the GIL |
| `cv_bridge` throws encoding errors | `desired_encoding` argument mismatched with the camera driver's actual published encoding | Inspect `msg.encoding` field at runtime and pass a matching or `passthrough` encoding |
| Python node changes don't take effect after edit | Package installed via copy rather than symlink | Rebuild with `colcon build --symlink-install` |

**Related Topics**

- **`rclpy` Executors and Callback Groups in Depth**
- **Writing Custom Message/Service/Action Interfaces and Language-Agnostic IDL**
- **ML Model Inference Integration (PyTorch/TensorFlow) within `rclpy` Nodes**
- **`cv_bridge` and Zero-Copy Image Pipeline Alternatives**
- **Behavior Trees in Python for High-Level Robot Task Orchestration**