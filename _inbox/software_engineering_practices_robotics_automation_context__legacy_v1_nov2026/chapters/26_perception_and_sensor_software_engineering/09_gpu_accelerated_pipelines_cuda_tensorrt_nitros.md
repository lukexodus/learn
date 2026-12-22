## GPU Accelerated Pipelines (CUDA, TensorRT, NITROS)


A GPU accelerated perception pipeline moves the heavy per-pixel and per-tensor stages of a robot's vision stack (format conversion, rectification, resizing, neural network inference, decoding) onto a GPU, and keeps the data on the device between stages. Three layers cooperate: **CUDA** is the programming model and runtime for writing kernels and managing device memory, streams, and graphs. **TensorRT** is NVIDIA's inference optimizer and runtime that compiles a trained network into a hardware-specific engine. **NITROS** (NVIDIA Isaac Transport for ROS) is the ROS 2 transport layer that lets accelerated nodes pass device-resident data to one another without copying it back to host memory.

### Scope and Role in Robotic Perception

**Key Points**

- GPUs gain performance from massive data parallelism, but a pipeline is only as fast as its slowest stage, including the copies, synchronizations, and serialization between kernels.
- Typical targets: multi-camera preprocessing, stereo and depth networks, object detection and segmentation, visual SLAM front ends, point cloud processing, and AprilTag or fiducial detection.
- Embedded platforms (Jetson-class modules) share one DRAM between CPU and GPU, so copy costs differ from a discrete GPU over PCIe; the same code can behave differently on each.
- The main engineering levers are: fuse small kernels, keep tensors on the device, overlap transfers with compute using streams, choose reduced precision (FP16/INT8) after measuring accuracy, avoid host synchronization in the hot path, and measure with GPU-side timers.
- A pipeline's throughput is limited by its busiest resource, while its latency is the sum of its stage times. Pipelining across streams raises throughput but does not shorten the latency of a single frame.
- Amdahl's law bounds the gain from accelerating one stage. If a fraction $p$ of the frame time is accelerated by factor $s$, overall speedup is:

$$S = \frac{1}{(1 - p) + p/s}$$

- A kernel's attainable performance under the roofline model is bounded by compute peak and memory bandwidth, where $I$ is arithmetic intensity (operations per byte moved):

$$P = \min\left(P_{peak},\; I \cdot B_{mem}\right)$$

Most image preprocessing kernels have low $I$ and are memory-bound, which is why fusing them (fewer passes over memory) helps more than faster arithmetic.

### Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img">
<title>GPU Pipeline Stages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="260" fill="#f8fafc" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">GPU Pipeline Stages (svg_diagram)</text>
<rect x="15" y="50" width="120" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Capture</text>
<text x="75" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">camera driver</text>
<rect x="165" y="50" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Upload</text>
<text x="225" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">pinned / zero-copy</text>
<rect x="315" y="50" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Preprocess</text>
<text x="375" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">CUDA kernels</text>
<rect x="465" y="50" width="120" height="70" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="525" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Inference</text>
<text x="525" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">TensorRT engine</text>
<rect x="615" y="50" width="120" height="70" rx="8" fill="#ffedd5" stroke="#c2410c" />
<text x="675" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Postprocess</text>
<text x="675" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">decode / reduce</text>
<rect x="765" y="50" width="120" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="825" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Publish</text>
<text x="825" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">NITROS / ROS 2</text>
<line x1="135" y1="85" x2="163" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#gpuarrow)" />
<line x1="285" y1="85" x2="313" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#gpuarrow)" />
<line x1="435" y1="85" x2="463" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#gpuarrow)" />
<line x1="585" y1="85" x2="613" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#gpuarrow)" />
<line x1="735" y1="85" x2="763" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#gpuarrow)" />

<text x="75" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">host memory</text>

<text x="225" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">host to device</text>

<text x="375" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">device memory</text>

<text x="525" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">device memory</text>

<text x="675" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">device to host (small)</text>

<text x="825" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">consumers</text>

<rect x="15" y="170" width="870" height="70" rx="8" fill="#f1f5f9" stroke="#64748b" stroke-dasharray="6 4" />
<text x="450" y="195" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Cross-cutting concerns</text>
<text x="450" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">CUDA streams • NVTX ranges • engine cache • power mode • numerical parity tests • diagnostics</text>
</svg>

```mermaid
flowchart TD
    A["Perception model to deploy"] --> B{"Operators supported by TensorRT?"}
    B -- "Yes" --> C["Export ONNX and build TensorRT engine on target"]
    B -- "No" --> D["Custom plugin, Triton, or ONNX Runtime backend"]
    C --> E{"FP16 accuracy acceptable?"}
    E -- "Yes" --> F["Ship FP16 engine"]
    E -- "No" --> G["Keep FP32 or use mixed precision for sensitive layers"]
    F --> H{"INT8 needed for latency or power?"}
    H -- "Yes" --> I["Calibrate on representative data and re-validate accuracy"]
    H -- "No" --> J["Integrate into the ROS 2 graph"]
    I --> J
    G --> J
    D --> J
    J --> K{"Neighbor nodes NITROS-capable?"}
    K -- "Yes" --> L["Zero-copy NITROS graph in one container"]
    K -- "No" --> M["Managed NITROS publisher or convert at the boundary"]
    L --> N["Profile with Nsight Systems and tune"]
    M --> N
```

### CUDA Fundamentals

#### Execution Model

A CUDA kernel is launched as a **grid** of **thread blocks**; each block contains threads that run in groups of 32 called **warps**. Blocks are scheduled onto streaming multiprocessors (SMs). Threads within a block can cooperate through shared memory and barriers; blocks are independent of each other. For $N$ work items and block size $b$, the grid size is $\lceil N/b \rceil$.

| Memory | Scope | Speed and use |
| --- | --- | --- |
| Registers | Per thread | Fastest; spills go to slow local memory |
| Shared memory | Per block | On-chip, programmer-managed; tiling and reductions |
| L1 / L2 cache | SM / device | Hardware-managed |
| Constant memory | Device-wide, read-only | Cached broadcast; small parameter tables (means, scales, kernels) |
| Global memory | Device-wide | Large, high latency; accesses should be **coalesced** (adjacent threads touch adjacent addresses) |
| Pinned (page-locked) host memory | Host | Enables asynchronous, faster host-device transfers |
| Managed (unified) memory | Host and device | Simplifies code; migration cost can surprise latency-sensitive paths |

On a discrete GPU, transfers cross PCIe, so a 1080p RGB frame (6.22 MB) at an assumed practical 12 GB/s costs about $6.22\ \text{MB}/12\ \text{GB/s} \approx 0.52$ ms each way (illustrative; real bandwidth varies by platform). On unified-memory SoCs, mapped (zero-copy) allocations can avoid explicit copies, although cache coherency behavior is platform-specific.

#### Error Handling Helper

CUDA errors can be **sticky** (a faulting kernel leaves the context unusable), and kernel launches are asynchronous, so errors may surface at a later call.

```cpp
#include <cstdio>
#include <cstdlib>
#include <cuda_runtime.h>

#define CUDA_CHECK(expr)                                                              \
    do {                                                                              \
        cudaError_t err__ = (expr);                                                   \
        if (err__ != cudaSuccess) {                                                   \
            std::fprintf(stderr, "CUDA error '%s' at %s:%d\n",                        \
                         cudaGetErrorString(err__), __FILE__, __LINE__);              \
            std::abort();                                                             \
        }                                                                             \
    } while (0)
```

After every kernel launch, call `CUDA_CHECK(cudaGetLastError())` to catch launch-configuration errors; use `cudaStreamSynchronize` or events (not in the hot path) to surface execution errors during debugging.

#### A Fused Preprocessing Kernel

Camera frames arrive as 8-bit BGR in HWC layout; most networks expect RGB, normalized float32, in CHW layout, at a fixed resolution. Doing resize, channel swap, scaling, normalization, and transpose in one kernel reads the source once and writes the output once.

**Example**

```cpp
// preprocess.cu
#include <cstdint>
#include <cuda_runtime.h>

__constant__ float c_mean[3];       // RGB order
__constant__ float c_inv_std[3];    // 1 / stddev, RGB order

__global__ void preprocess_bgr_to_chw(const uint8_t* __restrict__ src, int src_w, int src_h, int src_pitch,
                                      float* __restrict__ dst, int dst_w, int dst_h)
{
    const int x = blockIdx.x * blockDim.x + threadIdx.x;
    const int y = blockIdx.y * blockDim.y + threadIdx.y;
    if (x >= dst_w || y >= dst_h) return;

    // Bilinear sampling with half-pixel centers
    const float sx = (x + 0.5f) * src_w / dst_w - 0.5f;
    const float sy = (y + 0.5f) * src_h / dst_h - 0.5f;
    int x0 = (int)floorf(sx), y0 = (int)floorf(sy);
    const float fx = sx - x0, fy = sy - y0;
    int x1 = min(x0 + 1, src_w - 1), y1 = min(y0 + 1, src_h - 1);
    x0 = max(x0, 0);
    y0 = max(y0, 0);

    const uint8_t* p00 = src + (size_t)y0 * src_pitch + (size_t)x0 * 3;
    const uint8_t* p01 = src + (size_t)y0 * src_pitch + (size_t)x1 * 3;
    const uint8_t* p10 = src + (size_t)y1 * src_pitch + (size_t)x0 * 3;
    const uint8_t* p11 = src + (size_t)y1 * src_pitch + (size_t)x1 * 3;

    const size_t plane = (size_t)dst_w * dst_h;
#pragma unroll
    for (int c = 0; c < 3; ++c) {                           // c indexes B, G, R in the source
        const float v = (1.f - fy) * ((1.f - fx) * p00[c] + fx * p01[c])
                      +        fy  * ((1.f - fx) * p10[c] + fx * p11[c]);
        const int rgb = 2 - c;                              // write R, G, B planes
        dst[rgb * plane + (size_t)y * dst_w + x] = (v * (1.f / 255.f) - c_mean[rgb]) * c_inv_std[rgb];
    }
}

void init_preprocess_constants()
{
    const float mean[3]    = {0.485f, 0.456f, 0.406f};
    const float inv_std[3] = {1.f / 0.229f, 1.f / 0.224f, 1.f / 0.225f};
    cudaMemcpyToSymbol(c_mean, mean, sizeof(mean));
    cudaMemcpyToSymbol(c_inv_std, inv_std, sizeof(inv_std));
}

void launch_preprocess(const uint8_t* d_src, int src_w, int src_h, int src_pitch_bytes,
                       float* d_dst, int dst_w, int dst_h, cudaStream_t stream)
{
    dim3 block(32, 8);
    dim3 grid((dst_w + block.x - 1) / block.x, (dst_h + block.y - 1) / block.y);
    preprocess_bgr_to_chw\<\<<grid, block, 0, stream\>\>>(d_src, src_w, src_h, src_pitch_bytes, d_dst, dst_w, dst_h);
}
```

Blocks of 32 threads wide let each warp read contiguous source and write contiguous output rows, which helps coalescing on the output planes. The normalization constants live in constant memory because every thread reads the same few values.

#### Streams, Events, and Pinned Memory

A **stream** is an ordered queue of device work; operations in different streams may overlap. **Events** record points in a stream and provide GPU-side timestamps. Asynchronous host-device copies overlap with kernels only when the host buffer is pinned; with pageable memory the runtime stages the copy and the call can behave synchronously.

```cpp
constexpr int kSlots = 2;                     // double buffering
cudaStream_t streams[kSlots];
uint8_t *h_in[kSlots], *d_in[kSlots];
float   *d_tensor[kSlots];
const size_t in_bytes = (size_t)1920 * 1080 * 3, tensor_bytes = (size_t)3 * 640 * 640 * sizeof(float);

for (int s = 0; s < kSlots; ++s) {
    CUDA_CHECK(cudaStreamCreateWithFlags(&streams[s], cudaStreamNonBlocking));
    CUDA_CHECK(cudaMallocHost(&h_in[s], in_bytes));              // pinned
    CUDA_CHECK(cudaMalloc(&d_in[s], in_bytes));
    CUDA_CHECK(cudaMalloc(&d_tensor[s], tensor_bytes));
}

for (long k = 0; k < num_frames; ++k) {
    const int s = k % kSlots;
    CUDA_CHECK(cudaStreamSynchronize(streams[s]));               // wait until this slot's previous frame is done
    std::memcpy(h_in[s], next_frame(), in_bytes);
    CUDA_CHECK(cudaMemcpyAsync(d_in[s], h_in[s], in_bytes, cudaMemcpyHostToDevice, streams[s]));
    launch_preprocess(d_in[s], 1920, 1080, 1920 * 3, d_tensor[s], 640, 640, streams[s]);
    CUDA_CHECK(cudaGetLastError());
    // enqueue inference for this slot on streams[s] (one execution context per slot), then the output copy
}
```

Use non-blocking streams: the legacy default stream implicitly synchronizes with other blocking streams, which silently serializes the pipeline. Avoid `cudaMalloc`/`cudaFree` in the steady-state loop, because they can synchronize the device; allocate once and reuse.

**GPU-side timing**

```cpp
cudaEvent_t t0, t1;
CUDA_CHECK(cudaEventCreate(&t0));
CUDA_CHECK(cudaEventCreate(&t1));
CUDA_CHECK(cudaEventRecord(t0, stream));
/* ... enqueue work ... */
CUDA_CHECK(cudaEventRecord(t1, stream));
CUDA_CHECK(cudaEventSynchronize(t1));
float ms = 0.f;
CUDA_CHECK(cudaEventElapsedTime(&ms, t0, t1));
```

Wall-clock timers around asynchronous launches measure only launch overhead, not execution.

#### CUDA Graphs

Each kernel launch and API call has host-side overhead (typically a few microseconds, varying by platform [Unverified: measure on the target]). A **CUDA graph** records a fixed sequence of operations once and replays it with a single launch, which helps pipelines made of many small kernels. Graphs require fixed shapes and fixed buffer addresses.

```cpp
cudaGraph_t graph;
cudaGraphExec_t exec;

CUDA_CHECK(cudaStreamBeginCapture(stream, cudaStreamCaptureModeGlobal));
launch_preprocess(d_in, 1920, 1080, 1920 * 3, d_tensor, 640, 640, stream);
context->enqueueV3(stream);                                   // TensorRT work can be captured
CUDA_CHECK(cudaStreamEndCapture(stream, &graph));
CUDA_CHECK(cudaGraphInstantiate(&exec, graph, 0));            // CUDA 12 signature; older toolkits differ

for (;;) { CUDA_CHECK(cudaGraphLaunch(exec, stream)); /* ... */ }
```

When capturing TensorRT work, run `enqueueV3` once on the stream before capture so lazy initialization completes outside the capture region.

### GPU Libraries and Frameworks

| Library | Domain | Notes |
| --- | --- | --- |
| NPP | Image and signal primitives | NVIDIA Performance Primitives; resize, color conversion, filters |
| CV-CUDA | Vision operators for AI pipelines | Batched, GPU-resident preprocessing and postprocessing operators |
| VPI | Vision Programming Interface | Algorithms across CPU, GPU, and Jetson accelerators |
| OpenCV `cv2.cuda` / `UMat` | General computer vision | The CUDA modules need a source build with CUDA enabled; the standard pip wheels omit them |
| Thrust / CUB | Parallel algorithms | Sort, scan, reduce for custom point cloud and tensor code |
| cuDNN / cuBLAS | Deep learning primitives | Used internally by frameworks and TensorRT |
| TensorRT | Inference optimization | Covered in the next section |
| Triton Inference Server | Model serving | Multiple backends; useful when TensorRT lacks support for a model |
| DeepStream | GStreamer-based video analytics | Hardware decode, batching, tracking |
| CuPy / PyTorch | Python GPU arrays | Convenient for prototyping and glue code |

### TensorRT

TensorRT takes a trained network (typically exported as ONNX), applies graph optimizations (layer and tensor fusion, constant folding, precision selection, kernel auto-tuning for the target GPU), and produces a serialized **engine** (plan). At run time, a lightweight runtime deserializes the engine and executes it on a CUDA stream.

#### Build Workflow

```bash
# Build an FP16 engine with a dynamic batch profile
trtexec --onnx=model.onnx --saveEngine=model_fp16.plan --fp16 \
        --minShapes=images:1x3x640x640 \
        --optShapes=images:4x3x640x640 \
        --maxShapes=images:8x3x640x640 \
        --memPoolSize=workspace:2048

# Benchmark an existing engine with per-layer timing and CUDA graph replay
trtexec --loadEngine=model_fp16.plan --shapes=images:1x3x640x640 \
        --warmUp=500 --iterations=200 --dumpProfile --separateProfileRun --useCudaGraph
```

Flag spellings and defaults evolve between TensorRT releases; consult `trtexec --help` for the installed version.

**Example**: programmatic build with the Python API (TensorRT 10-style; older releases required an explicit-batch network flag):

```python
import tensorrt as trt

logger = trt.Logger(trt.Logger.INFO)


def build_engine(onnx_path: str, plan_path: str, fp16: bool = True) -> None:
    builder = trt.Builder(logger)
    network = builder.create_network()
    parser = trt.OnnxParser(network, logger)
    with open(onnx_path, "rb") as f:
        if not parser.parse(f.read()):
            for i in range(parser.num_errors):
                print(parser.get_error(i))
            raise RuntimeError("ONNX parse failed")

    config = builder.create_builder_config()
    config.set_memory_pool_limit(trt.MemoryPoolType.WORKSPACE, 2 << 30)
    if fp16 and builder.platform_has_fast_fp16:
        config.set_flag(trt.BuilderFlag.FP16)

    profile = builder.create_optimization_profile()
    profile.set_shape("images", (1, 3, 640, 640), (4, 3, 640, 640), (8, 3, 640, 640))   # min, opt, max
    config.add_optimization_profile(profile)

    serialized = builder.build_serialized_network(network, config)
    if serialized is None:
        raise RuntimeError("engine build failed")
    with open(plan_path, "wb") as f:
        f.write(bytes(serialized))
```

#### Precision: FP16 and INT8

FP16 halves memory traffic and uses tensor cores on supporting GPUs; most vision networks tolerate it, but layers with large dynamic range (some normalization or softmax-adjacent layers) can overflow or lose accuracy, so validate on real data.

INT8 uses symmetric linear quantization with scale $s$ derived from a calibrated range $\alpha$:

$$s = \frac{\alpha}{127}, \qquad q = \operatorname{clip}\!\left(\operatorname{round}\!\left(\frac{x}{s}\right), -127, 127\right), \qquad \hat{x} = s\,q$$

Post-training quantization chooses $\alpha$ per tensor from a calibration set (for example, by entropy minimization); quantization-aware training inserts quantize/dequantize operations during training and generally preserves accuracy better. A calibration set that does not resemble deployment data (lighting, weather, sensor noise) is a leading cause of INT8 accuracy loss.

#### Dynamic Shapes and Optimization Profiles

When input dimensions vary (batch size, resolution), the engine is built with one or more **optimization profiles** specifying minimum, optimal, and maximum shapes. Kernels are tuned for the optimal shape, so performance is best near it. At run time, the actual input shape must be set on the execution context before enqueueing, and must lie inside the active profile. For fixed-camera robots, a static shape is simpler and usually faster.

#### Runtime Inference Wrapper

**Example**: a reusable Python wrapper (TensorRT 10-style tensor-address API) that uses PyTorch only as a convenient device-memory allocator:

```python
# trt_module.py
import tensorrt as trt
import torch

_TRT_TO_TORCH = {
    trt.float32: torch.float32,
    trt.float16: torch.float16,
    trt.int32: torch.int32,
    trt.int8: torch.int8,
    trt.bool: torch.bool,
}


class TrtModule:
    """Executes a serialized TensorRT engine on a caller-supplied CUDA stream."""

    def __init__(self, plan_path: str, device: str = "cuda:0"):
        self.device = torch.device(device)
        torch.cuda.set_device(self.device)
        self._logger = trt.Logger(trt.Logger.WARNING)
        self._runtime = trt.Runtime(self._logger)
        with open(plan_path, "rb") as f:
            self.engine = self._runtime.deserialize_cuda_engine(f.read())
        if self.engine is None:
            raise RuntimeError("Failed to deserialize engine (GPU or TensorRT version mismatch?)")
        self.context = self.engine.create_execution_context()   # not safe for concurrent use across threads

        self.inputs, self.outputs = [], []
        for i in range(self.engine.num_io_tensors):
            name = self.engine.get_tensor_name(i)
            if self.engine.get_tensor_mode(name) == trt.TensorIOMode.INPUT:
                self.inputs.append(name)
            else:
                self.outputs.append(name)
        self._out_cache = {}

    def infer(self, x: torch.Tensor, stream: torch.cuda.Stream | None = None) -> dict:
        stream = stream or torch.cuda.current_stream(self.device)
        x = x.contiguous()
        self.context.set_input_shape(self.inputs[0], tuple(x.shape))
        self.context.set_tensor_address(self.inputs[0], x.data_ptr())

        outs = {}
        for name in self.outputs:
            shape = tuple(self.context.get_tensor_shape(name))      # resolved after the input shape is set
            key = (name, shape)
            if key not in self._out_cache:                          # preallocate once per shape
                dtype = _TRT_TO_TORCH[self.engine.get_tensor_dtype(name)]
                self._out_cache[key] = torch.empty(shape, dtype=dtype, device=self.device)
            buf = self._out_cache[key]
            self.context.set_tensor_address(name, buf.data_ptr())
            outs[name] = buf

        if not self.context.execute_async_v3(stream.cuda_stream):
            raise RuntimeError("TensorRT execution failed")
        return outs
```

Cached output buffers are reused across calls, so a caller that keeps results beyond the next `infer` must copy them.

**Example**: C++ runtime essentials (TensorRT 10-style):

```cpp
#include <NvInfer.h>
#include <memory>
#include <fstream>
#include <iostream>
#include <vector>

class Logger : public nvinfer1::ILogger {
public:
    void log(Severity s, const char* msg) noexcept override {
        if (s <= Severity::kWARNING) std::cerr << msg << "\n";
    }
} gLogger;

std::vector<char> read_file(const char* path) {
    std::ifstream f(path, std::ios::binary);
    return {std::istreambuf_iterator<char>(f), std::istreambuf_iterator<char>()};
}

auto plan    = read_file("model_fp16.plan");
auto runtime = std::unique_ptr<nvinfer1::IRuntime>(nvinfer1::createInferRuntime(gLogger));
auto engine  = std::unique_ptr<nvinfer1::ICudaEngine>(runtime->deserializeCudaEngine(plan.data(), plan.size()));
auto ctx     = std::unique_ptr<nvinfer1::IExecutionContext>(engine->createExecutionContext());

ctx->setInputShape("images", nvinfer1::Dims4{1, 3, 640, 640});
ctx->setTensorAddress("images", d_input);
ctx->setTensorAddress("output0", d_output);
if (!ctx->enqueueV3(stream)) { /* handle failure */ }
```

An execution context holds intermediate activation memory, so **concurrent inferences on different streams need separate execution contexts** (they can share one engine).

#### Benchmarking

```python
import torch

x = torch.randn(1, 3, 640, 640, device="cuda")
model = TrtModule("model_fp16.plan")

for _ in range(20):                                   # warm-up: lazy initialization, clock ramp-up
    model.infer(x)
torch.cuda.synchronize()

start, end = torch.cuda.Event(enable_timing=True), torch.cuda.Event(enable_timing=True)
start.record()
for _ in range(200):
    model.infer(x)
end.record()
end.synchronize()
print(f"mean latency: {start.elapsed_time(end) / 200:.2f} ms")
```

#### Engine Portability and Management

- A serialized engine is specific to the TensorRT version and generally to the GPU architecture it was built on; deserialization on a different configuration can fail or perform poorly. Newer releases offer hardware-compatibility build options with trade-offs, so check the documentation for the installed version.
- Build engines on the target device (or an identical one) during provisioning, not on a developer laptop, and cache them keyed by model hash, TensorRT version, GPU architecture, precision, and shape profile.
- Engine building can take minutes; never build in the real-time path.
- A timing cache can shorten rebuilds when only part of a model changes.
- Unsupported operators can be covered with custom plugins, or the model can be served through Triton or another backend.
- On Jetson modules with a Deep Learning Accelerator (DLA), layers can be assigned to the DLA with GPU fallback (for example `trtexec --useDLACore=0 --allowGPUFallback`), freeing the GPU for other stages; DLA supports a restricted operator and precision set.

### Pre- and Post-Processing on the GPU

Moving preprocessing to the GPU matters because a CPU-side resize and normalize of a 1080p frame can cost as much as the network itself, and it forces a large host-to-device transfer of float tensors instead of 8-bit pixels (4× smaller).

**Example**: a PyTorch preprocessing path that uploads uint8 pixels via pinned memory and does everything else on the device:

```python
import numpy as np
import torch
import torch.nn.functional as F


class GpuPreprocessor:
    def __init__(self, net_hw=(512, 512), device="cuda:0",
                 mean=(0.485, 0.456, 0.406), std=(0.229, 0.224, 0.225)):
        self.device = torch.device(device)
        self.net_hw = net_hw
        self.mean = torch.tensor(mean, device=self.device).view(1, 3, 1, 1)
        self.std = torch.tensor(std, device=self.device).view(1, 3, 1, 1)
        self._staging = None

    def __call__(self, bgr: np.ndarray, stream: torch.cuda.Stream) -> torch.Tensor:
        if self._staging is None or tuple(self._staging.shape) != bgr.shape:
            self._staging = torch.empty(bgr.shape, dtype=torch.uint8, pin_memory=True)
        self._staging.numpy()[...] = bgr                                   # one host copy into pinned memory
        with torch.cuda.stream(stream):
            gpu = self._staging.to(self.device, non_blocking=True)         # asynchronous because the source is pinned
            x = gpu.permute(2, 0, 1).unsqueeze(0).flip(1).float().div_(255.0)   # HWC BGR -> 1x3xHxW RGB
            x = F.interpolate(x, size=self.net_hw, mode="bilinear", align_corners=False)
            return ((x - self.mean) / self.std).contiguous()
```

Separate PyTorch operations launch several small kernels and write intermediates to memory; a hand-fused kernel (as shown in the CUDA section), CV-CUDA operators, or a captured CUDA graph reduces this overhead.

**Reduce before you download.** Postprocess on the device so that only compact results cross back to host memory. For segmentation logits of shape $(1, C, H, W)$ in float32, an on-device `argmax` produces an $H \times W$ uint8 mask, shrinking the transfer by a factor of $4C$. For detection, run confidence filtering and non-maximum suppression on the GPU and transfer only the surviving boxes.

### NITROS

#### Motivation and Concepts

In a standard ROS 2 graph, each message hop typically serializes data, copies it through the middleware, and deserializes it, and image or tensor data that lives in GPU memory must be copied to host memory to be published. In a pipeline of GPU nodes, those copies dominate. ROS 2 Humble introduced two mechanisms for this problem: type adaptation, which lets a node publish and subscribe in a hardware-friendly in-memory type while remaining compatible with a standard ROS message type, and type negotiation (REP-2009), which lets neighboring nodes advertise the types they support so the best-performing common type is chosen. NITROS is NVIDIA's implementation of these two features, enabling streaming through NVIDIA-accelerated ROS graphs, and it can make zero-copy hardware accelerator transfers possible. [github](https://nvidia-isaac-ros.github.io/concepts/nitros/index.html)

Most Isaac ROS GEMs (the accelerated Isaac ROS nodes) are NITROS-accelerated; such nodes discover one another through type negotiation and then use type adaptation for data transmission automatically at runtime, while the framework stays compatible with legacy nodes that do not support negotiation. Each NITROS type maps one-to-one to a ROS message type, which keeps existing tools, workflows, and codebases usable. [github](https://nvidia-isaac-ros.github.io/concepts/nitros/index.html)[github](https://nvidia-isaac-ros.github.io/v/release-3.2-visualslam/_sources/concepts/nitros/index.rst.txt)

**Key Points**

- Zero-copy applies **between NITROS-capable nodes**; at a boundary with a standard node, data is converted to the ordinary ROS message, so a single non-NITROS node in the middle of a graph can reintroduce copies.
- Because NITROS types correspond to standard ROS types, existing visualization and recording tools continue to work, but attaching them to a NITROS topic can trigger conversion work.
- NITROS performance benefits depend on connected nodes running in the same process (a composable node container) and on GPU-resident data.

#### Package Structure

The NITROS repository is split into packages: `isaac_ros_gxf` holds precompiled GXF extensions used by other Isaac ROS packages, `isaac_ros_nitros` provides the base `NitrosNode` class and core utilities, `isaac_ros_nitros_interfaces` defines the custom interfaces that carry type negotiation between nodes, and the `isaac_ros_nitros_type` folder holds one package per NITROS type together with its adaptation logic to and from the standard ROS type. A separate folder contains a Python NITROS implementation (`isaac_ros_pynitros`). [github](https://nvidia-isaac-ros.github.io/v/release-4.4/repositories_and_packages/isaac_ros_nitros/index.html)[github](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_nitros)

| Concept | Role |
| --- | --- |
| `NitrosNode` | Base class for NITROS-accelerated nodes; wraps an NVIDIA GXF (Graph Execution Framework) graph and handles negotiation and adaptation |
| NITROS type | Device-friendly in-memory representation (for example, NITROS image, tensor list, camera info, and others) paired with a standard ROS message type |
| Type negotiation | Neighbor discovery that selects a compatible NITROS type when both ends support it, otherwise falls back to the standard type |
| Type adaptation | Conversion between the NITROS type and the standard ROS type at boundaries |
| NITROS interfaces | Custom ROS 2 interfaces used for the negotiation exchange |
| Managed NITROS publisher and subscriber | Lets a CUDA-enabled non-NITROS node exchange NITROS-typed data |
| NITROS bridge | Lets graphs on ROS 2 versions without type adaptation and negotiation interoperate with NITROS nodes |

```mermaid
sequenceDiagram
    participant P as Publisher node
    participant N as Negotiation layer
    participant S as Subscriber node
    participant L as Legacy node
    P->>N: Advertise supported types
    S->>N: Advertise supported types
    N-->>P: Selected type is the NITROS type
    N-->>S: Selected type is the NITROS type
    P->>S: Device-resident data without host copy
    P->>L: Standard ROS message after adaptation
```

The diagram shows the general idea; the precise message exchange is an implementation detail that may differ between releases [Inference].

#### Recent NITROS Capabilities

Release notes for the NITROS package mention CUDA support in NITROS, support for CUDA streams in type adaptation, point cloud support for CUDA with NITROS, and NITROS message filters. Treat the exact feature set as release-dependent and consult the documentation of the Isaac ROS version in use. [github](https://nvidia-isaac-ros.github.io/v/release-4.4/repositories_and_packages/isaac_ros_nitros/index.html)

NVIDIA also documents a Managed NITROS Publisher and Subscriber that lets a CUDA-enabled ROS node exchange data with NITROS nodes; at the time of that documentation it supported only the tensor-list message type used to hand tensors to Isaac ROS DNN inference nodes. A NITROS bridge helps developers on ROS 2 versions older than Humble, where type adaptation and negotiation are unavailable. [nvidia](https://developer.nvidia.com/blog/?p=74008)[nvidia](https://developer.nvidia.com/blog/?p=74008)

#### Development Environment

NVIDIA recommends the Isaac ROS CLI to set up the development environment, and its quickstarts, tutorials, and examples assume that CLI-managed environment. Prebuilt packages are distributed per ROS distribution, for example a Debian package named `ros-jazzy-isaac-ros-tensor-rt` (with the distribution name changing per release) after activating the Isaac ROS environment with `isaac-ros activate`. Check the Isaac ROS release notes for supported ROS 2 distributions, JetPack or driver versions, and hardware. [github](https://nvidia-isaac-ros.github.io/v/release-4.4/repositories_and_packages/isaac_ros_nitros/index.html)[github](https://nvidia-isaac-ros.github.io/repositories_and_packages/isaac_ros_dnn_inference/isaac_ros_tensor_rt/index.html)

#### The DNN Inference Graph

A typical Isaac ROS DNN graph uses a DNN encoder node to turn the input image into tensors (including model-specific preprocessing), an inference node, and a DNN decoder node that converts the output tensors into application-usable results. Isaac ROS offers two inference nodes: one using TensorRT, which optimizes models for Jetson and discrete GPUs, and one using Triton Inference Server for newer or bespoke models that TensorRT may not support. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/repositories_and_packages/isaac_ros_dnn_inference/index.html)[github](https://nvidia-isaac-ros.github.io/v/release-5.0/repositories_and_packages/isaac_ros_dnn_inference/index.html)

The TensorRT node exposes parameters including one that forces regeneration of the engine plan from the model file (to be disabled when using a pre-generated plan), one for verbose TensorRT logging, and one that enables FP16 when building the plan. [github](https://nvidia-isaac-ros.github.io/repositories_and_packages/isaac_ros_dnn_inference/isaac_ros_tensor_rt/index.html)

**Example**: composing an encoder and TensorRT node in one container (illustrative; plugin names, topic names, and parameter names differ between Isaac ROS releases [Unverified: confirm against the installed package documentation]). A model-specific decoder node would be added to the same container.

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    encoder = ComposableNode(
        name="dnn_image_encoder",
        package="isaac_ros_dnn_image_encoder",
        plugin="nvidia::isaac_ros::dnn_inference::DnnImageEncoderNode",
        parameters=[{
            "input_image_width": 1920, "input_image_height": 1080,
            "network_image_width": 640, "network_image_height": 640,
            "image_mean": [0.485, 0.456, 0.406],
            "image_stddev": [0.229, 0.224, 0.225],
        }],
        remappings=[("image", "image_rect"), ("encoded_tensor", "tensor_pub")],
    )

    tensor_rt = ComposableNode(
        name="tensor_rt",
        package="isaac_ros_tensor_rt",
        plugin="nvidia::isaac_ros::dnn_inference::TensorRTNode",
        parameters=[{
            "model_file_path": "/models/detector.onnx",
            "engine_file_path": "/models/detector.plan",
            "input_tensor_names": ["input_tensor"],
            "input_binding_names": ["images"],
            "input_tensor_formats": ["nitros_tensor_list_nchw_rgb_f32"],
            "output_tensor_names": ["output_tensor"],
            "output_binding_names": ["output0"],
            "output_tensor_formats": ["nitros_tensor_list_nhwc_rgb_f32"],
            "force_engine_update": False,
        }],
    )

    container = ComposableNodeContainer(
        name="dnn_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[encoder, tensor_rt],
        output="screen",
    )
    return LaunchDescription([container])
```

Running all accelerated nodes in one container keeps data in a single process, which is what makes device-resident hand-off possible.

#### Debugging NITROS Graphs

- Verify that every node in the accelerated path is NITROS-capable and in the same container; one standard node forces conversion.
- Check tensor format strings and layouts (NCHW versus NHWC, RGB versus BGR, float32 versus float16) between encoder, inference, and decoder; mismatches produce wrong outputs rather than errors.
- Inspect the graph with `ros2 node info`, `ros2 topic hz`, and `ros2 topic delay`; compare end-to-end latency with and without recording or visualization tools attached.
- Profile the whole container with Nsight Systems (below) to see whether time is spent in kernels, copies, or synchronization.

### Concurrency and Scheduling

- **Double or triple buffering**: while frame $k$ is in inference, frame $k+1$ uploads and preprocesses on another stream. With a dedicated copy engine, steady-state frame time approaches $\max(t_{copy}, t_{compute})$ rather than their sum.
- **One execution context per concurrent stream**, sharing the engine to save memory.
- **Batching** raises throughput by amortizing launch and weight-read costs, but adds latency while frames accumulate; batch across cameras (frames that arrive together) rather than across time for latency-sensitive loops.
- **Multiple models** (detector, depth, segmentation) compete for the same SMs and memory bandwidth. Stream priorities (`cudaStreamCreateWithPriority`) can favor the critical model, but concurrent execution does not create extra compute.
- **Avoid host synchronization** inside the loop; use events to chain dependent work across streams and synchronize once when results are consumed.
- **Python considerations**: the interpreter lock limits CPU-side concurrency, so keep the per-frame host logic minimal, and let C++ components own the high-rate loop when latency budgets are tight.

Latency is the sum of stage times:

$$L = t_{H2D} + t_{pre} + t_{inf} + t_{post} + t_{D2H} + t_{publish}$$

**Example**: an illustrative (hypothetical) budget for a 30 Hz camera, whose period is 33.3 ms:

| Stage | Budget (ms) |
| --- | --- |
| Upload | 0.5 |
| Preprocess | 0.3 |
| Inference | 8.0 |
| Postprocess | 0.2 |
| Download of compact result | 0.1 |
| Publish and consumer wake-up | 1.0 |
| **Total** | **10.1** |

The remaining margin absorbs scheduling jitter and other nodes sharing the GPU. Budgets must come from measurement on the target hardware.

### Profiling and Performance Engineering

#### Tools

```bash
# System-wide timeline of CUDA activity, NVTX ranges, and OS runtime calls
nsys profile --trace=cuda,nvtx,osrt --sample=none -o pipeline_report python gpu_pipeline.py
nsys stats pipeline_report.nsys-rep

# Live GPU view on a discrete GPU
nvidia-smi dmon -s um

# Jetson-class devices
sudo tegrastats                           # memory, GPU load, temperature, power
sudo nvpmodel -q                          # query power mode (mode numbers differ per module)
sudo jetson_clocks                        # pin clocks high for benchmarking
```

**NVTX ranges** label pipeline stages so they appear on the Nsight Systems timeline:

```python
import torch

torch.cuda.nvtx.range_push("preprocess")
x = preprocessor(frame, stream)
torch.cuda.nvtx.range_pop()

torch.cuda.nvtx.range_push("inference")
out = model.infer(x, stream)
torch.cuda.nvtx.range_pop()
```

Nsight Compute provides per-kernel analysis (memory throughput, occupancy, stall reasons) once the timeline shows which kernel matters, and `trtexec --dumpProfile` reports per-layer time inside an engine.

#### What to Look For

| Symptom on the timeline | Likely cause | Remedy |
| --- | --- | --- |
| Gaps between kernels | Host-side launch overhead or synchronization | Fuse kernels, use CUDA graphs, remove `synchronize` calls |
| Long `cudaMemcpy` bars with pageable memory | Staged synchronous copies | Pinned buffers, `non_blocking=True` |
| Kernels from different streams never overlap | Default-stream synchronization or no free SM resources | Non-blocking streams; check occupancy |
| Inference time varies run to run | Clock changes, thermal throttling, contention | Fixed power mode, thermal management, isolate workloads |
| First frames are slow | Lazy initialization, autotuning, page faults | Warm-up phase before declaring ready |
| High device-to-host time | Downloading large tensors | Reduce on the device first |

On shared-DRAM SoCs, CPU and GPU contend for memory bandwidth, so heavy CPU work (decoding, copying) can slow GPU kernels; measure the full system rather than the GPU in isolation.

### Software Engineering Practices

1. **Treat engines as build artifacts.** Generate them in provisioning or CI-for-hardware, store them with metadata (model hash, TensorRT and CUDA versions, GPU architecture, precision, shape profile), and refuse to load an engine whose metadata does not match.
2. **Pin the stack.** Driver, CUDA toolkit, cuDNN, TensorRT, ROS 2 distribution, and Isaac ROS release must be mutually compatible; use containers and version-locked images.
3. **Test numerical parity.** Compare GPU preprocessing against a CPU reference, and reduced-precision outputs against FP32, using metrics that matter for the task (mean IoU, mAP, pose error) as well as raw tensor tolerances.
4. **Test latency with percentiles**, not averages: record p50, p95, and p99 using CUDA events after warm-up, with clocks fixed, and fail the build on regressions.
5. **Match training-time preprocessing exactly** (color order, normalization constants, resize or letterbox policy, layout); this is the most common source of silent accuracy loss.
6. **Plan for failure.** GPU out-of-memory, driver resets, thermal throttling, and engine load failures should produce diagnostics and a defined degraded mode (for example, a lower-resolution model or a stopped stream with a "perception unavailable" status), not a hung node.
7. **Respect thread-safety.** One execution context per thread or stream; do not share CUDA contexts, streams, or cached output buffers between threads without explicit synchronization.
8. **Instrument continuously.** Export per-stage latency, GPU utilization, memory, temperature, and dropped-frame counts as diagnostics.
9. **Separate logic from hardware.** Wrap the GPU model behind an interface so that CPU-only CI can test pipeline logic with a stub, while GPU runners execute hardware tests.
10. **Validate perception outputs before acting on them.** A fast GPU stage can still produce wrong or low-confidence results; downstream controllers should apply plausibility checks, timeouts, and sensor-health gating.

**Example**: a parity test between a CPU reference and the GPU preprocessor (skipped when no GPU is present; the tolerance allows for 8-bit rounding in the reference):

```python
# test_preprocess_parity.py
import cv2
import numpy as np
import pytest
import torch

from gpu_preprocess import GpuPreprocessor        # the GpuPreprocessor class shown in the preprocessing section

pytestmark = pytest.mark.skipif(not torch.cuda.is_available(), reason="CUDA device required")

MEAN = np.array([0.485, 0.456, 0.406], np.float32)
STD = np.array([0.229, 0.224, 0.225], np.float32)


def cpu_reference(bgr, hw):
    resized = cv2.resize(bgr, (hw[1], hw[0]), interpolation=cv2.INTER_LINEAR)     # uint8, rounded
    rgb = resized[:, :, ::-1].astype(np.float32) / 255.0
    return ((rgb - MEAN) / STD).transpose(2, 0, 1)[None]


def test_gpu_matches_cpu_reference():
    rng = np.random.default_rng(0)
    frame = rng.integers(0, 256, (360, 640, 3), dtype=np.uint8)
    pre = GpuPreprocessor(net_hw=(224, 224))
    stream = torch.cuda.Stream()
    gpu_out = pre(frame, stream)
    stream.synchronize()
    np.testing.assert_allclose(gpu_out.cpu().numpy(), cpu_reference(frame, (224, 224)), atol=0.03)


def test_output_layout_and_dtype():
    pre = GpuPreprocessor(net_hw=(128, 256))
    stream = torch.cuda.Stream()
    out = pre(np.zeros((100, 200, 3), np.uint8), stream)
    stream.synchronize()
    assert tuple(out.shape) == (1, 3, 128, 256) and out.dtype == torch.float32
```

### Complete Example: Segmentation Pipeline with Latency Statistics

The pipeline below uploads a frame through pinned memory, preprocesses on the GPU, runs a TensorRT segmentation engine, reduces the logits to a class mask on the device, and downloads only the mask. It reports GPU-side and wall-clock latency percentiles. It requires `trt_module.py` (the `TrtModule` class from the TensorRT section) and `gpu_preprocess.py` (the `GpuPreprocessor` class from the preprocessing section), and a segmentation engine whose first output has shape $(1, C, H, W)$.

**Example**

```python
# gpu_pipeline.py
import time

import numpy as np
import torch

from gpu_preprocess import GpuPreprocessor
from trt_module import TrtModule


class SegmentationPipeline:
    def __init__(self, plan_path: str, net_hw=(512, 512), device: str = "cuda:0"):
        self.device = torch.device(device)
        self.stream = torch.cuda.Stream(device=self.device)
        self.pre = GpuPreprocessor(net_hw=net_hw, device=device)
        self.model = TrtModule(plan_path, device=device)
        self._t0 = torch.cuda.Event(enable_timing=True)
        self._t1 = torch.cuda.Event(enable_timing=True)

    def run(self, bgr: np.ndarray):
        """Returns (class_mask uint8 at network resolution, gpu_ms)."""
        self._t0.record(self.stream)
        x = self.pre(bgr, self.stream)                                    # upload and preprocess on self.stream
        with torch.cuda.stream(self.stream):
            logits = self.model.infer(x, self.stream)[self.model.outputs[0]]
            mask = logits.argmax(dim=1).to(torch.uint8)                   # reduce on the device
            self._t1.record(self.stream)
            mask_cpu = mask.cpu()                                         # small download; waits for this stream
        self._t1.synchronize()
        return mask_cpu.numpy()[0], self._t0.elapsed_time(self._t1)


def percentiles(values, qs=(50, 95, 99)):
    arr = np.asarray(values)
    return {f"p{q}": float(np.percentile(arr, q)) for q in qs}


def main():
    pipe = SegmentationPipeline("seg_fp16.plan")
    frame = np.random.default_rng(0).integers(0, 256, (1080, 1920, 3), dtype=np.uint8)

    for _ in range(30):                                                   # warm-up
        pipe.run(frame)

    gpu_ms, wall_ms = [], []
    for _ in range(300):
        t = time.perf_counter()
        mask, g = pipe.run(frame)
        wall_ms.append((time.perf_counter() - t) * 1000.0)
        gpu_ms.append(g)

    print("mask shape:", mask.shape, "classes present:", np.unique(mask).tolist()[:8])
    print("gpu  ms:", {k: round(v, 2) for k, v in percentiles(gpu_ms).items()})
    print("wall ms:", {k: round(v, 2) for k, v in percentiles(wall_ms).items()})


if __name__ == "__main__":
    main()
```

**Output** (illustrative; numbers depend entirely on the model, GPU, power mode, and clocks)

```text
mask shape: (512, 512) classes present: [0, 3, 7, 12, 15]
gpu  ms: {'p50': 6.41, 'p95': 6.78, 'p99': 7.35}
wall ms: {'p50': 8.02, 'p95': 8.64, 'p99': 9.71}
```

**Conclusion**: The wall-clock figures exceed the GPU-event figures by the host-side costs (the copy into pinned memory, Python overhead, and the final synchronization). Reporting both separates device time from system overhead, and the percentile view exposes tail latency that a mean would hide.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Timing asynchronous calls with a wall clock and no synchronization | Reported times measure launch overhead only | CUDA events or an explicit synchronize before stopping the timer |
| No warm-up | First frames show large latency spikes | Warm up before declaring the node ready |
| Pageable host memory for async copies | Copies serialize with other work | Pinned buffers (`cudaMallocHost`, `pin_memory=True`) |
| `cudaMalloc` or `cudaFree` inside the loop | Hidden device synchronization | Preallocate and pool buffers |
| Legacy default stream with other streams | Implicit serialization | Create non-blocking streams |
| Sharing one TensorRT execution context across concurrent streams | Corrupted results or crashes | One context per concurrent stream |
| Engine built on a different GPU or TensorRT version | Load failure or poor speed | Build on the target; key the cache by version and architecture |
| FP16 or INT8 without accuracy validation | Silent quality loss | Evaluate task metrics and calibrate on representative data |
| Preprocessing mismatch (BGR/RGB, mean/std, layout, resize policy) | Wrong predictions without errors | Parity tests against the training pipeline |
| Dynamic shape outside the optimization profile | Runtime error or fallback | Set shapes within profile bounds, or use static shapes |
| One non-NITROS node in an accelerated graph | Host copies and conversion return | Keep the accelerated path NITROS-only; use managed NITROS publisher or subscriber where needed |
| Nodes in separate processes | No zero-copy hand-off | Compose nodes in one container |
| Tensor format string mismatch between nodes | Garbage output | Verify layout, channel order, and dtype across the chain |
| Downloading full logits or feature maps | Transfer dominates latency | Reduce on the device before download |
| Low power mode or thermal throttling | Variable latency | Fix power mode, manage cooling, log temperature |
| Too many engines and buffers on a shared-memory device | Out-of-memory failures | Budget memory per model; share engines; use smaller precisions |
| Driver, CUDA, TensorRT, and JetPack mismatch | Obscure runtime failures | Pin the stack in a container image |
| Ignoring sticky CUDA errors | Cascading failures after one fault | Check errors, restart the process or node on fatal CUDA errors |

**Related Topics**

- CUDA Kernel Optimization (shared-memory tiling, warp-level primitives, occupancy tuning)
- Model Optimization for Edge Deployment (pruning, distillation, quantization-aware training)
- TensorRT Plugins and Custom Operators (IPluginV3, operator coverage gaps)
- Triton Inference Server and Multi-Model Serving
- Isaac ROS Perception Modules (image processing, stereo depth, AprilTag, visual SLAM)
- ROS 2 Type Adaptation and Negotiation (REP-2007 and REP-2009 internals)
- GPU Point Cloud Processing (CUDA-based filtering, registration, voxelization)
- Hardware Video Decode and Encode (NVDEC, NVENC, GStreamer on Jetson)
- Deep Learning Accelerator (DLA) Offload on Jetson
- Real-Time Scheduling and GPU Resource Isolation (stream priorities, MPS, partitioning)
- Perception Model Evaluation and Regression Testing (accuracy and latency gates)
- Containerized GPU Deployment (NVIDIA Container Toolkit, reproducible images)