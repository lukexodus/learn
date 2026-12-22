## Machine Learning Frameworks in Robotics Stacks


### Scope and Definitions

A **machine learning (ML) framework** is a software library that provides tensor computation, automatic differentiation, model definition, and usually training and inference facilities. In a robotics stack, three kinds of software are distinguished:

- **Training frameworks** (PyTorch, JAX, TensorFlow/Keras) are used offline to fit model parameters.
- **Inference runtimes and compilers** (ONNX Runtime, TensorRT, OpenVINO, LiteRT, ExecuTorch, Apache TVM) execute trained models efficiently on target hardware.
- **Robot-learning ecosystems** (LeRobot, Isaac Lab, MuJoCo/MJX, Stable-Baselines3, robomimic) provide environments, datasets, algorithms, and training recipes built on top of the training frameworks.

A **robotics stack** is the layered software architecture of drivers, middleware (for example, ROS 2, a publish/subscribe framework built on DDS), perception, state estimation, planning, control, safety, and application logic. ML components are inserted into this stack as perception models, learned policies, learned planners, and high-level reasoning models.

> Framework versions, supported operators, accelerator support, and API names change quickly. Behavior described here may vary with library version, hardware, and driver release. Verify against the documentation of the exact versions you deploy.

**Key Points**

- The ML framework used to train a model is rarely the one used to run it on the robot. A typical path is PyTorch for training, ONNX for interchange, and TensorRT or ONNX Runtime for inference.
- ML components are soft real-time, probabilistic, and data-dependent. They must be isolated from hard real-time control and certified safety functions by architecture, not by hope.
- Most integration failures come from interface mismatches (preprocessing, normalization, units, timestamps, tensor layouts) rather than from the framework itself.
- Reproducibility, versioning, and runtime monitoring matter as much as model accuracy in a deployed robot.

---

### 1. Roles of ML in a Robotics Stack

#### 1.1 Functional Placement

| Functional area | Typical ML tasks | Typical rate [Inference] | Common framework path |
| --- | --- | --- | --- |
| Perception | Object detection, segmentation, depth estimation, 6-DoF pose estimation, grasp detection | 10–60 Hz | PyTorch → ONNX → TensorRT/OpenVINO |
| State estimation | Learned odometry, place recognition, learned measurement models, contact estimation | 10–200 Hz | PyTorch → ONNX or libtorch |
| Prediction | Human or agent trajectory forecasting | 5–30 Hz | PyTorch → ONNX |
| Planning | Learned sampling distributions, learned heuristics, neural collision checking | On demand | PyTorch/JAX, hybrid with classical planners |
| Control | Imitation or RL policies, residual policies, learned dynamics for model predictive control | 20–1000 Hz | PyTorch/JAX → ONNX/libtorch/TensorRT |
| Task reasoning | Vision-language models, language planners, vision-language-action (VLA) models | 0.1–10 Hz | PyTorch/JAX (Transformers-based), remote servers |
| Diagnostics | Anomaly detection, predictive maintenance, calibration regression | Seconds to minutes | scikit-learn, XGBoost, PyTorch |

#### 1.2 Reference Placement Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 545" width="820" height="545" role="img" aria-labelledby="mlstack">
<title id="mlstack">ML Placement in a Robotics Stack (svg_diagram)</title>
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">ML Placement in a Robotics Stack (svg_diagram)</text>
<text x="220" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#37474f">Stack layer</text>
<text x="620" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#37474f">Typical frameworks and runtimes</text>
<rect x="20" y="70" width="400" height="56" rx="6" fill="#ede7f6" stroke="#5e35b1" />
<text x="220" y="94" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Task Reasoning</text>
<text x="220" y="113" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">VLM, LLM planner, VLA models</text>
<rect x="440" y="70" width="360" height="56" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="620" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Transformers libraries, PyTorch, JAX,</text>
<text x="620" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">remote model servers</text>
<rect x="20" y="140" width="400" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="220" y="164" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Perception</text>
<text x="220" y="183" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Detection, segmentation, depth, pose</text>
<rect x="440" y="140" width="360" height="56" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="620" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PyTorch export, ONNX Runtime,</text>
<text x="620" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TensorRT, OpenVINO, LiteRT</text>
<rect x="20" y="210" width="400" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="220" y="234" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Policy and Planning</text>
<text x="220" y="253" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Imitation, diffusion, RL, learned planners</text>
<rect x="440" y="210" width="360" height="56" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="620" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PyTorch, JAX, LeRobot, Stable-Baselines3,</text>
<text x="620" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">RSL-RL, Isaac Lab, MuJoCo/MJX</text>
<rect x="20" y="280" width="400" height="56" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="220" y="304" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Safety Filter and Runtime Monitor</text>
<text x="220" y="323" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Limits, barriers, OOD checks, watchdogs</text>
<rect x="440" y="280" width="360" height="56" rx="6" fill="#ffffff" stroke="#c62828" />
<text x="620" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Deterministic C++ or PLC code,</text>
<text x="620" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">no learned inference in the filter</text>
<rect x="20" y="350" width="400" height="56" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="220" y="374" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Real-time Control</text>
<text x="220" y="393" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Servo loops, vendor controller, drives</text>
<rect x="440" y="350" width="360" height="56" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="620" y="374" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ros2_control, vendor SDK,</text>
<text x="620" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">certified safety controller</text>
<line x1="220" y1="126" x2="220" y2="140" stroke="#37474f" stroke-width="1.5" marker-end="url(#ma)" />
<line x1="220" y1="196" x2="220" y2="210" stroke="#37474f" stroke-width="1.5" marker-end="url(#ma)" />
<line x1="220" y1="266" x2="220" y2="280" stroke="#37474f" stroke-width="1.5" marker-end="url(#ma)" />
<line x1="220" y1="336" x2="220" y2="350" stroke="#37474f" stroke-width="1.5" marker-end="url(#ma)" />
<line x1="420" y1="98" x2="440" y2="98" stroke="#37474f" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="420" y1="168" x2="440" y2="168" stroke="#37474f" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="420" y1="238" x2="440" y2="238" stroke="#37474f" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="420" y1="308" x2="440" y2="308" stroke="#37474f" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="420" y1="378" x2="440" y2="378" stroke="#37474f" stroke-width="1.2" stroke-dasharray="3,3" />
<rect x="20" y="425" width="780" height="34" rx="6" fill="#e0f2f1" stroke="#00695c" />
<text x="410" y="447" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Middleware: ROS 2 / DDS messages, QoS, intra-process and zero-copy transport, time synchronization</text>
<rect x="20" y="472" width="780" height="34" rx="6" fill="#f3e5f5" stroke="#8e24aa" />
<text x="410" y="494" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Compute: CPU, discrete GPU, embedded GPU (Jetson), NPU/TPU, FPGA, microcontroller</text>
<text x="410" y="528" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#37474f">Learned components sit above the safety filter. The certified safety controller acts on the drives independently.</text>
</svg>

**Key Points**

- Learned components feed a deterministic safety filter. They never connect directly to safety-rated outputs.
- Higher layers tolerate more latency and compute. Lower layers demand bounded execution time.

---

### 2. Framework Landscape

#### 2.1 Training and General-purpose Frameworks

| Framework | Strengths | Robotics relevance | Considerations |
| --- | --- | --- | --- |
| PyTorch | Dynamic graphs, large ecosystem, `torch.compile`, `torch.export`, libtorch (C++) | Dominant in robot-learning research. Underpins LeRobot, Isaac Lab workflows, and many perception libraries | TorchScript is in maintenance mode and `torch.export` is the recommended path for new work. Verify for your release |
| JAX | Functional transforms (`jit`, `vmap`, `grad`), XLA compilation, strong accelerator batching | Massively parallel simulation and RL (MJX, Brax) | Smaller embedded deployment story. Typically exported via ONNX converters, StableHLO, or served remotely |
| TensorFlow / Keras 3 | Mature serving and mobile tooling, LiteRT (formerly TensorFlow Lite) | Edge and microcontroller deployment, legacy perception code | Keras 3 supports multiple backends (TensorFlow, JAX, PyTorch) |
| scikit-learn, XGBoost, LightGBM | Classical ML on tabular data | Predictive maintenance, calibration regression, fault classification | Not suited to raw images or point clouds |

#### 2.2 Inference Runtimes and Compilers

| Runtime | Target hardware | Input format | Notes |
| --- | --- | --- | --- |
| ONNX Runtime | CPU, NVIDIA (CUDA, TensorRT), Intel (OpenVINO), AMD, DirectML, Qualcomm, Core ML via execution providers | ONNX | Hardware portability through pluggable execution providers (EPs) |
| TensorRT | NVIDIA GPUs including Jetson | ONNX, native APIs | Engines are specific to GPU architecture and TensorRT version |
| OpenVINO | Intel CPU, integrated GPU, NPU | ONNX, native IR | Strong on Intel industrial PCs |
| LiteRT (TensorFlow Lite) | Mobile CPUs, GPUs, Edge TPU, microcontrollers (LiteRT for Microcontrollers) | `.tflite` | Edge TPU requires full-integer quantized models compiled with the Edge TPU compiler |
| ExecuTorch | Mobile, embedded, microcontrollers | PyTorch `torch.export` programs | PyTorch-native edge runtime |
| libtorch | CPU, CUDA | TorchScript or exported programs | PyTorch C++ API, usable directly in ROS 2 C++ nodes |
| Apache TVM | Many backends | Many frontends | Ahead-of-time compilation and auto-tuning, higher integration effort |
| NCNN, MNN | Mobile and ARM CPUs | Converted models | Lightweight CPU-focused inference |
| OpenCV DNN | CPU, some GPU | ONNX and others | Convenient for simple models already in an OpenCV pipeline |
| NVIDIA Triton Inference Server | GPU/CPU servers, Jetson | Multiple formats | Model serving with batching and versioning |

#### 2.3 Robot-learning Ecosystems

| Project | Purpose | Built on |
| --- | --- | --- |
| LeRobot | Datasets, policy implementations (for example ACT, diffusion policy), and training/evaluation tooling for real robots | PyTorch |
| robomimic | Imitation-learning benchmarks and algorithms | PyTorch |
| Isaac Sim / Isaac Lab | GPU-accelerated simulation and parallel RL training workflows | PyTorch (with RL libraries such as RSL-RL, rl_games, skrl, Stable-Baselines3 integrations) |
| MuJoCo, MJX | Physics simulation, with MJX running on JAX accelerators. A newer GPU backend (MuJoCo Warp) also exists [Unverified for maturity] | C/C++, JAX |
| Brax | Differentiable physics and RL in JAX | JAX |
| Gymnasium | Standard environment API | Python |
| Stable-Baselines3 | Reliable RL algorithm implementations (PPO, SAC, TD3) | PyTorch |
| ManiSkill | GPU-parallelized manipulation benchmarks | PyTorch/SAPIEN |

#### 2.4 Perception Libraries

| Library | Typical use | Licensing note |
| --- | --- | --- |
| Ultralytics YOLO | Real-time detection, segmentation, pose | Dual-licensed (AGPL-3.0 or commercial). Review before product use |
| Detectron2, MMDetection | Research-grade detection and segmentation | Open-source licenses, verify per version |
| NVIDIA TAO Toolkit, Isaac ROS | Training and accelerated perception on NVIDIA hardware | Vendor licensing applies |
| Open3D, PCL | Point clouds (Open3D has learning-adjacent ML modules, PCL is classical) | Permissive open-source |
| Kornia | Differentiable computer vision in PyTorch | Open-source |

> Model weights have licenses separate from the code that loads them. Some released robotics foundation-model weights carry non-commercial or custom terms. Verify before deployment.

---

### 3. Model Lifecycle and Interchange Formats

#### 3.1 Lifecycle

```mermaid
flowchart LR
    A["Data collection - teleoperation, logs, simulation"] --> B["Curation and labeling"]
    B --> C["Training - PyTorch, JAX"]
    C --> D["Evaluation - offline metrics and simulation"]
    D --> E["Export - ONNX, torch.export"]
    E --> F["Optimization - FP16, INT8, TensorRT, OpenVINO"]
    F --> G["Parity and latency tests"]
    G --> H["Staged deployment - shadow, canary, full"]
    H --> I["Monitoring and logging"]
    I --> A
    D -.->|fails gate| C
    G -.->|fails gate| E
```

#### 3.2 Interchange and Serialization Formats

| Format | Produced by | Consumed by | Notes |
| --- | --- | --- | --- |
| ONNX (`.onnx`) | PyTorch, TensorFlow, JAX converters | ONNX Runtime, TensorRT, OpenVINO | An open graph format. Operator coverage depends on the opset version |
| `torch.export` program (`.pt2`) | PyTorch | ExecuTorch, AOT-compiled runtimes | Newer PyTorch export path |
| TorchScript (`.pt`) | PyTorch | libtorch | Legacy path, still encountered in existing code |
| SavedModel / `.keras` | TensorFlow/Keras | TF Serving, converters to LiteRT |  |
| `.tflite` | LiteRT converter | LiteRT, Edge TPU compiler |  |
| TensorRT engine (`.engine`, `.plan`) | `trtexec`, TensorRT API | TensorRT runtime | Not portable across GPU architectures or TensorRT versions |
| OpenVINO IR (`.xml` + `.bin`) | OpenVINO model conversion | OpenVINO runtime |  |
| safetensors | Hugging Face ecosystem | Many | Weights only, no code execution on load |

> Pickle-based checkpoints (`torch.load` on untrusted files) can execute arbitrary code. Use `weights_only=True` where supported, prefer safetensors for weights from external sources, and verify checksums.

#### 3.3 Export and Parity Verification

**Example**

```python
import numpy as np
import torch
import torch.nn as nn
import onnx
import onnxruntime as ort

class GraspNet(nn.Module):
    """Illustrative regressor: image -> [x, y, z, qx, qy, qz, qw]."""
    def __init__(self):
        super().__init__()
        self.backbone = nn.Sequential(
            nn.Conv2d(3, 16, 3, stride=2, padding=1), nn.ReLU(),
            nn.Conv2d(16, 32, 3, stride=2, padding=1), nn.ReLU(),
            nn.AdaptiveAvgPool2d(1), nn.Flatten())
        self.head = nn.Linear(32, 7)

    def forward(self, image):
        return self.head(self.backbone(image))

model = GraspNet().eval()
dummy = torch.randn(1, 3, 224, 224)

torch.onnx.export(
    model, dummy, "grasp.onnx",
    input_names=["image"], output_names=["grasp"],
    dynamic_axes={"image": {0: "batch"}, "grasp": {0: "batch"}},
    opset_version=17)

onnx.checker.check_model(onnx.load("grasp.onnx"))

sess = ort.InferenceSession("grasp.onnx", providers=["CPUExecutionProvider"])
with torch.inference_mode():
    ref = model(dummy).numpy()
out = sess.run(None, {"image": dummy.numpy()})[0]
np.testing.assert_allclose(ref, out, rtol=1e-3, atol=1e-5)
print("max abs diff:", float(np.abs(ref - out).max()))
```

**Output**



```
max abs diff: 2.384185791015625e-07
```

The exact difference depends on hardware, library versions, and random weights. The exporter API has evolved across PyTorch releases (for example, a newer `dynamo`-based exporter exists), so check the documentation for your version.

**Key Points**

- Always run a numerical parity test between the training framework and the deployment runtime on representative inputs.
- Opset version, dynamic shapes, and unsupported operators (custom ops, some attention or sampling operators) are the common export failure points.
- Simplification tools such as `onnx-simplifier` can reduce graph complexity before engine building.

---

### 4. Training Frameworks for Robot Learning

#### 4.1 Imitation Learning

**Behavior cloning (BC)** fits a policy $\pi_\theta$ to demonstration pairs of observation $o$ and action $a$:

$$\mathcal{L}_{BC}(\theta) = \mathbb{E}_{(o,a)\sim\mathcal{D}}\left[\lVert \pi_\theta(o) - a \rVert_2^2\right]$$

BC suffers from compounding error. With per-step error $\epsilon$ and horizon $T$, the cumulative error can grow on the order of $\epsilon T^2$ because the policy drifts into states absent from the demonstrations. Dataset aggregation (DAgger), data augmentation, and action chunking mitigate this.

**Action chunking with transformers (ACT)** predicts a sequence of $H$ future actions per inference, reducing effective decision frequency and compounding error. At execution, overlapping predictions for the same timestep can be blended by temporal ensembling:

$$a_t = \frac{\sum_{i=0}^{N-1} w_i\, a_t^{(i)}}{\sum_{i=0}^{N-1} w_i}, \qquad w_i = e^{-m i}$$

Here $a_t^{(i)}$ is the $i$-th prediction made for time $t$ (with $i=0$ the oldest) and $m$ controls how quickly new predictions are weighted.

**Diffusion policies** model the action distribution by denoising. The training objective predicts the added noise:

$$\mathcal{L}(\theta) = \mathbb{E}_{k,\epsilon,(o,a^0)}\left[\lVert \epsilon - \epsilon_\theta\big(\sqrt{\bar\alpha_k}\,a^0 + \sqrt{1-\bar\alpha_k}\,\epsilon,\ o,\ k\big)\rVert^2\right]$$

Inference requires several iterative denoising steps, which raises latency relative to a single forward pass.

**Example**

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

class Normalizer:
    def __init__(self, x):
        self.mean = x.mean(0, keepdim=True)
        self.std = x.std(0, keepdim=True).clamp_min(1e-6)
    def norm(self, x):   return (x - self.mean) / self.std
    def denorm(self, x): return x * self.std + self.mean

def make_mlp(i, o, h=256):
    return nn.Sequential(nn.Linear(i, h), nn.ReLU(),
                         nn.Linear(h, h), nn.ReLU(),
                         nn.Linear(h, o))

def train_bc(obs, act, epochs=50, bs=256, lr=3e-4):
    obs_n, act_n = Normalizer(obs), Normalizer(act)
    policy = make_mlp(obs.shape[1], act.shape[1])
    opt = torch.optim.AdamW(policy.parameters(), lr=lr, weight_decay=1e-4)
    ds = torch.utils.data.TensorDataset(obs_n.norm(obs), act_n.norm(act))
    dl = torch.utils.data.DataLoader(ds, batch_size=bs, shuffle=True)
    for _ in range(epochs):
        for o, a in dl:
            loss = F.mse_loss(policy(o), a)
            opt.zero_grad()
            loss.backward()
            nn.utils.clip_grad_norm_(policy.parameters(), 1.0)
            opt.step()
    # Normalization statistics are part of the model and must ship with it.
    return policy, obs_n, act_n
```

**Key Points**

- Normalization statistics, observation ordering, and action scaling are part of the trained artifact. Losing them is a common deployment bug.
- Real-robot imitation learning is sensitive to camera placement, lighting, and control frequency. Record these in dataset metadata.

#### 4.2 Reinforcement Learning and Sim-to-real

The policy-gradient algorithm PPO maximizes a clipped surrogate objective:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(r_t(\theta)\hat{A}_t,\ \mathrm{clip}\big(r_t(\theta),1-\epsilon,1+\epsilon\big)\hat{A}_t\right)\right], \qquad r_t(\theta) = \frac{\pi_\theta(a_t\mid s_t)}{\pi_{\theta_{old}}(a_t\mid s_t)}$$

**Domain randomization** trains over a distribution $p(\xi)$ of simulator parameters (masses, friction, latencies, sensor noise) so that the policy is robust to the real system's unknown parameters:

$$\max_\pi\ \mathbb{E}_{\xi\sim p(\xi)}\ \mathbb{E}_{\tau\sim\pi,\xi}\left[\sum_t \gamma^t r_t\right]$$

**Example**

```python
import gymnasium as gym
from stable_baselines3 import PPO

env = gym.make("Pendulum-v1")           # stand-in for a robot simulation environment
model = PPO("MlpPolicy", env, n_steps=2048, batch_size=64,
            learning_rate=3e-4, verbose=0)
model.learn(total_timesteps=200_000)
model.save("ppo_pendulum")
```

To export a Stable-Baselines3 policy to ONNX, wrap the network so the exported module takes an observation tensor and returns a deterministic action:

```python
import torch
import torch.nn as nn

class OnnxablePolicy(nn.Module):
    def __init__(self, policy):
        super().__init__()
        self.policy = policy
    def forward(self, obs):
        # Internal method name is version-dependent; consult the SB3 export documentation.
        return self.policy._predict(obs, deterministic=True)

wrapped = OnnxablePolicy(model.policy).eval()
obs_dim = env.observation_space.shape[0]
torch.onnx.export(wrapped, torch.randn(1, obs_dim), "ppo_pendulum.onnx",
                  input_names=["obs"], output_names=["action"], opset_version=17)
```

| Concern | Practice |
| --- | --- |
| Latency mismatch | Randomize sensing and actuation delays in simulation |
| Observation mismatch | Use only observations that are available on the real robot at the real rate |
| Action interface | Prefer position or velocity targets tracked by a high-rate low-level controller rather than raw torques |
| Reward exploits | Inspect rollouts visually and with logged metrics, not only reward curves |
| Policy rate | Locomotion and manipulation policies commonly run at tens of Hz while joint servo loops run faster [Inference] |

---

### 5. Optimization for Deployment

#### 5.1 Numeric Precision

| Precision | Typical use | Risk |
| --- | --- | --- |
| FP32 | Reference, training, small models | Highest cost |
| FP16 / BF16 | Default for GPU inference | Overflow or underflow in some layers. BF16 has lower mantissa precision |
| INT8 | Perception backbones on embedded GPUs, NPUs, Edge TPU | Accuracy loss without careful calibration |
| FP8 | Newer NVIDIA architectures | Hardware- and toolchain-specific |
| INT4 and lower | Large language and VLA model weights | Quality loss, library-specific behavior |

Affine quantization maps a real value $x$ to an integer $q$ using scale $s$ and zero point $z$:

$$q = \mathrm{clip}\!\left(\mathrm{round}\!\left(\frac{x}{s}\right) + z,\ q_{min},\ q_{max}\right), \qquad \hat{x} = s\,(q - z)$$

For symmetric INT8 quantization, a common choice is $s = \max|x| / 127$ with $z = 0$.

- **Post-training quantization (PTQ)** needs only a calibration dataset. The calibration data must represent deployment conditions (lighting, backgrounds, motion blur), otherwise activation ranges are wrong.
- **Quantization-aware training (QAT)** simulates quantization during training and usually recovers more accuracy.
- Regression heads (poses, joint targets) are often more sensitive than classification heads. Keeping the final layers in higher precision (mixed precision) is a common mitigation.
- Evaluate quantized models on the task metric (grasp success, pose error), not only on a classification benchmark.

#### 5.2 Compression

Knowledge distillation trains a smaller student on a teacher's softened outputs with temperature $T$:

$$\mathcal{L} = \alpha\,\mathcal{L}_{task} + (1-\alpha)\,T^2\,\mathrm{KL}\!\left(\sigma(z_t/T)\ \Vert\ \sigma(z_s/T)\right)$$

Other techniques include structured pruning, low-rank factorization, reduced input resolution, and smaller backbones. Measure end-to-end latency after each change, because FLOP reduction does not always translate to latency reduction on a given accelerator.

#### 5.3 Building Optimized Engines

**Example**

```bash
# Build a TensorRT engine with FP16 from an ONNX model (on the target device)
trtexec --onnx=grasp.onnx \
        --saveEngine=grasp_fp16.engine \
        --fp16 \
        --shapes=image:1x3x224x224
```

```python
import onnxruntime as ort

providers = [
    ("TensorrtExecutionProvider", {
        "trt_fp16_enable": True,
        "trt_engine_cache_enable": True,
        "trt_engine_cache_path": "/var/cache/trt",
    }),
    "CUDAExecutionProvider",
    "CPUExecutionProvider",
]
print(ort.get_available_providers())     # confirm the provider actually exists
sess = ort.InferenceSession("grasp.onnx", providers=providers)
print(sess.get_providers())              # providers actually in use
```

If a provider cannot be loaded, ONNX Runtime may fall back to the next provider with only a warning. Always log the active providers at startup.

**Key Points**

- Build TensorRT engines on the deployment hardware class and TensorRT version. Cache them as build artifacts keyed by device and version.
- Use fixed input shapes where possible. Dynamic shapes can introduce re-optimization stalls and variable latency.
- On Jetson devices, power mode and clocks affect latency (commonly `sudo nvpmodel -m 0` and `sudo jetson_clocks`). Monitor thermals with `tegrastats`, since throttling changes timing.

---

### 6. Inference Runtimes and Hardware Targets

| Hardware | Typical runtime options | Notes |
| --- | --- | --- |
| NVIDIA discrete GPU (workstation, server) | TensorRT, ONNX Runtime (CUDA or TensorRT EP), PyTorch | Highest throughput, higher power draw |
| NVIDIA Jetson (embedded) | TensorRT, ONNX Runtime, Isaac ROS packages | Some modules (for example AGX Orin) also include deep learning accelerators (DLA) for supported layers |
| Intel CPU / iGPU / NPU | OpenVINO, ONNX Runtime with OpenVINO EP | Common in industrial PCs |
| AMD GPU | ROCm-enabled PyTorch, ONNX Runtime with ROCm/MIGraphX | Support varies by device and release |
| ARM CPU (Raspberry Pi class, mobile SoCs) | ONNX Runtime, LiteRT with XNNPACK, NCNN | Prefer small, quantized models |
| Edge accelerators (Hailo, Coral Edge TPU, Qualcomm NPUs) | Vendor compilers and runtimes | Operator coverage is limited, models need conversion and quantization |
| Microcontrollers | LiteRT for Microcontrollers, ExecuTorch micro profiles | Tiny models (keyword spotting, simple anomaly detection) |

**Selection factors**

- Latency distribution (median and tail), not only throughput.
- Power, thermal envelope, and mechanical constraints.
- Supported operators for your architecture (attention, deformable convolution, custom ops).
- Toolchain maturity, driver availability, and long-term support for the target operating system.
- Supply of the compute module across the product lifecycle.

---

### 7. Integration with ROS 2 and Middleware

#### 7.1 Integration Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| In-process node | ML runs inside a ROS 2 node (Python or C++) | Simple, easy to debug | Blocking inference can stall callbacks. A crash affects the node |
| Composable nodes with intra-process communication | Camera driver and inference node share one process | Avoids serialization and copies for messages passed within the process | Less isolation |
| Separate inference server | Dedicated process (gRPC, shared memory, ZeroMQ, Triton) | Isolation, language independence, shared GPU across clients | Extra hop, IPC latency, more deployment pieces |
| Remote or cloud inference | Model on a remote GPU host | Large models, easy updates | Network latency and availability risk |
| GPU-resident pipeline | Messages carry GPU buffers between nodes (for example, NITROS in Isaac ROS using ROS 2 type adaptation) | Minimizes host-device copies | Vendor-specific, ties to supported hardware and packages |
| Policy as controller plugin | Policy runs inside a `ros2_control` controller | Tight coupling to joint interfaces | Must respect real-time constraints |

ROS 2 type adaptation (REP 2007) lets a publisher and subscriber exchange a custom in-memory type while the wire format remains a standard message, reducing conversion cost. Loaned messages and shared-memory middleware configurations can reduce copies for large payloads such as images, subject to the middleware in use.

#### 7.2 Message and Transport Choices

| Data | Common message type | Notes |
| --- | --- | --- |
| Camera images | `sensor_msgs/msg/Image`, `CompressedImage` | Use `cv_bridge` for OpenCV conversion. Check encoding (`rgb8` vs `bgr8`) |
| Detections | `vision_msgs/msg/Detection2DArray`, `Detection3DArray` | Standardized detection output |
| Point clouds | `sensor_msgs/msg/PointCloud2` | Large, consider voxel downsampling before inference |
| Poses | `geometry_msgs/msg/PoseStamped` | Always set `frame_id` and use the sensor timestamp |
| Policy actions | `trajectory_msgs/msg/JointTrajectory`, controller command topics | Define units and limits explicitly |

**QoS guidance.** For high-rate sensor streams feeding inference, a best-effort reliability with history depth 1 drops stale frames instead of queueing them. Queueing under overload increases latency without improving freshness.

#### 7.3 Python Inference Node

**Example**

```python
import numpy as np
import cv2
import onnxruntime as ort
import rclpy
from rclpy.node import Node
from rclpy.time import Time
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from sensor_msgs.msg import Image
from geometry_msgs.msg import PoseStamped
from cv_bridge import CvBridge

MEAN = np.array([0.485, 0.456, 0.406], dtype=np.float32)
STD = np.array([0.229, 0.224, 0.225], dtype=np.float32)

def preprocess(bgr, size=224):
    rgb = cv2.cvtColor(cv2.resize(bgr, (size, size)), cv2.COLOR_BGR2RGB)
    x = (rgb.astype(np.float32) / 255.0 - MEAN) / STD
    return np.ascontiguousarray(x.transpose(2, 0, 1)[None])

class GraspInferenceNode(Node):
    def __init__(self):
        super().__init__("grasp_inference")
        self.declare_parameter("model_path", "grasp.onnx")
        self.declare_parameter("rate_hz", 15.0)
        self.declare_parameter("max_age_s", 0.15)
        path = self.get_parameter("model_path").value
        rate = self.get_parameter("rate_hz").value
        self.max_age = self.get_parameter("max_age_s").value

        providers = ["CUDAExecutionProvider", "CPUExecutionProvider"]
        self.sess = ort.InferenceSession(path, providers=providers)
        self.get_logger().info(f"providers: {self.sess.get_providers()}")
        self.in_name = self.sess.get_inputs()[0].name
        self.out_name = self.sess.get_outputs()[0].name
        # Warm-up avoids first-call latency spikes during operation.
        self.sess.run([self.out_name],
                      {self.in_name: np.zeros((1, 3, 224, 224), np.float32)})

        self.bridge = CvBridge()
        self.latest = None
        qos = QoSProfile(reliability=ReliabilityPolicy.BEST_EFFORT,
                         history=HistoryPolicy.KEEP_LAST, depth=1)
        self.create_subscription(Image, "image_raw", self.on_image, qos)
        self.pub = self.create_publisher(PoseStamped, "grasp_pose", 10)
        self.create_timer(1.0 / rate, self.tick)

    def on_image(self, msg):
        self.latest = msg                       # keep only the newest frame

    def tick(self):
        msg, self.latest = self.latest, None
        if msg is None:
            return
        age = (self.get_clock().now() - Time.from_msg(msg.header.stamp)).nanoseconds * 1e-9
        if age > self.max_age:
            self.get_logger().warn(f"dropping stale frame, age={age:.3f}s")
            return
        bgr = self.bridge.imgmsg_to_cv2(msg, desired_encoding="bgr8")
        out = self.sess.run([self.out_name], {self.in_name: preprocess(bgr)})[0][0]
        if not np.all(np.isfinite(out)):
            self.get_logger().error("non-finite model output, discarding")
            return
        q = out[3:7]
        n = float(np.linalg.norm(q))
        if n < 1e-6:
            return
        q = q / n
        pose = PoseStamped()
        pose.header = msg.header                # preserve sensor time and frame
        pose.pose.position.x, pose.pose.position.y, pose.pose.position.z = map(float, out[:3])
        (pose.pose.orientation.x, pose.pose.orientation.y,
         pose.pose.orientation.z, pose.pose.orientation.w) = map(float, q)
        self.pub.publish(pose)

def main():
    rclpy.init()
    rclpy.spin(GraspInferenceNode())
    rclpy.shutdown()
```

The output pose is expressed in the camera frame carried in the header. A downstream node applies a `tf2` transform into the robot base frame.

#### 7.4 C++ Inference with ONNX Runtime

```cpp
#include <onnxruntime_cxx_api.h>
#include <array>
#include <vector>

class Detector {
 public:
  explicit Detector(const char* model_path)
      : env_(ORT_LOGGING_LEVEL_WARNING, "robot_ml"),
        session_(nullptr) {
    Ort::SessionOptions so;
    so.SetIntraOpNumThreads(2);
    so.SetGraphOptimizationLevel(GraphOptimizationLevel::ORT_ENABLE_ALL);
    OrtCUDAProviderOptions cuda_opts{};
    so.AppendExecutionProvider_CUDA(cuda_opts);
    session_ = Ort::Session(env_, model_path, so);
  }

  std::vector<float> run(std::vector<float>& chw) {
    std::array<int64_t, 4> shape{1, 3, 224, 224};
    Ort::MemoryInfo mem = Ort::MemoryInfo::CreateCpu(OrtArenaAllocator, OrtMemTypeDefault);
    Ort::Value input = Ort::Value::CreateTensor<float>(
        mem, chw.data(), chw.size(), shape.data(), shape.size());
    const char* in_names[] = {"image"};
    const char* out_names[] = {"grasp"};
    auto out = session_.Run(Ort::RunOptions{nullptr}, in_names, &input, 1, out_names, 1);
    const float* p = out[0].GetTensorData<float>();
    return std::vector<float>(p, p + 7);
  }

 private:
  Ort::Env env_;
  Ort::Session session_;
};
```

For GPU-resident data, ONNX Runtime IO binding (`io_binding`) allows inputs and outputs to remain on the device and avoids repeated host-device copies.

#### 7.5 Threading and Executors

- A blocking inference call inside a subscription callback blocks other callbacks on the same single-threaded executor. Move inference to a timer, a worker thread, or a separate callback group under a multi-threaded executor.
- ONNX Runtime and PyTorch typically release the Python global interpreter lock (GIL) during native compute, but Python pre- and post-processing still contends for it. Move heavy preprocessing to C++ or GPU code when Python becomes the bottleneck.
- Synchronize multi-sensor inputs with `message_filters` (for example, `ApproximateTimeSynchronizer`) or use hardware-synchronized timestamps. Do not pair messages by arrival order.

---

### 8. Real-time Execution and Latency Engineering

#### 8.1 Latency Budget

The end-to-end latency from physical event to actuator command decomposes as:

$$t_{e2e} = t_{capture} + t_{transport} + t_{pre} + t_{infer} + t_{post} + t_{actuate}$$

For a target moving at speed $v$, the lag error is approximately $e \approx v\,t_{e2e}$. A perception loop must also be stable as a queueing system: with arrival rate $\lambda$ and service time $t_{service}$, the utilization is

$$\rho = \lambda\, t_{service}$$

and $\rho < 1$ is required, otherwise queues grow without bound unless frames are dropped.

| Stage | Illustrative budget at 15 Hz (66.7 ms period) |
| --- | --- |
| Capture and driver | 8 ms |
| Transport (DDS) | 3 ms |
| Preprocessing | 4 ms |
| Inference | 12 ms |
| Postprocessing and publish | 3 ms |
| **Total** | **30 ms** |

Values are illustrative. Measure your own system.

#### 8.2 Benchmarking Correctly

```python
import time

def bench(fn, n=300, warmup=30):
    for _ in range(warmup):
        fn()
    ts = []
    for _ in range(n):
        t0 = time.perf_counter()
        fn()                                # include device synchronization if asynchronous
        ts.append((time.perf_counter() - t0) * 1e3)
    ts.sort()
    pick = lambda p: ts[min(len(ts) - 1, int(p * len(ts)))]
    return {"p50_ms": pick(0.50), "p95_ms": pick(0.95),
            "p99_ms": pick(0.99), "max_ms": ts[-1]}
```

For asynchronous GPU frameworks such as PyTorch, call `torch.cuda.synchronize()` before reading the clock, otherwise only kernel launch time is measured.

**Key Points**

- Report tail latency (p99, max) and jitter, not only the mean. Control and tracking quality depend on the tail.
- Measure on the deployment hardware, in the deployment power mode, with the full pipeline running concurrently.

#### 8.3 Reducing Jitter

- Warm up the model and pre-allocate buffers before entering steady state.
- Use fixed shapes and avoid per-frame allocation. Reuse pinned host buffers for transfers.
- Capture CUDA graphs where supported to reduce kernel launch overhead.
- Pin inference threads to isolated CPU cores (for example, `isolcpus` and `taskset`) and give ML processes a distinct core set from the real-time control threads.
- Avoid Python garbage-collection pauses in latency-critical paths (disable or tune collection, or move the path to C++).
- Use `torch.inference_mode()` for PyTorch inference to avoid autograd overhead.
- For reproducibility during testing, use `torch.use_deterministic_algorithms(True)`, fixed seeds, and (for CUDA) the `CUBLAS_WORKSPACE_CONFIG` environment variable as documented. This can reduce speed.

#### 8.4 Asynchronous Inference with Action Chunks

When a policy predicts a chunk of $H$ actions at control period $\Delta t$, inference can overlap execution. The chunk must arrive before the current one is exhausted:

$$H\,\Delta t \ge t_{infer} + t_{transport} + t_{margin}$$

The first actions of the new chunk correspond to times already elapsed while inference ran, so discard the first $k = \lceil t_{lat}/\Delta t \rceil$ actions, where $t_{lat}$ is the observation-to-arrival delay.

```mermaid
sequenceDiagram
    participant S as Sensors
    participant P as Perception Node
    participant L as Policy Node, non-real-time
    participant B as Action Buffer
    participant F as Safety Filter
    participant C as Controller, real-time
    S->>P: Image at camera rate
    P->>L: Latest observation with timestamp
    L->>L: Inference produces action chunk of H steps
    L->>B: Write chunk with source timestamp
    loop Every control period
        C->>B: Read next action
        B->>F: Candidate command
        F->>C: Clamped command or fallback
    end
    Note over L,B: Chunk length times control period must exceed inference latency
```

---

### 9. Policies Inside Controllers and Hybrid Architectures

#### 9.1 Policy as a `ros2_control` Controller

A learned policy that outputs joint targets can run inside a `ros2_control` controller, the ROS 2 framework whose controllers have an `update(time, period)` method called in the real-time control loop. A common structure runs the policy at a lower rate than the joint loop and lets a high-rate position/impedance controller track its targets.

```cpp
controller_interface::return_type PolicyController::update(
    const rclcpp::Time & /*time*/, const rclcpp::Duration & period) {
  accum_ += period.seconds();
  if (accum_ >= policy_dt_) {
    accum_ = 0.0;
    build_observation(obs_);                  // fixed-size, pre-allocated buffer
    run_policy(obs_, action_);                // bounded-time inference, no allocation
    for (size_t i = 0; i < n_joints_; ++i) {
      q_target_[i] = default_q_[i] + action_scale_ * action_[i];
    }
  }
  for (size_t i = 0; i < n_joints_; ++i) {
    command_interfaces_[i].set_value(q_target_[i]);   // tracked by a low-level PD loop
  }
  return controller_interface::return_type::OK;
}
```

Rules for this pattern:

- If inference time can exceed the controller period budget, run inference on a non-real-time thread and exchange data through a lock-free or real-time-safe buffer (for example, `realtime_tools::RealtimeBuffer`).
- Pre-allocate all tensors. Avoid dynamic allocation, locks, logging, and exceptions in the real-time thread.
- Define the **observation specification** (order, units, scaling, history length) and **action specification** as versioned data shared by training and deployment.

```yaml
observation:
  version: 3
  rate_hz: 50
  fields:
    - {name: joint_pos,   dim: 12, unit: rad,   offset: default_q, scale: 1.0}
    - {name: joint_vel,   dim: 12, unit: rad/s, scale: 0.05}
    - {name: base_ang_vel, dim: 3, unit: rad/s, scale: 0.25}
    - {name: last_action, dim: 12, unit: normalized}
action:
  dim: 12
  type: joint_position_offset
  scale: 0.25
  clip: [-1.0, 1.0]
```

The values shown are illustrative.

#### 9.2 Hybrid Architectures

| Pattern | Formulation | Benefit |
| --- | --- | --- |
| Residual policy | $a_t = a_t^{base} + \pi_\theta(s_t)$ with $\lVert\pi_\theta\rVert_\infty \le a_{max}$ | A bounded learned correction on top of a verified baseline |
| Learned perception, classical planning | Network outputs poses or occupancy, a planner and controller act on them | Retains explainable, testable motion generation |
| Learned dynamics with MPC | Neural model $\hat{x}_{k+1} = f_\theta(x_k, u_k)$ used inside a predictive controller | Models effects hard to derive analytically |
| Learned heuristic or sampler | Network biases a sampling-based planner | Faster planning, with the classical planner preserving feasibility checks |
| GPU-accelerated optimization | Parallelized trajectory optimization on a GPU (for example, cuRobo) | Fast motion generation. This is optimization, not a learned model |
| Differentiable filters | Learned noise or measurement models inside a Kalman-style filter | Combines learning with an estimator structure |

---

### 10. Foundation Models and VLA Models

**Vision-language-action (VLA)** models map camera images and a language instruction to robot actions, usually by fine-tuning a large vision-language model. Reference implementations are released in PyTorch or JAX depending on the project.

| Concern | Practice |
| --- | --- |
| Compute | Large models usually need a GPU workstation or server. Embedded deployment requires quantization and smaller variants |
| Placement | Run the large model on a nearby GPU host and the fast low-level loop on the robot |
| Latency | Inference commonly takes tens to hundreds of milliseconds per call depending on model and hardware [Unverified]. Use action chunking and asynchronous execution |
| Interface | Define a stable request/response schema between robot client and model server |
| Weights | Use quantized weights (INT8 or 4-bit through library-specific toolchains) only after task-level evaluation |
| Licensing | Check weight and dataset licenses for commercial use |

**Example request/response schema**

| Field | Direction | Content |
| --- | --- | --- |
| `images` | Client → server | Time-stamped camera frames with camera IDs |
| `state` | Client → server | Joint positions, gripper state, with units |
| `instruction` | Client → server | Natural-language task string |
| `seq_id` | Both | Sequence number for matching and staleness checks |
| `action_chunk` | Server → client | $H \times d$ array of actions with a declared action space |
| `model_version` | Server → client | Identifier for traceability |

**Key Points**

- Treat the model server as an unreliable dependency. The robot must remain safe if responses are late, missing, or malformed.
- Language-conditioned behavior is hard to enumerate and test exhaustively. Constrain the executable action space, workspace, and forces independently of the model.

---

### 11. Safety, Monitoring, and Assurance

#### 11.1 Architecture

Learned components can behave unpredictably under distribution shift. The **simplex architecture** pairs a high-performance unverified controller with a simple verified baseline, with a monitor deciding which command reaches the actuators.

```mermaid
flowchart TD
    OBS["Observations"] --> ML["Learned policy - high performance, unverified"]
    OBS --> BL["Baseline controller - simple, verified"]
    OBS --> MON["Runtime monitor - OOD, limits, watchdog"]
    ML --> SW{"Decision logic"}
    BL --> SW
    MON --> SW
    SW -->|monitor healthy| CMD["Command to filter"]
    SW -->|monitor flags fault| BCMD["Baseline command"]
    CMD --> SF["Safety filter - clamps, barrier constraints"]
    BCMD --> SF
    SF --> ACT["Actuators via controller"]
    SAFE["Certified safety controller - independent channel"] --> ACT
```

#### 11.2 Safety Filter

A basic kinematic filter clamps velocity and keeps targets inside joint limits:

```python
import numpy as np

def safety_filter(q, dq_cmd, q_min, q_max, dq_max, dt):
    dq = np.clip(dq_cmd, -dq_max, dq_max)
    q_next = np.clip(q + dq * dt, q_min, q_max)
    return (q_next - q) / dt
```

A more general formulation uses a **control barrier function** $h(x)$ (with $h \ge 0$ in the safe set) and solves a small optimization that minimally modifies the learned command $u_{ml}$:

$$u^* = \arg\min_u \tfrac{1}{2}\lVert u - u_{ml}\rVert^2 \quad \text{s.t.} \quad L_f h(x) + L_g h(x)\,u + \alpha\,h(x) \ge 0$$

Its guarantees hold only to the extent that the model $f, g$ and state estimate are accurate.

#### 11.3 Out-of-distribution Monitoring

The Mahalanobis distance of a feature vector $f$ from the training feature distribution (mean $\mu$, covariance $\Sigma$) is:

$$d_M(f) = \sqrt{(f-\mu)^\top \Sigma^{-1} (f-\mu)}$$

```python
import numpy as np

class MahalanobisMonitor:
    def __init__(self, train_feats, percentile=99.5):
        self.mu = train_feats.mean(0)
        cov = np.cov(train_feats, rowvar=False) + 1e-6 * np.eye(train_feats.shape[1])
        self.prec = np.linalg.inv(cov)
        self.thresh = np.percentile([self.score(f) for f in train_feats], percentile)

    def score(self, f):
        d = f - self.mu
        return float(np.sqrt(d @ self.prec @ d))

    def is_ood(self, f):
        return self.score(f) > self.thresh
```

| Monitoring technique | What it detects |
| --- | --- |
| Feature-space distance (above) | Inputs unlike the training data |
| Ensemble disagreement | Epistemic uncertainty |
| Conformal prediction | Calibrated prediction sets with a coverage target $P(y \in C(x)) \ge 1-\alpha$ under exchangeability assumptions |
| Output sanity checks | NaN/Inf, out-of-range values, rate-of-change violations |
| Timing watchdogs | Stale inputs, missed deadlines, dropped communication |
| Task monitors | No progress, repeated failures, force or torque anomalies |

#### 11.4 Standards and Regulation Context

- Robot safety standards (ISO 10218 for industrial robots, ISO 13482 for personal care robots, ISO 3691-4 for driverless industrial trucks) require safety functions to be implemented and validated independent of non-deterministic software.
- Functional-safety standards were written primarily for deterministic software. ISO/IEC TR 5469 addresses functional safety and AI systems at a technical-report level, and sector-specific guidance exists (for example ISO/PAS 8800 for road vehicles).
- The EU Machinery Regulation (EU) 2023/1230 is scheduled to apply from January 2027 and contains provisions relevant to machinery with self-evolving behavior [Unverified for your product's applicability]. Confirm obligations with a qualified compliance specialist.

**Key Points**

- Keep ML outside safety-rated functions unless a specific, validated assurance argument exists for the application.
- Define fallback behavior (hold, controlled stop, retract, handover to human) for each monitor failure.
- The risk assessment covers the whole system, including model versions, data pipelines, and update mechanisms.

---

### 12. Data, Versioning, and MLOps

#### 12.1 Dataset Formats

| Format | Typical use | Notes |
| --- | --- | --- |
| rosbag2 (MCAP or SQLite storage) | Raw sensor and message recordings | Replayable into ROS 2 pipelines |
| HDF5 | Demonstration datasets (for example robomimic) | Simple, single-file episodes |
| Zarr | Chunked arrays (used by several diffusion-policy codebases) | Efficient partial reads |
| RLDS / TFDS | Large multi-robot datasets (for example Open X-Embodiment) | TensorFlow-datasets-based |
| LeRobotDataset | Parquet tables plus video files with Hugging Face Hub hosting | Format details change between releases [Unverified for your version] |

#### 12.2 Provenance Manifest

Ship a manifest with every deployed model so any behavior can be traced to its inputs.

```json
{
  "model_id": "grasp_net",
  "version": "2.3.1",
  "git_commit": "<commit-hash>",
  "dataset": {"name": "bin_picking_v7", "sha256": "<digest>"},
  "framework": {"train": "pytorch", "export": "onnx", "opset": 17},
  "runtime": {"engine": "tensorrt", "precision": "fp16", "target": "jetson-agx-orin"},
  "io": {
    "input":  {"name": "image", "shape": [1, 3, 224, 224], "dtype": "float32",
               "normalization": {"mean": [0.485, 0.456, 0.406], "std": [0.229, 0.224, 0.225]}},
    "output": {"name": "grasp", "shape": [1, 7], "frame": "camera_optical", "units": "m, quaternion xyzw"}
  },
  "metrics": {"grasp_success_sim": 0.94, "pose_err_mm_p95": 4.1},
  "latency_ms": {"p50": 11.8, "p99": 14.9},
  "checksums": {"onnx": "<digest>", "engine": "<digest>"}
}
```

Numbers shown are illustrative placeholders.

#### 12.3 Pipeline Practices

- Version code (Git), data (DVC, object-store versioning, or dataset hashes), and models (a registry such as MLflow or a container/artifact registry).
- Track experiments (TensorBoard, MLflow, Weights & Biases) with hyperparameters, seeds, and library versions.
- Pin dependencies with lock files. Match CUDA, cuDNN, TensorRT, and driver versions to the device image (for example, a specific JetPack release on Jetson).
- Containerize inference. On x86 hosts, use the NVIDIA Container Toolkit (`docker run --gpus all ...`). On Jetson, use `--runtime nvidia` with images matching the installed JetPack.
- Match the ROS 2 distribution to the OS release (for example Humble on Ubuntu 22.04, Jazzy on Ubuntu 24.04).
- Roll out updates in stages: offline replay, **shadow mode** (model runs but does not command), canary robots, then fleet. Keep rollback artifacts available.
- Log inputs, outputs, confidences, monitor states, and latencies (subject to privacy and storage policy) to feed the next training iteration.

---

### 13. Testing and Validation

| Level | Test | Pass criterion |
| --- | --- | --- |
| Unit | Preprocessing, coordinate transforms, unit conversions | Exact or tolerance match to reference |
| Model parity | Training framework vs deployed runtime on a fixed input set | Max difference below tolerance |
| Golden outputs | Fixed inputs yield stored outputs per model version | No unexplained drift |
| Accuracy | Task metrics on held-out and edge-case sets | Meets threshold per slice (lighting, objects, clutter) |
| Timing | p50, p99, and max latency under full system load | Within budget |
| Replay | rosbag2 replay through the full node graph | Deterministic outputs, no crashes |
| Simulation | Closed-loop scenarios, randomized conditions | Success rate with confidence interval |
| Fault injection | Dropped frames, delayed messages, NaN outputs, camera occlusion | Safe fallback triggered |
| Hardware | Reduced-speed trials, then full-speed trials after safety validation | Meets acceptance criteria |

Success rates from a small number of trials have wide uncertainty. The Wilson score interval for $k$ successes in $n$ trials with normal quantile $z$ (1.96 for 95%) is:

$$\frac{\hat{p} + \dfrac{z^2}{2n} \pm z\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n} + \dfrac{z^2}{4n^2}}}{1 + \dfrac{z^2}{n}}, \qquad \hat{p} = \frac{k}{n}$$

**Example**

```python
import math

def wilson(k, n, z=1.96):
    p = k / n
    d = 1 + z * z / n
    c = p + z * z / (2 * n)
    m = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return (c - m) / d, (c + m) / d

lo, hi = wilson(18, 20)
print(f"18/20 successes -> 95% CI [{lo:.3f}, {hi:.3f}]")
```

**Output**



```
18/20 successes -> 95% CI [0.699, 0.972]
```

An observed 90% success rate over 20 trials is statistically compatible with a true rate anywhere from about 70% to 97%. Plan trial counts accordingly when comparing policies.

---

### 14. Selection Criteria

#### 14.1 Scenario-based Starting Points

| Scenario | Train | Interchange | Runtime |
| --- | --- | --- | --- |
| 30+ Hz perception on NVIDIA Jetson | PyTorch | ONNX | TensorRT, directly or through ONNX Runtime/Isaac ROS |
| Perception on an Intel industrial PC | PyTorch | ONNX | OpenVINO or ONNX Runtime with OpenVINO EP |
| Mixed fleet with different accelerators | PyTorch | ONNX | ONNX Runtime with per-device execution providers |
| ARM CPU only | PyTorch or TensorFlow | ONNX or `.tflite` | ONNX Runtime, LiteRT with XNNPACK, NCNN |
| Microcontroller sensing | TensorFlow/Keras or PyTorch | `.tflite` or ExecuTorch | LiteRT for Microcontrollers or ExecuTorch micro |
| Massively parallel RL | PyTorch or JAX | N/A during training | GPU simulator (Isaac Lab, MJX) |
| Manipulation imitation learning prototype | PyTorch (LeRobot, robomimic) | Direct PyTorch or ONNX | Python node on a GPU workstation |
| Large VLA model | PyTorch or JAX | Native | Remote GPU server with robot-side client |
| Policy inside a real-time controller | PyTorch or JAX | ONNX or exported program | libtorch, ONNX Runtime C++, or TensorRT C++ with pre-allocated buffers |

#### 14.2 Weighted Evaluation

With criterion weights $w_i$ and scores $s_{ij}$ for option $j$:

$$S_j = \sum_i w_i\, s_{ij}, \qquad \sum_i w_i = 1$$

| Criterion | Questions |
| --- | --- |
| Hardware fit | Are the target operators and precisions supported and fast on the device? |
| Latency determinism | What is the tail latency and how stable is it? |
| Toolchain maturity | Are drivers, containers, and documentation stable for your OS and device? |
| Ecosystem | Are maintained ROS 2 packages, reference models, and community support available? |
| Portability | How hard is it to move to different hardware? |
| Licensing | Are code, weights, and datasets permitted for your use? |
| Safety and assurance | Can the pipeline be made deterministic, traceable, and monitorable? |
| Team skills | Does the team know the framework and debugging tools? |
| Lifecycle | Is there long-term support for the product's lifetime? |

---

### 15. Common Pitfalls and Troubleshooting

| Symptom | Likely causes | Remedy |
| --- | --- | --- |
| Model works in training, fails on robot | Preprocessing mismatch (RGB vs BGR, resize method, normalization, channel order) | Share one preprocessing implementation. Add golden-output tests |
| Detections shifted or scaled incorrectly | Wrong image resolution, letterboxing not undone, camera intrinsics mismatch | Test with annotated reference images. Verify coordinate mapping |
| Policy jitters or diverges | Observation scaling, history length, control rate, or latency differs from training | Compare logged observation statistics with training statistics. Add latency randomization |
| Latency spikes | First-call initialization, dynamic shapes, GC pauses, GPU contention, thermal throttling, CPU frequency scaling | Warm up, fix shapes, isolate cores, monitor clocks and thermals |
| Latency grows over time | Unbounded queues, large QoS depth | Use depth-1 best-effort queues for sensor streams. Drop stale frames |
| ONNX export fails or outputs differ | Unsupported operator, opset mismatch, dynamic control flow | Raise opset, rewrite operators, simplify graph, run parity tests |
| TensorRT engine fails to load | Engine built on different GPU or TensorRT version | Rebuild on target. Key caches by device and version |
| GPU provider silently unused | Missing CUDA/cuDNN libraries or wrong package variant | Print available and active providers at startup |
| INT8 accuracy collapse | Poor calibration data, sensitive layers | Recalibrate with representative data, keep sensitive layers in FP16, or use QAT |
| NaN outputs | Overflow in FP16, invalid inputs, uninitialized buffers | Check input validity, use FP32 for affected layers, add output checks |
| Camera and detection timestamps misaligned | Using receipt time instead of sensor time | Propagate `header.stamp` and use time-aware synchronization |
| Real-time controller overruns | Inference or allocation inside the control loop | Move inference off the real-time thread. Pre-allocate memory |
| Non-reproducible results | Non-deterministic kernels, unseeded RNG, library version drift | Seed, pin versions, use deterministic mode for tests |
| Security concern with downloaded models | Pickle deserialization, unverified weights | Use safetensors or `weights_only` loading. Verify checksums and sources |

---

### 16. Worked Example: Learned Grasp Detection Cell

**Scenario.** A bin-picking cell uses an RGB-D camera, an embedded GPU compute module, ROS 2, a motion planner, and a vendor robot controller. A learned grasp detector proposes grasp poses. Classical planning, collision checking, and the controller's certified safety functions handle motion.

**Design decisions**

1. **Training.** Collect and label images with PyTorch tooling, train on a workstation GPU, evaluate on held-out lighting and clutter slices.
2. **Export and optimization.** Export to ONNX (opset 17), run the parity test, build an FP16 TensorRT engine on the target module, and record a provenance manifest.
3. **Runtime.** An inference node uses a depth-1 best-effort image queue, a fixed-rate timer, stale-frame rejection, finite-output checks, and warm-up.
4. **Interface.** The node publishes `PoseStamped` with the sensor timestamp and camera frame. A transform node maps poses into the robot base frame.
5. **Validation before motion.** A deterministic checker rejects grasps outside the workspace, below the table plane, or colliding with the scene. The planner generates the trajectory.
6. **Safety.** The robot's certified safety configuration (speed limits, protective stops, collaborative modes if applicable) remains independent of the ML node.
7. **Fallback.** If the monitor flags stale data, OOD inputs, or repeated failed grasps, the cell pauses the learned pipeline and reports to the operator.

**Launch configuration**

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(package="grasp_perception", executable="grasp_inference",
             name="grasp_inference", output="screen",
             parameters=[{"model_path": "/models/grasp_net/2.3.1/grasp.onnx",
                          "rate_hz": 15.0,
                          "max_age_s": 0.15}]),
    ])
```

**Validation plan**

| Stage | Method | Gate |
| --- | --- | --- |
| Offline | Detection and pose error on held-out set, per slice | Meets pose-error and recall thresholds |
| Parity | PyTorch vs deployed engine on fixed inputs | Within tolerance |
| Timing | 1-hour soak test with full graph and thermal load | p99 latency within budget, no queue growth |
| Replay | rosbag2 replay of recorded cell data | Deterministic outputs |
| Shadow | Model runs live without commanding the robot | Agreement with operator or baseline |
| Reduced-speed trial | Hardware trials in reduced-speed mode | No safety violations |
| Acceptance | Full-speed trials after safety validation | Success rate and cycle time with confidence interval |

**Conclusion**

Machine learning frameworks enter a robotics stack in three roles: training, optimization and inference, and robot-learning tooling. A sound architecture treats these as separate concerns connected by explicit interfaces. Train in the framework best suited to research velocity, export to a portable format, optimize for the specific accelerator, and verify numerical parity and latency before deployment. Integrate through the middleware with attention to timestamps, QoS, and executor behavior. Keep learned components behind deterministic safety filters, monitors, and fallbacks, and keep certified safety functions independent. Treat observation and action specifications, normalization statistics, model manifests, and test suites as first-class artifacts, since most field failures originate in interface mismatches and unmonitored distribution shift.

---

**Related Topics**

- ONNX operator sets, graph optimization, and custom operators
- TensorRT calibration, layer profiling, and plugin development
- ROS 2 type adaptation, zero-copy transport, and real-time executors
- `ros2_control` controller development and real-time-safe programming
- Simulation-to-real transfer, system identification, and domain randomization
- Diffusion policies, ACT, and VLA fine-tuning and serving
- Runtime verification, control barrier functions, and shielded learning
- Functional safety and assurance for AI systems (ISO/IEC TR 5469 and sector guidance)
- Fleet MLOps: model registries, OTA updates, and shadow deployment
- Edge accelerators, quantization toolchains, and model compression

**Next Steps**

- Export one existing model to ONNX and write a parity test and a golden-output test for it.
- Build an optimized engine on the target device and benchmark p50, p99, and max latency under full system load.
- Implement the latest-frame inference node pattern with stale-frame rejection and output sanity checks.
- Define a versioned observation/action specification and provenance manifest for one policy.
- Add a safety filter and an OOD monitor with explicit fallback behavior, then test them with fault injection.