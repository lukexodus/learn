## Integrating Machine Learning With ROS2


### Overview

Integrating machine learning (ML) with ROS 2 covers the architectural patterns for deploying trained models — perception models (object detection, segmentation), learned control policies (reinforcement learning), and generative/foundation models — within a ROS 2 node graph. This spans model inference integration, framework interoperability (PyTorch, TensorFlow, ONNX), performance considerations (GPU access, latency), and the training/deployment workflow boundary between offline model development and online robotic execution.

### General Integration Pattern

```mermaid
flowchart LR
    A[Sensor Topic<br/>Image/PointCloud] --> B[ML Inference Node]
    B --> C[Loaded Model<br/>PyTorch/TensorFlow/ONNX]
    C --> D[Inference Output]
    D --> E[Published ROS 2 Message<br/>Detections/Poses/Commands]
    E --> F[Downstream Consumer Node]
```

A typical ML-integrated ROS 2 node subscribes to raw sensor data, converts it to the tensor format the model expects, runs inference, and republishes results as a standard ROS 2 message type consumable by the rest of the system (e.g., `vision_msgs/msg/Detection2DArray` for object detection output). This keeps the model itself decoupled from ROS 2-specific concerns, with a thin adapter layer handling the conversion in both directions.

### Framework Integration Approaches

- **Direct Python integration (`rclpy`)**: The most straightforward approach for prototyping — a `rclpy` node imports PyTorch/TensorFlow directly and runs inference within a callback. Simple to develop but subject to Python's GIL and generally higher per-call overhead than a compiled C++ node for latency-sensitive applications.
- **C++ integration via LibTorch/TensorFlow C++ API**: For lower-latency or `rclcpp`-based nodes, LibTorch (PyTorch's C++ API) or the TensorFlow C++ API allow model inference within a native ROS 2 C++ node, avoiding Python interpreter overhead at the cost of a more involved build/deployment setup.
- **ONNX Runtime**: Converting models to the ONNX (Open Neural Network Exchange) format and running inference via ONNX Runtime (available for both Python and C++) provides a framework-agnostic deployment path, decoupling the trained model's original framework from the inference-time dependency, and often offering better-optimized inference than the original training framework's runtime.
- **TensorRT**: For NVIDIA GPU-based edge deployment (e.g., Jetson platforms), converting models to TensorRT engines provides significant inference speedup through platform-specific optimization, at the cost of a more constrained conversion/compatibility process compared to ONNX.

### Example: Object Detection Inference Node (Python)

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from vision_msgs.msg import Detection2DArray, Detection2D
from cv_bridge import CvBridge
import torch

class DetectionNode(Node):
    def __init__(self):
        super().__init__('detection_node')
        self.bridge = CvBridge()
        self.model = torch.hub.load('ultralytics/yolov5', 'yolov5s')
        self.model.eval()

        self.sub = self.create_subscription(
            Image, 'camera/image_raw', self.image_callback, 10)
        self.pub = self.create_publisher(
            Detection2DArray, 'detections', 10)

    def image_callback(self, msg):
        cv_image = self.bridge.imgmsg_to_cv2(msg, 'bgr8')
        with torch.no_grad():
            results = self.model(cv_image)

        detections = Detection2DArray()
        detections.header = msg.header
        for *box, conf, cls in results.xyxy[0].tolist():
            det = Detection2D()
            det.bbox.center.position.x = (box[0] + box[2]) / 2
            det.bbox.center.position.y = (box[1] + box[3]) / 2
            det.bbox.size_x = box[2] - box[0]
            det.bbox.size_y = box[3] - box[1]
            detections.detections.append(det)
        self.pub.publish(detections)
```

`cv_bridge` handles conversion between ROS 2's `sensor_msgs/msg/Image` and OpenCV's array format, which is typically the first conversion step before feeding data into most vision model pipelines.

### GPU Access and Resource Management

- **CUDA context management**: A ROS 2 node running GPU inference must manage CUDA context and memory carefully, especially when multiple inference nodes share a single GPU (Jetson platforms in particular, given their unified memory architecture) — uncoordinated memory allocation across multiple model-serving nodes can lead to out-of-memory failures under load.
- **Batching considerations**: Unlike typical offline ML batch inference, ROS 2 nodes usually process one sensor frame at a time as it arrives, meaning many standard ML deployment optimizations (large-batch throughput tuning) apply less directly; inference latency per single frame is usually the relevant metric, not batch throughput.
- **Model warm-up**: The first inference call after model loading is often significantly slower than subsequent calls (CUDA kernel compilation, memory allocation); production nodes typically perform a warm-up inference pass during node initialization before entering normal operation, to avoid an anomalously slow first real inference affecting downstream timing-sensitive consumers.

### Latency and Real-Time Considerations

```mermaid
flowchart TD
    A[Sensor Data Arrival] --> B[Preprocessing:<br/>Resize, Normalize, Tensor Convert]
    B --> C[Model Inference]
    C --> D[Postprocessing:<br/>NMS, Coordinate Transform]
    D --> E[ROS 2 Message Publish]
    E --> F{Total Latency Acceptable<br/>for Downstream Consumer?}
    F -->|No| G[Optimize: smaller model,<br/>TensorRT/ONNX, reduce resolution]
    F -->|Yes| H[Deploy]
```

- Inference latency, not just raw model accuracy, is a first-class design constraint in robotics — a highly accurate model that cannot meet the control loop's required rate may be unsuitable regardless of its offline benchmark performance.
- Preprocessing and postprocessing steps (image resizing, normalization, non-maximum suppression) often contribute meaningfully to total pipeline latency and should be profiled alongside the model's own inference time rather than assumed negligible.
- For safety-relevant perception pipelines, latency should be measured end-to-end (sensor timestamp to published detection timestamp) using the same measurement tools described for general ROS 2 latency analysis (`ros2 topic delay`, `ros2_tracing`), rather than only benchmarking the model in isolation.

### Reinforcement Learning Policy Deployment

Deploying an RL-trained control policy within ROS 2 follows a similar inference-node pattern but with tighter control-loop timing requirements:

```python
class RLPolicyNode(Node):
    def __init__(self):
        super().__init__('rl_policy_node')
        self.policy = torch.jit.load('policy.pt')  # TorchScript for lower overhead
        self.policy.eval()
        self.state_sub = self.create_subscription(
            RobotState, 'robot_state', self.state_callback, 10)
        self.cmd_pub = self.create_publisher(Twist, 'cmd_vel', 10)

    def state_callback(self, msg):
        state_tensor = torch.tensor(msg.to_array()).unsqueeze(0)
        with torch.no_grad():
            action = self.policy(state_tensor)
        cmd = Twist()
        cmd.linear.x, cmd.angular.z = action[0].tolist()
        self.cmd_pub.publish(cmd)
```

Using TorchScript (`torch.jit`) or an equivalent compiled/traced model format, rather than the raw eager-mode PyTorch model, is a common practice for reducing per-inference overhead when the policy sits directly in a control loop's critical path.

### Training/Deployment Workflow Separation

- **Offline training**: Model development, training, and validation typically happen entirely outside ROS 2 (in Python ML frameworks, potentially using data collected from `ros2 bag` recordings as training data), with ROS 2 only entering the picture at deployment time.
- **Sim-to-real considerations**: For RL policies or models trained in simulation (e.g., using Gazebo or Isaac Sim as the training environment), the sim-to-real gap — differences between simulated and real sensor/actuator behavior — is a significant deployment risk that must be validated separately from the ROS 2 integration itself.
- **Model versioning and updates**: Production ML-integrated nodes benefit from treating the model file as a versioned artifact (similar to a configuration file), loaded at startup from a known path or model registry, enabling model updates without requiring a full node code redeployment.

### Simulation Integration for Training Data and RL

- **Gazebo/Isaac Sim as training environments**: Reinforcement learning policies are commonly trained in simulation using a ROS 2 (or direct simulator API) interface to collect rollout data, with the trained policy later deployed as a standard ROS 2 inference node as shown above.
- **`ros2 bag`-based dataset collection**: Recording real robot sensor/action data via `ros2 bag` is a common method for building training or fine-tuning datasets for supervised learning models (e.g., imitation learning from teleoperated demonstrations).

### Common Pitfalls

- Running heavy Python-based inference directly in a `rclpy` callback without considering executor/threading implications, potentially blocking other callbacks on a `SingleThreadedExecutor` for the duration of each inference call.
- Neglecting model warm-up, causing the first real inference in production to introduce an anomalous latency spike that downstream consumers or safety monitors may misinterpret as a fault.
- Treating offline model accuracy metrics as sufficient validation without end-to-end latency profiling within the actual ROS 2 pipeline, missing preprocessing/postprocessing overhead that materially affects real-time suitability.
- Deploying an RL policy trained purely in simulation without adequate sim-to-real validation, risking unsafe or degraded behavior from unmodeled real-world dynamics or sensor noise.
- Uncoordinated GPU memory usage across multiple ML-integrated nodes sharing a single edge GPU, leading to intermittent out-of-memory failures under combined load that don't appear when nodes are tested in isolation.

**Related Topics**

- Latency and Throughput Optimization
- Deploying on Edge Hardware
- `cv_bridge` and Image Message Conversion
- ONNX Runtime and TensorRT for Edge Inference
- Simulation-Based Training with Gazebo/Isaac Sim
- `ros2 bag` Recording and Dataset Collection
- GPU Resource Management in Multi-Node Systems