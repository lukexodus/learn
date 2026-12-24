## Edge AI and TinyML


### Overview and Definitions

**Edge AI** runs machine-learning inference (and sometimes training or adaptation) on or near the data source, such as sensors, machines, gateways and plant-floor servers, instead of in a centralized cloud data center.

**TinyML** is the subfield of Edge AI that targets ultra-resource-constrained devices, mainly microcontrollers (MCUs). Typical envelopes are kilobytes of RAM, flash measured in kilobytes to a few megabytes, and power from microwatts to a few hundred milliwatts. It is commonly cited as aiming at roughly milliwatt-or-below always-on inference.

**Refresher: the edge-fog-cloud continuum.** Computation in a Cyber-Physical System (CPS) is spread across tiers. The *device/edge* tier sits at or next to sensors and actuators. The *fog* tier is plant-level or regional aggregation nodes. The *cloud* tier provides elastic, centralized compute. Edge AI and TinyML decide which intelligence lives at the lowest tiers.

Related terms: *embedded AI*, *on-device AI*, *AIoT* (AI plus IoT), *TinyMLOps* (lifecycle management of tiny models), and *EdgeMLOps*.

### Motivation in CPS and Industry 4.0

CPS couple computation with physical processes, so they inherit physical constraints (time, energy, safety) that pure IT workloads do not have.

| Driver | Explanation | Industry 4.0 implication |
| --- | --- | --- |
| Latency | Network round trips to the cloud are typically tens to hundreds of milliseconds and variable; many control and protection loops need low single-digit milliseconds or less (typical values, vary by network and application) | Local inference for closed-loop quality control, safety interlocks and motion-related decisions |
| Bandwidth | Raw high-rate sensor streams (vibration, audio, video) are expensive to transport | Send events and features instead of raw data |
| Reliability and autonomy | WAN links fail; production must continue | Edge nodes keep deciding when disconnected |
| Privacy and data sovereignty | Audio, video and process recipes can be sensitive IP or personal data | Keep raw data on-premises, export only results |
| Energy | Radio transmission usually costs far more energy per bit than local computation of a small model | Battery or energy-harvesting sensor nodes |
| Cost at scale | Per-sensor cloud streaming fees and gateways multiply across thousands of nodes | Smart sensors that filter locally |
| Determinism | Cloud inference has jitter | Bounded, measurable on-device worst-case latency |

**Example: bandwidth savings (illustrative).** A 3-axis accelerometer sampled at 3.2 kHz with 16-bit samples produces

$$3 \times 3200 \times 2 = 19200 \text{ B/s} \approx 1.66 \text{ GB/day}$$

If an on-device model instead sends one 32-byte status message per second, the traffic is $32 \times 86400 \approx 2.76$ MB/day, a 600x reduction.

### Compute Continuum and Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#0f172a">Edge AI Compute Continuum (svg_diagram)</text>
<rect x="30" y="50" width="400" height="64" rx="8" fill="#dbeafe" stroke="#334155" stroke-width="1.5" />
<text x="230" y="76" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Cloud</text>
<text x="230" y="98" text-anchor="middle" font-size="12" fill="#0f172a">Large-scale training, model registry, fleet analytics</text>
<rect x="30" y="140" width="400" height="64" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="230" y="166" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Fog / plant-level server</text>
<text x="230" y="188" text-anchor="middle" font-size="12" fill="#0f172a">Aggregation, retraining, federated-learning server</text>
<rect x="30" y="230" width="400" height="64" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="230" y="256" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Edge gateway / industrial PC</text>
<text x="230" y="278" text-anchor="middle" font-size="12" fill="#0f172a">GPU / NPU / TPU inference, vision, sensor fusion</text>
<rect x="30" y="320" width="400" height="64" rx="8" fill="#fee2e2" stroke="#334155" stroke-width="1.5" />
<text x="230" y="346" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Device / sensor node (TinyML)</text>
<text x="230" y="368" text-anchor="middle" font-size="12" fill="#0f172a">MCU inference, always-on sensing, actuation</text>
<line x1="230" y1="114" x2="230" y2="140" stroke="#334155" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="230" y1="204" x2="230" y2="230" stroke="#334155" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="230" y1="294" x2="230" y2="320" stroke="#334155" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />

<text x="455" y="78" font-size="12" fill="`#0f172a`">Response: ~100 ms to seconds</text>

<text x="455" y="96" font-size="12" fill="`#0f172a`">Power: rack-scale</text>

<text x="455" y="168" font-size="12" fill="`#0f172a`">Response: ~10 to 100 ms</text>

<text x="455" y="186" font-size="12" fill="`#0f172a`">Power: ~100 W to kW</text>

<text x="455" y="258" font-size="12" fill="`#0f172a`">Response: ~1 to 50 ms</text>

<text x="455" y="276" font-size="12" fill="`#0f172a`">Power: ~5 to 60 W</text>

<text x="455" y="348" font-size="12" fill="`#0f172a`">Response: microseconds to ms</text>

<text x="455" y="366" font-size="12" fill="`#0f172a`">Power: microwatts to hundreds of mW</text>

<text x="390" y="408" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">Indicative values only; actual figures vary with hardware, model and network.</text>

</svg>

#### Placement Model

A simple end-to-end latency model for one inference decision:

$$T_{total} = T_{sense} + T_{pre} + T_{comm} + T_{infer} + T_{act}, \qquad T_{comm} = \frac{D}{B} + RTT$$

where $D$ is the payload size, $B$ the link bandwidth and $RTT$ the round-trip time. Offloading to a faster remote node pays off only if

$$T_{infer}^{remote} + \frac{D}{B} + RTT < T_{infer}^{local}$$

A matching energy comparison for battery devices is

$$E_{local} = P_{active}\,T_{local} \quad \text{vs.} \quad E_{offload} = P_{tx}\,\frac{D}{B} + P_{idle}\,T_{remote}$$

#### Tier Comparison

| Tier | Typical hardware | Memory (approx.) | Power (approx.) | Typical models | Industrial examples |
| --- | --- | --- | --- | --- | --- |
| TinyML (MCU) | Cortex-M0+/M4/M7/M55, ESP32-S3, RP2040, nRF52/53 | 16 KB to ~2 MB RAM; 64 KB to several MB flash | µW to a few hundred mW | Decision trees, small MLPs, DS-CNN, 1D-CNN, autoencoders | Vibration anomaly detection, keyword spotting, motor current signature analysis |
| Embedded edge (SoC with NPU) | NXP i.MX 8M Plus / i.MX 93, Rockchip, Raspberry Pi class | 0.5 to 8 GB | 1 to 15 W | MobileNet, small YOLO variants, tracking | Inspection cameras, AMR perception |
| Edge server / gateway GPU | NVIDIA Jetson Orin family, industrial PCs with GPU/Hailo/Coral accelerators | 8 to 64 GB | ~7 to 60+ W | YOLO, segmentation, multi-camera fusion, small language models | Multi-line visual quality control, PPE detection |

Specifications vary widely by product and variant.

#### Common Deployment Patterns

- **Device-only inference:** the MCU runs the whole model.
- **Cascade (wake-up pattern):** a tiny always-on model gates a larger model, as with voice assistants where a small keyword-spotting model wakes a bigger recognizer.
- **Split computing / early exit:** the first layers run on the device and the remaining layers on a gateway. The device sends intermediate activations only when its confidence is low.
- **Hierarchical:** devices produce scores, gateways correlate across machines, and fog or cloud tiers retrain.

```mermaid
sequenceDiagram
    participant S as Sensor
    participant T as Tiny wake-up model (MCU)
    participant G as Edge gateway model
    participant C as Fog or Cloud
    S->>T: Sample window
    T->>T: Cheap anomaly score
    alt score below threshold
        T-->>S: Return to sleep
    else score above threshold
        T->>G: Send features or short raw clip
        G->>G: Heavier classifier
        G->>C: Event plus metadata
    end
```

### Hardware Landscape

| Category | Examples (non-exhaustive) | Notes |
| --- | --- | --- |
| General MCUs | Arm Cortex-M4F (STM32L4, nRF52840), Cortex-M7 (STM32H7, NXP i.MX RT), ESP32-S3 (Xtensa with vector extensions), RP2040 | SIMD/DSP instructions (Arm DSP extension, Helium on M55/M85) speed up int8 kernels |
| MCUs with NPU | Cortex-M55 + Ethos-U55 platforms, ADI MAX78000 (CNN accelerator), STM32N6 (Neural-ART accelerator), GreenWaves GAP9, Syntiant NDP | Order-of-magnitude gains in energy per inference vs. CPU-only; require vendor compilers |
| Smart sensors | MEMS IMUs with embedded machine learning cores (e.g., ST ISM330DHCX with decision-tree Machine Learning Core) | Inference inside the sensor; host MCU can stay asleep |
| NPU/TPU/accelerators for Linux-class systems | Google Coral Edge TPU, Hailo-8 / Hailo-8L, Intel Movidius/OpenVINO targets, NXP eIQ NPUs | INT8 workloads; operator support is limited to what the accelerator compiler supports |
| GPU edge modules | NVIDIA Jetson family | FP16/INT8 with TensorRT; higher power |
| FPGA / ASIC | AMD Kria, Lattice, Microchip PolarFire; `hls4ml` toolflow | Very low, deterministic latency; longer development cycle |
| Emerging | In-memory computing, neuromorphic (spiking) chips | Mostly research or niche commercial maturity [Inference] |

### Resource Budgeting and Cost Arithmetic

#### Memory Footprint

An MCU has two relevant memories:

- **Flash (non-volatile):** firmware, model weights (constants), lookup tables.
- **SRAM (volatile):** the *tensor arena* (intermediate activations), stack, heap, sensor buffers and DSP scratch.

$$\text{Flash}_{model} \approx N_{params} \times \frac{b}{8}$$

where $b$ is the weight bit width (32 for float32, 8 for int8). Float32 to int8 gives roughly a 4x reduction. Activation memory is governed by the largest set of simultaneously live tensors, not by total parameters. This is why convolutional models with large feature maps can exhaust SRAM even when their weights fit in flash.

#### Compute Cost

Multiply-accumulate (MAC) operations for a standard 2D convolution:

$$\text{MACs} = H_{out}\, W_{out}\, C_{out}\, K_h K_w C_{in}$$

A depthwise-separable convolution (depthwise $K \times K$ plus pointwise $1 \times 1$) reduces cost by the ratio

$$\frac{1}{C_{out}} + \frac{1}{K^2}$$

For $K=3$ and $C_{out}=64$ this is about $0.127$, close to an 8x saving. This is why MobileNet-style and DS-CNN architectures dominate TinyML.

#### Energy and Battery Life

With duty cycle $D = t_{active}/T_{period}$:

$$P_{avg} = P_{active} D + P_{sleep}(1 - D), \qquad t_{life} \approx \frac{E_{battery}}{P_{avg}}$$

**Example (illustrative).** One cycle per second, with 20 ms active time per cycle (sensor read, FFT and inference together) at 15 mW, and 10 µW sleep. Then $D=0.02$ and

$$P_{avg} = 15 \times 0.02 + 0.01 \times 0.98 \approx 0.31 \text{ mW}$$

A CR2032 coin cell (~225 mAh at 3 V, which is ~675 mWh) gives about $675/0.31 \approx 2180$ h, or roughly 90 days. This ignores radio use, battery derating and self-discharge, so real life will differ.

### Model Design and Optimization

#### Quantization

Quantization maps real values $r$ to integers $q$ using an affine scheme:

$$r = S\,(q - Z), \qquad q = \operatorname{clamp}\!\left(\operatorname{round}\!\left(\frac{r}{S}\right) + Z,\; q_{min},\; q_{max}\right)$$



$$S = \frac{r_{max} - r_{min}}{q_{max} - q_{min}}, \qquad Z = \operatorname{round}\!\left(q_{min} - \frac{r_{min}}{S}\right)$$

In the TensorFlow Lite int8 scheme, weights are typically symmetric ($Z=0$, per-channel scales for convolutions) and activations are asymmetric per-tensor. An integer layer computes its output as

$$q_{out} = Z_{out} + M \left( \sum_i q_{w,i}\,(q_{in,i} - Z_{in}) + q_b \right), \qquad M = \frac{S_{in} S_w}{S_{out}}$$

where $q_b$ is the bias quantized to int32 with scale $S_{in}S_w$. The real-valued multiplier $M$ is implemented on-device as a fixed-point multiplier plus a bit shift, so inference needs no floating-point unit.

| Technique | Description | Trade-offs |
| --- | --- | --- |
| Post-training quantization (PTQ), dynamic range | Weights int8, activations quantized at runtime | Easy; often not enough for MCUs that lack kernel support |
| PTQ, full integer | Requires a *representative dataset* to calibrate activation ranges | Best default for MCUs; small accuracy loss typical but task-dependent |
| Float16 quantization | Halves size, keeps float compute | Useful for GPUs; limited MCU benefit |
| Quantization-aware training (QAT) | Inserts fake-quantization nodes in training; gradients pass via straight-through estimator | Recovers accuracy at low bit widths; more effort |
| Sub-8-bit, binary/ternary | 4-bit, 2-bit, 1-bit weights/activations | Large savings, but support depends on available kernels and hardware |

#### Pruning

Magnitude pruning removes low-importance weights. Sparsity is

$$s = 1 - \frac{\lVert w \rVert_0}{N}$$

*Unstructured* sparsity shrinks stored size only if the file format is compressed, and rarely speeds up dense MCU kernels. *Structured* pruning (removing channels or filters) reduces both size and compute and is generally more useful on MCUs.

#### Knowledge Distillation

A small *student* learns from a larger *teacher*:

$$\mathcal{L} = \alpha\,\mathcal{L}_{CE}\big(y, \sigma(z_s)\big) + (1-\alpha)\,T^2\,\mathrm{KL}\big(\sigma(z_t/T)\,\Vert\,\sigma(z_s/T)\big)$$

where $z_t, z_s$ are teacher and student logits and $T$ is the softmax temperature.

#### Efficient Architectures and Neural Architecture Search

- **Vision:** MobileNet variants (V1 with small width multipliers, V2), EfficientNet-Lite, ResNet-8 for small images, ShuffleNet.
- **Audio / keyword spotting:** depthwise-separable CNN (DS-CNN), small CRNN, TC-ResNet.
- **Time series / vibration:** 1D-CNN, small GRU/LSTM, autoencoders, TCN, classical ML on engineered features (random forests, gradient-boosted trees, SVM, isolation forest).
- **NAS for constrained hardware:** MCUNet (TinyNAS plus the TinyEngine inference library) searches model and runtime jointly under SRAM/flash limits. MCUNetV2 introduced patch-based inference to cut peak activation memory.

**Key Points**

- Optimize the *whole pipeline*: sensing rate, windowing, features and model, not just the network.
- Peak SRAM (activations) is often the binding constraint, not flash.
- Classical ML on well-designed features is frequently better than a neural network for tabular or low-dimensional industrial signals.
- Always profile on the target hardware, because desktop FLOP counts predict latency poorly.

### Software Stack and Toolchains

| Layer | Tools | Notes |
| --- | --- | --- |
| Training frameworks | TensorFlow/Keras, PyTorch, scikit-learn | Train in float32 on workstation or cloud |
| Interchange | TFLite flatbuffer (`.tflite`; the TensorFlow Lite runtime has been rebranded LiteRT, naming varies by version), ONNX | Export formats |
| MCU runtimes | TensorFlow Lite for Microcontrollers (TFLM), ExecuTorch (PyTorch edge runtime; microcontroller support is backend/version dependent), Apache TVM/microTVM, vendor generators (ST Edge AI / STM32Cube.AI, NXP eIQ, Renesas tools) | TFLM uses a static memory arena and no dynamic allocation during inference; its core runtime is documented as roughly 16 KB on a Cortex-M3, with total footprint depending on included operators |
| Optimized kernels | CMSIS-NN (Arm), CMSIS-DSP, vendor DSP libraries | Use SIMD instructions on Cortex-M |
| NPU compilers | Arm Vela (Ethos-U), vendor SDKs for MAX78000, STM32N6 | Unsupported ops fall back to CPU or fail to compile |
| Classical ML to C | emlearn and similar generators | Tiny footprints for trees/SVM |
| FPGA | hls4ml | Neural nets to HLS firmware |
| End-to-end platforms | Edge Impulse and similar | Data capture, DSP blocks, training, deployment packaging |
| Linux-class runtimes | LiteRT/TFLite, ONNX Runtime, TensorRT, OpenVINO, Hailo and Coral SDKs | Delegates offload ops to NPU/GPU |
| Orchestration and fleet | AWS IoT Greengrass, Azure IoT Edge, K3s/KubeEdge, container-based OTA | Model deployment to gateways |
| RTOS | FreeRTOS, Zephyr, Mbed OS | Schedule sensing, inference and comms |

Tool names, APIs and versions change frequently, so verify against current vendor documentation.

### End-to-End Workflow

```mermaid
flowchart LR
    A["Define task and constraints"] --> B["Collect and label sensor data"]
    B --> C["Feature engineering / DSP"]
    C --> D["Train model (float32)"]
    D --> E["Optimize: quantize, prune, distill"]
    E --> F["Convert: TFLite / ONNX / C array"]
    F --> G["Profile on target: latency, RAM, flash, energy"]
    G -->|constraints met| H["Deploy firmware or OTA"]
    G -->|constraints violated| E
    H --> I["Monitor drift and events"]
    I --> B
```

**Steps in detail**

1. **Define the task and budget.** Set accuracy or false-alarm targets, a latency bound, an energy budget, available RAM/flash and safety class.
2. **Collect data under realistic conditions.** Include normal operating modes, load levels, machine variants, sensor mounting differences and environmental noise.
3. **Feature extraction.** Common features are FFT magnitude, MFCC (audio), RMS, kurtosis, crest factor, envelope spectrum (bearing faults) and motor-current spectra. The *same code* must run in training and on the device, otherwise train/serve skew degrades accuracy.
4. **Train and validate.** Split by machine or recording session (not random windows) to avoid optimistic leakage.
5. **Optimize and convert.** Quantize, then compare quantized against float accuracy.
6. **Profile on-target.** Measure cycles per inference, peak arena, flash and energy per inference.
7. **Deploy and monitor.** Ship the model with a version identifier, and collect score distributions for drift detection.

### Worked Example: Vibration Anomaly Detection

**Scenario.** A battery-powered accelerometer node on a pump flags abnormal vibration. This is a *predictive maintenance* use case, meaning maintenance is triggered by machine condition rather than a fixed schedule. Only normal-operation data is plentiful, so an autoencoder is trained on normal spectra, and a high reconstruction error indicates an anomaly.

#### Step 1: Training Pipeline (Python)

```python
import numpy as np
import tensorflow as tf

N_BINS = 64
WIN = 128

def spectrum_features(window: np.ndarray) -> np.ndarray:
    """128-sample window -> 64 log-magnitude FFT bins (DC dropped)."""
    w = window - np.mean(window)               # remove DC offset
    w = w * np.hanning(len(w))                 # symmetric Hann window
    mag = np.abs(np.fft.rfft(w))[1:N_BINS + 1]
    return np.log1p(mag).astype(np.float32)

def make_autoencoder(n_bins: int = N_BINS) -> tf.keras.Model:
    inp = tf.keras.Input(shape=(n_bins,), name="spectrum")
    x = tf.keras.layers.Dense(32, activation="relu")(inp)
    x = tf.keras.layers.Dense(16, activation="relu")(x)
    z = tf.keras.layers.Dense(8,  activation="relu")(x)
    x = tf.keras.layers.Dense(16, activation="relu")(z)
    x = tf.keras.layers.Dense(32, activation="relu")(x)
    out = tf.keras.layers.Dense(n_bins, activation="linear")(x)
    return tf.keras.Model(inp, out, name="vib_autoencoder")

# X_raw_train / X_raw_val: arrays of shape (num_windows, WIN) from NORMAL operation only
X_train_f = np.stack([spectrum_features(w) for w in X_raw_train])
X_val_f   = np.stack([spectrum_features(w) for w in X_raw_val])

# Per-bin standardization: these constants MUST be embedded in firmware
mu    = X_train_f.mean(axis=0)
sigma = X_train_f.std(axis=0) + 1e-6
X_train = (X_train_f - mu) / sigma
X_val   = (X_val_f   - mu) / sigma

model = make_autoencoder()
model.compile(optimizer="adam", loss="mse")
model.fit(
    X_train, X_train,
    validation_data=(X_val, X_val),
    epochs=100, batch_size=64,
    callbacks=[tf.keras.callbacks.EarlyStopping(patience=8, restore_best_weights=True)],
)

# Threshold from validation reconstruction error on normal data
recon = model.predict(X_val)
err = np.mean((X_val - recon) ** 2, axis=1)
threshold = float(np.percentile(err, 99.5))
print("alarm threshold (standardized feature domain):", threshold)
```

#### Step 2: Full-Integer Quantization and C Array

```python
def representative_dataset():
    for i in range(min(500, len(X_train))):
        yield [X_train[i:i + 1].astype(np.float32)]

converter = tf.lite.TFLiteConverter.from_keras_model(model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]
converter.representative_dataset = representative_dataset
converter.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
converter.inference_input_type = tf.int8
converter.inference_output_type = tf.int8
tflite_model = converter.convert()

with open("vib_ae_int8.tflite", "wb") as f:
    f.write(tflite_model)
```

```bash
# Embed the model in firmware as a C array
xxd -i vib_ae_int8.tflite > model_data.cc
```

Converter flags and Keras integration details vary between TensorFlow/Keras versions (notably Keras 3), so check the version you use.

#### Step 3: Firmware Feature Extraction (C with CMSIS-DSP)

The C code must reproduce the Python features exactly: same window function, same scaling, same log transform and same standardization constants.

```c
#include "arm_math.h"
#include <math.h>
#include <stdint.h>

#define WIN    128
#define NBINS  64
#define PI_F   3.14159265358979f

static arm_rfft_fast_instance_f32 rfft;
static float32_t buf[WIN];
static float32_t spec[WIN];
static float32_t hann[WIN];

extern const float mu[NBINS];         // exported from training
extern const float inv_sigma[NBINS];  // 1.0f / sigma, exported from training

void features_init(void) {
    arm_rfft_fast_init_f32(&rfft, WIN);
    for (int n = 0; n < WIN; n++)       // matches numpy.hanning (symmetric form)
        hann[n] = 0.5f - 0.5f * cosf(2.0f * PI_F * n / (WIN - 1));
}

// raw: accelerometer samples already converted to the SAME physical units as training
void features_compute(const float *raw, int8_t *out, float s_in, int z_in) {
    float mean = 0.0f;
    for (int n = 0; n < WIN; n++) mean += raw[n];
    mean /= WIN;
    for (int n = 0; n < WIN; n++) buf[n] = (raw[n] - mean) * hann[n];

    arm_rfft_fast_f32(&rfft, buf, spec, 0);
    // Packed output: spec[0]=Re(DC), spec[1]=Re(Nyquist), then (Re,Im) pairs for k=1..N/2-1

    for (int k = 1; k <= NBINS; k++) {
        float mag = (k == NBINS) ? fabsf(spec[1])
                                 : sqrtf(spec[2*k]*spec[2*k] + spec[2*k+1]*spec[2*k+1]);
        float f = (log1pf(mag) - mu[k-1]) * inv_sigma[k-1];
        int q = (int)lroundf(f / s_in) + z_in;           // quantize with input params
        out[k-1] = (int8_t)(q > 127 ? 127 : (q < -128 ? -128 : q));
    }
}
```

#### Step 4: On-Device Inference (TFLM, C++)

```cpp
#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_mutable_op_resolver.h"
#include "tensorflow/lite/schema/schema_generated.h"
#include <cstring>
#include <cmath>

extern const unsigned char vib_ae_int8_tflite[];   // symbol name generated by xxd -i

namespace {
constexpr int kArenaSize = 8 * 1024;               // tune using arena_used_bytes()
alignas(16) uint8_t tensor_arena[kArenaSize];
tflite::MicroInterpreter* interpreter = nullptr;
TfLiteTensor* input  = nullptr;
TfLiteTensor* output = nullptr;
}

bool ml_init() {
    const tflite::Model* model = tflite::GetModel(vib_ae_int8_tflite);
    if (model->version() != TFLITE_SCHEMA_VERSION) return false;

    static tflite::MicroMutableOpResolver<2> resolver;   // register only needed ops
    resolver.AddFullyConnected();
    resolver.AddRelu();                                   // harmless if fused into FC

    // Constructor signature differs between TFLM versions (older ones take an error reporter)
    static tflite::MicroInterpreter static_interp(model, resolver, tensor_arena, kArenaSize);
    interpreter = &static_interp;

    if (interpreter->AllocateTensors() != kTfLiteOk) return false;
    input  = interpreter->input(0);
    output = interpreter->output(0);
    return true;
}

// Returns reconstruction MSE in the standardized-feature domain; negative on failure
float ml_score(const int8_t* features) {
    std::memcpy(input->data.int8, features, input->bytes);
    if (interpreter->Invoke() != kTfLiteOk) return -1.0f;

    const float s_in  = input->params.scale;   const int z_in  = input->params.zero_point;
    const float s_out = output->params.scale;  const int z_out = output->params.zero_point;
    const int n = output->bytes;               // int8 -> 1 byte per element

    float acc = 0.0f;
    for (int i = 0; i < n; i++) {
        float r_in  = s_in  * (features[i]           - z_in);
        float r_out = s_out * (output->data.int8[i]  - z_out);
        float d = r_in - r_out;
        acc += d * d;
    }
    return acc / n;
}
```

Main loop sketch (RTOS task or interrupt-driven):

```cpp
void vibration_task() {
    static int8_t feat[NBINS];
    for (;;) {
        sample_window_dma(raw_window);                  // acquire 128 samples
        features_compute(raw_window, feat, in_scale, in_zero);
        float score = ml_score(feat);
        if (score > THRESHOLD) raise_event(score);      // transmit event only
        enter_low_power_until_next_window();
    }
}
```

#### Step 5: Adaptive Thresholding on Device

Online statistics let the node adapt the alarm threshold to a specific machine using Welford's algorithm:

```c
typedef struct { uint32_t n; float mean; float m2; } running_stats_t;

static void rs_update(running_stats_t *s, float x) {
    s->n++;
    float d = x - s->mean;
    s->mean += d / (float)s->n;
    s->m2   += d * (x - s->mean);
}
static float rs_std(const running_stats_t *s) {
    return (s->n > 1) ? sqrtf(s->m2 / (float)(s->n - 1)) : 0.0f;
}
// During a commissioning period on known-good operation: rs_update(&stats, score);
// Afterwards: threshold = stats.mean + k * rs_std(&stats)   (k chosen from false-alarm target)
```

**Output (expected sizes and costs for this example model)**

| Quantity | Value | Derivation |
| --- | --- | --- |
| Parameters | 5,544 | Dense layers 64-32-16-8-16-32-64, including biases |
| Weights / biases | 5,376 / 168 |  |
| Float32 size | ~21.7 KiB | $5544 \times 4$ B |
| Int8 size | ~6.0 KB | 5,376 B int8 weights + 168 int32 biases (672 B), plus metadata |
| MACs per inference | 5,376 | One MAC per weight in dense layers |
| Estimated inference time | well under 1 ms on a Cortex-M4F at tens of MHz | [Inference] from cycle estimates; measure on target |
| Tensor arena | a few KB | Determine empirically with `arena_used_bytes()` |

Feature extraction (FFT) and sensor acquisition typically dominate energy for a model this small. Always profile them.

#### False Alarm Arithmetic

Per-window false-positive rates that look excellent can still be operationally unacceptable. With a false-positive probability of $0.001$ per window and one window per second:

$$0.001 \times 86400 = 86.4 \text{ false alarms per sensor per day}$$

Mitigate this with temporal filtering (for example, alarm only if $m$ of the last $n$ windows exceed the threshold), operating-mode awareness, and per-machine calibration.

### Linux-Class Edge Inference

For gateways and vision workloads, a Linux runtime with an accelerator delegate is typical.

```python
import numpy as np
# Package/import names vary by version: ai_edge_litert, tflite_runtime, or tf.lite
from ai_edge_litert.interpreter import Interpreter

interp = Interpreter(model_path="defect_cls_int8.tflite", num_threads=4)
# For an Edge TPU: add experimental_delegates=[load_delegate("libedgetpu.so.1")]
# and compile the model with the vendor compiler first
interp.allocate_tensors()
inp = interp.get_input_details()[0]
out = interp.get_output_details()[0]

def classify(frame_float01: np.ndarray) -> int:
    """frame_float01: HxWx3 float32 in [0,1], already resized to the model input size."""
    x = frame_float01[None, ...]
    if inp["dtype"] != np.float32:
        scale, zero = inp["quantization"]
        info = np.iinfo(inp["dtype"])
        x = np.clip(np.round(x / scale + zero), info.min, info.max).astype(inp["dtype"])
    interp.set_tensor(inp["index"], x)
    interp.invoke()
    y = interp.get_tensor(out["index"])[0]
    return int(np.argmax(y))
```

### Reporting Results to Fog and Cloud

**Refresher: MQTT** is a lightweight publish/subscribe messaging protocol widely used for IoT telemetry. Industrial deployments often layer a payload specification such as Sparkplug B on top of it, or use OPC UA, to standardize semantics.

```python
import json, time
import paho.mqtt.client as mqtt

# paho-mqtt 2.x requires the callback API version argument
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="press-07-edge")
client.tls_set()                                   # configure proper CA/client certificates
client.connect("fog-broker.plant.local", 8883)
client.loop_start()

def publish_event(score: float, label: str, model_version: str):
    payload = {
        "ts": time.time(),
        "score": round(score, 4),
        "label": label,
        "model": model_version,       # always include model version for traceability
    }
    client.publish("plant1/line3/press07/vibration/anomaly",
                   json.dumps(payload), qos=1)
```

The principle is to transmit *events, scores and compact features* in normal operation, and upload raw windows only on anomalies or on a sampling schedule used to improve the model.

### Learning at the Edge

#### Transfer Learning and Fine-Tuning

Start from a model pre-trained on a large dataset, then adapt it. Memory-efficient variants update only biases or the last layer (TinyTL-style approaches), and an embedding model plus a lightweight classifier (k-NN or prototype-based) enables few-shot adaptation on-device.

#### On-Device Training

Training needs more memory than inference because it stores activations for backpropagation and optimizer state. Research systems (for example, MIT's work on on-device training under 256 KB of memory) reduce this through sparse updates and compile-time graph optimization. Practical MCU deployments mostly use:

- last-layer updates, online statistics or incremental learners (such as TinyOL-style approaches),
- clustering or k-NN with a small stored reference set,
- adaptive thresholds, as in the Welford example above.

#### Federated Learning (FL)

Devices train locally and send only model updates to an aggregator, usually at the fog or cloud tier. Federated averaging (FedAvg) combines client models:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n}\, w_{t+1}^{k}$$

where $w_{t+1}^{k}$ is client $k$'s locally updated model, $n_k$ its number of samples and $n = \sum_k n_k$.

| Challenge | Description |
| --- | --- |
| Non-IID data | Machines differ, so client data distributions diverge and slow convergence |
| Communication cost | Model updates still consume bandwidth; compression or sparsified updates help |
| Device heterogeneity | Different hardware, availability and compute |
| Privacy | Updates can leak information; secure aggregation and differential privacy are used as mitigations |
| Straggler / dropout handling | Clients on plant networks may be offline or slow |

Whether FL is justified in an industrial setting depends on data-sharing constraints. Within a single plant, centralized training at the fog tier is usually simpler.

### Industry 4.0 Use Cases

| Use case | Typical sensing | Typical model | Where it runs |
| --- | --- | --- | --- |
| Predictive maintenance / condition monitoring | Vibration, current, temperature, acoustic | Autoencoder, isolation forest, 1D-CNN, gradient-boosted trees | MCU or smart sensor, with gateway correlation |
| Visual quality inspection | Industrial cameras | CNN classifiers, object detectors, anomaly-segmentation models | Edge gateway/NPU/GPU |
| Acoustic anomaly and leak detection | Microphones | MFCC + DS-CNN, autoencoder | MCU or gateway |
| Voice human-machine interface | Microphone | Keyword spotting DS-CNN | MCU, hands-free operation with gloves |
| Worker safety (PPE, zone intrusion) | Cameras, radar, UWB | Detectors, people counting | Edge GPU/NPU |
| AGV/AMR perception | Lidar, cameras, IMU | Detection, SLAM components, sensor fusion | Onboard edge computer |
| Process optimization / soft sensors | Process variables | Regression, small RNN/MLP, trees | PLC-adjacent edge device |
| Energy monitoring and non-intrusive load monitoring | Current/voltage | Classification on spectral features | MCU smart meter |
| Activity and gesture recognition | IMU | Small CNN or decision trees (in-sensor ML cores) | Wearable or smart sensor |

### Real-Time, Safety and RTOS Integration

- **Timing analysis.** Characterize worst-case execution time (WCET) by measuring across inputs and clock configurations, with caches, interrupts and DMA enabled. TFLM's static arena and lack of dynamic allocation help bound behavior, though interpretation overhead and operator-specific cycle counts still vary by build.
- **Task design.** Run sensing, feature extraction, inference and communication as separate prioritized RTOS tasks. Never let inference block time-critical interrupt handling.
- **Double buffering and DMA.** Acquire the next sample window while the current one is being processed.
- **Fail-safe behavior.** Define what happens on inference failure, a timeout, out-of-range inputs or a model-integrity error.
- **Simplex / safety-envelope architecture.** A deterministic, verifiable safety controller retains authority, and the ML component is advisory or constrained by runtime monitors. This is a common design pattern when ML cannot itself be certified.
- **Standards context.** Functional safety standards such as IEC 61508 and ISO 13849 do not readily accommodate learned components, so ML typically sits outside the safety function or behind monitors. Guidance on AI in safety-related systems (for example ISO/IEC TR 5469) is emerging [Unverified on exact current scope; confirm with the standards bodies].

**Disclaimer.** Real-time behavior depends on the specific MCU, clock, memory placement, compiler and runtime version, so validate on the final hardware.

### Security and Privacy

| Threat | Description | Mitigation |
| --- | --- | --- |
| Model extraction / IP theft | Firmware dumped from flash exposes weights | Readout protection, encrypted storage, secure elements, TrustZone-M partitioning |
| Tampered models | Malicious OTA replaces model | Signed update images (for example MCUboot-style secure boot chains), hash verification, rollback protection |
| Adversarial inputs | Crafted perturbations or physical-world attacks | Input validation, ensembling with rule-based plausibility checks, robustness testing |
| Data poisoning | Corrupted training or FL updates | Data provenance, robust aggregation, anomaly checks on updates |
| Side channels | Timing or power analysis | Hardened hardware, constant-time operations where relevant |
| Network attacks | Spoofed or intercepted telemetry | TLS/mTLS, device identity, segmentation per IEC 62443 zone and conduit concepts |

Regulatory context includes IEC 62443 (industrial cybersecurity), GDPR for personal data (audio and video), and EU regulations such as the AI Act and Cyber Resilience Act. Applicability depends on product category and use, so confirm with legal and compliance specialists.

### TinyMLOps and Lifecycle Management

- **Versioning:** Track model, preprocessing code, threshold, calibration constants and training-data snapshot as one release unit.
- **Model delivery:** A model embedded as a C array requires a firmware update. Storing the model in a separate flash partition or external memory allows model-only OTA updates.
- **Staged rollout:** Use canary or ring deployments and *shadow mode*, where a new model scores data without triggering actions.
- **Drift detection:** Monitor score histograms, input statistics and event rates. Common statistical measures include the Population Stability Index (PSI) and the Kolmogorov-Smirnov test.
- **Label feedback:** Capture technician confirmations (true fault vs. false alarm) to build labeled datasets.
- **Fallback:** Keep a simple rule-based detector (RMS or threshold limits) as a fallback if the ML component is disabled or fails.
- **Fleet observability:** Report firmware/model version, inference latency, battery state and error counts.

### Benchmarking and Evaluation

**MLPerf Tiny** is a widely used benchmark suite for ultra-low-power inference. It reports latency and energy at specified quality targets across four tasks:

| Task | Reference model | Dataset |
| --- | --- | --- |
| Keyword spotting | DS-CNN | Speech Commands |
| Visual wake words | MobileNetV1 (reduced width) | Visual Wake Words |
| Image classification | ResNet-8 | CIFAR-10 |
| Anomaly detection | Fully connected autoencoder | ToyADMOS |

**Metrics to track in your own project**

- Model quality: accuracy, precision/recall, F1, ROC-AUC, and for anomaly detection the false-alarm rate per day at a given detection rate.
- Latency: mean and worst-case inference time, and total pipeline time including features.
- Memory: flash, peak SRAM and arena usage.
- Energy: energy per inference and average power over a duty cycle, measured with a power analyzer rather than estimated.
- Robustness: performance across machines, sensor positions, temperatures and noise.

### Challenges and Limitations

- **Data scarcity and label cost.** Failure examples are rare, which favors anomaly detection and simulation or synthetic augmentation.
- **Domain shift.** Models trained on one machine or site often degrade on another.
- **Fragmented tooling.** Operator support, quantization schemes and runtimes differ between vendors, and a model that converts for one target may not for another.
- **Debugging.** Limited visibility on MCUs makes it hard to inspect intermediate tensors and runtime failures.
- **Accuracy vs. resource trade-offs.** Aggressive compression can reduce accuracy in ways that are not uniform across classes or operating conditions.
- **Explainability and certification.** Hard to justify learned decisions in regulated or safety-related contexts.
- **Lifecycle effort.** Maintenance (retraining, monitoring, updating a fleet) usually costs more than the initial deployment.

### Best-Practice Checklist

1. Establish a non-ML baseline (thresholds, statistical features) before choosing a model.
2. Fix latency, memory and energy budgets first, then size the model to fit.
3. Prefer simple models on strong features for industrial time series.
4. Split data by machine or session, and test on unseen machines.
5. Use full-integer quantization with a representative dataset, and verify accuracy post-quantization.
6. Keep one shared implementation, or rigorous tests, for training-time and device-time features.
7. Profile on target hardware, measuring latency, peak SRAM and energy.
8. Design fail-safe behavior and keep a deterministic fallback.
9. Sign and version models, and plan OTA updates and rollback.
10. Monitor drift and false-alarm rates in production, and close the loop with labeled feedback.

**Conclusion**

Edge AI and TinyML move intelligence next to sensors and machines, trading some model capacity for latency, bandwidth, privacy, energy and autonomy benefits that matter in CPS and Industry 4.0. Success depends on co-design across sensing, signal processing, model architecture, quantization, runtime, hardware and lifecycle operations. In this co-design, the dominant constraints are typically peak SRAM, energy per decision and false-alarm behavior, rather than raw accuracy alone.

**Related Topics**

- Quantization-aware training and mixed-precision deployment
- Neural architecture search for microcontrollers (MCUNet, TinyNAS)
- CMSIS-NN and CMSIS-DSP kernel optimization
- Arm Ethos-U NPUs and the Vela compiler workflow
- Federated learning frameworks and secure aggregation
- Split computing and early-exit networks
- Digital twins fed by edge inference
- Time-sensitive networking (TSN) and deterministic communication for edge nodes
- OTA update frameworks and secure boot for ML firmware
- MLPerf Tiny benchmarking and energy measurement methodology
- Functional safety and assurance of ML components
- Neuromorphic and in-memory computing for ultra-low-power inference