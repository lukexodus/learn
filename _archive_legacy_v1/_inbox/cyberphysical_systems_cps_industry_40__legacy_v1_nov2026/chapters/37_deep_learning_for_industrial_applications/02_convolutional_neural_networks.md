## Convolutional Neural Networks


### Overview

A **Convolutional Neural Network (CNN)** is a deep neural network built from layers that apply learned, small, weight-shared filters across structured grid-like input (1D signals, 2D images, 3D volumes). In **Cyber-Physical Systems (CPS)** and **Industry 4.0** (networked, sensor-rich manufacturing in which physical processes are monitored and controlled by computation), CNNs are the dominant model family for:

- **Machine vision**: surface defect detection, weld and solder inspection, part counting, robotic pick-and-place guidance.
- **Condition monitoring**: bearing, gearbox, and motor fault diagnosis from vibration, acoustic, or current signals.
- **Predictive maintenance**: remaining useful life (RUL) regression from multivariate sensor windows.
- **Process monitoring**: melt-pool imaging in additive manufacturing, thermal image analysis, spectrogram-based anomaly detection.
- **Spatial perception**: LiDAR/point-cloud and depth-image processing for AGVs and cobots.

**Key Points**

- CNNs exploit three inductive biases: **local connectivity**, **weight sharing**, and **translation equivariance**. These cut parameter counts drastically versus fully connected networks and suit the spatial or temporal locality of physical sensor data.
- The same mathematical machinery handles 1D (time-series), 2D (images, spectrograms), and 3D (volumes, video) data by changing the kernel dimensionality.
- Industrial CNN projects are usually limited by data (few defects, imbalanced classes, domain shift between machines), not by architecture. Data design, leakage control, and edge deployment constraints matter as much as layer choice.

### Pipeline Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 230" width="100%" role="img">
<text x="430" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">CNN Forward Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="100" height="90" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="70" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Input</text>
<text x="70" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">H x W x C</text>
<rect x="140" y="60" width="100" height="90" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="190" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Conv Block 1</text>
<text x="190" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Conv+BN+ReLU</text>
<rect x="260" y="60" width="100" height="90" rx="8" fill="#e6f4ea" stroke="#3b8a55" />
<text x="310" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Max Pool</text>
<text x="310" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">stride 2</text>
<rect x="380" y="60" width="100" height="90" rx="8" fill="#fde9d9" stroke="#c0703a" />
<text x="430" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Conv Block 2</text>
<text x="430" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Conv+BN+ReLU</text>
<rect x="500" y="60" width="100" height="90" rx="8" fill="#e6f4ea" stroke="#3b8a55" />
<text x="550" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Global Avg</text>
<text x="550" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Pool</text>
<rect x="620" y="60" width="100" height="90" rx="8" fill="#f3e8fd" stroke="#7a4fa5" />
<text x="670" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Linear</text>
<text x="670" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Dropout + FC</text>
<rect x="740" y="60" width="100" height="90" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="790" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Output</text>
<text x="790" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">logits / softmax</text>
<line x1="120" y1="105" x2="138" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="240" y1="105" x2="258" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="105" x2="378" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="105" x2="498" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="600" y1="105" x2="618" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="720" y1="105" x2="738" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="140" y1="175" x2="600" y2="175" stroke="#999999" stroke-width="1.5" />
<text x="370" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Feature extraction: local, shared-weight filters</text>
<line x1="620" y1="175" x2="840" y2="175" stroke="#999999" stroke-width="1.5" />
<text x="730" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Classification head</text>
</svg>

### Mathematical Foundations

#### Cross-Correlation vs. Convolution

Deep learning libraries implement **cross-correlation** and call it convolution. For a single-channel 2D input $x$ and kernel $w$ of size $K_h \times K_w$:

$$y_{i,j} = b + \sum_{m=0}^{K_h-1} \sum_{n=0}^{K_w-1} w_{m,n}\, x_{i+m,\,j+n}$$

True convolution flips the kernel. Because kernels are learned, the distinction does not affect expressiveness.

For multi-channel input with $C_{in}$ channels and $C_{out}$ output channels, each output channel $o$ is:

$$y^{(o)}_{i,j} = b^{(o)} + \sum_{c=1}^{C_{in}} \sum_{m,n} w^{(o,c)}_{m,n}\, x^{(c)}_{i S + mD,\; j S + nD}$$

where $S$ is the stride and $D$ is the dilation.

#### Output Size

For input length $I$, kernel size $K$, padding $P$, stride $S$, dilation $D$ (applied per spatial dimension):

$$O = \left\lfloor \frac{I + 2P - D(K-1) - 1}{S} \right\rfloor + 1$$

"Same" padding with $S=1$ and odd $K$, $D=1$ uses $P=(K-1)/2$.

#### Parameter and Compute Cost

With groups $G$ (where $G=1$ is a standard convolution):

$$\text{Params} = \left(\frac{K_h K_w C_{in}}{G} + 1\right) C_{out}$$



$$\text{MACs} = H_{out} W_{out} C_{out} \cdot \frac{K_h K_w C_{in}}{G}$$

**Depthwise separable convolution** ($G=C_{in}$ followed by a $1\times1$ pointwise convolution) has a cost ratio against a standard convolution of:

$$\frac{K^2 C_{in} + C_{in} C_{out}}{K^2 C_{in} C_{out}} = \frac{1}{C_{out}} + \frac{1}{K^2}$$

For $K=3$ and large $C_{out}$, this is roughly an 8 to 9x reduction.

#### Receptive Field

The **receptive field** $r_l$ is the input region influencing one activation at layer $l$. With jump $j_l$ (the spacing between adjacent activations in input coordinates), starting at $r_0=1$, $j_0=1$:

$$r_l = r_{l-1} + (k_l - 1)\, j_{l-1}, \qquad j_l = j_{l-1} \cdot s_l$$

(For dilated kernels, replace $k_l$ with the effective size $D(k_l-1)+1$.) The receptive field must cover the defect or fault signature scale. A network whose final receptive field is smaller than the defect cannot reason about its full extent.

#### Backpropagation Through Convolutions

Given the upstream gradient $\partial L/\partial y$:

$$\frac{\partial L}{\partial w_{m,n}} = \sum_{i,j} \frac{\partial L}{\partial y_{i,j}}\, x_{i+m,\,j+n}$$



$$\frac{\partial L}{\partial x} = \frac{\partial L}{\partial y} \;\star_{\text{full}}\; \operatorname{rot}_{180^\circ}(w)$$

The weight gradient is a cross-correlation of the input with the upstream gradient. The input gradient is a full-mode convolution with the flipped kernel, which is also how a transposed convolution is realized.

### Building Blocks

#### Convolution Variants

| Variant | Mechanism | Industrial relevance |
| --- | --- | --- |
| Standard | Dense across channels | Default feature extractor |
| Strided | $S>1$ downsamples | Replaces pooling; cheaper on edge devices |
| Dilated (atrous) | Gaps of size $D$ in kernel | Enlarges receptive field without losing resolution; core of Temporal Convolutional Networks (TCN) |
| Depthwise separable | Per-channel spatial + $1\times1$ mix | MobileNet-style edge inference |
| Pointwise ($1\times1$) | Channel mixing only | Bottlenecks, channel reduction |
| Grouped | Channels split into $G$ groups | ResNeXt, efficiency |
| Transposed | Learned upsampling | Segmentation decoders, autoencoders |
| Causal 1D | Left padding only, no future leakage | Real-time streaming sensor inference |
| 3D | Kernel spans $(D,H,W)$ | CT volumes, video, voxelized point clouds |

#### Activation Functions

- **ReLU**: $\max(0,x)$. Cheap and the default choice.
- **Leaky ReLU / PReLU**: non-zero negative slope, which reduces "dead" units.
- **GELU / SiLU (Swish)**: smooth activations common in modern backbones (EfficientNet, ConvNeXt).
- **Hardswish / ReLU6**: quantization-friendly variants used in mobile architectures.

#### Pooling

- **Max pooling** keeps the strongest local response, which helps with small shifts and localized defects.
- **Average pooling** smooths the response.
- **Global average pooling (GAP)** collapses each feature map to a scalar. It removes the need for large fully connected layers and makes the network input-size agnostic.

#### Normalization

Batch Normalization normalizes each channel using mini-batch statistics, then applies learned scale $\gamma$ and shift $\beta$:

$$\hat{x} = \frac{x - \mu_B}{\sqrt{\sigma_B^2 + \epsilon}}, \qquad y = \gamma \hat{x} + \beta$$

- **BatchNorm** works well with batch sizes of about 16 or more.
- **GroupNorm / LayerNorm** are preferable at very small batch sizes (for example, high-resolution inspection images, where batch size may be 1 to 4).
- At inference, BatchNorm uses running statistics. Always call `model.eval()`.

#### Residual Connections

A residual block learns $F(x)$ and adds an identity shortcut, which eases gradient flow in deep networks:

$$y = F(x, \{W_i\}) + x$$

```mermaid
flowchart TD
    X["Input x"] --> C1["Conv 3x3 + BN + ReLU"]
    C1 --> C2["Conv 3x3 + BN"]
    X --> ID["Identity / 1x1 Conv if shape changes"]
    C2 --> ADD(("+"))
    ID --> ADD
    ADD --> R["ReLU"]
    R --> Y["Output y"]
```

### Architecture Evolution

| Architecture | Year | Core idea | Typical use today |
| --- | --- | --- | --- |
| LeNet-5 | 1998 | Conv + pool + FC on small digits | Teaching baseline; tiny embedded models |
| AlexNet | 2012 | Deep ReLU CNN, dropout, GPU training | Historical reference |
| VGG | 2014 | Stacks of $3\times3$ convolutions | Feature extractor for style/perceptual losses |
| Inception / GoogLeNet | 2014 | Parallel multi-scale branches, $1\times1$ bottlenecks | Multi-scale defect sizes |
| ResNet | 2015 | Residual shortcuts | Default transfer-learning backbone |
| DenseNet | 2016 | Feature concatenation across layers | Small-data regimes (parameter efficient) |
| U-Net | 2015 | Encoder-decoder with skip connections | Pixel-wise defect segmentation |
| MobileNet (v1 to v3) | 2017 onward | Depthwise separable convolutions | Edge deployment |
| EfficientNet | 2019 | Compound scaling of depth, width, resolution | Accuracy/efficiency trade-offs |
| YOLO family | 2016 onward | Single-stage real-time detection | Inline inspection, safety zones |
| ConvNeXt | 2022 | Modernized ResNet with ViT-era design choices | Competitive with transformers on vision tasks |
| TCN / WaveNet-style | 2016 onward | Dilated causal 1D convolutions | Sensor time-series, streaming inference |

**Key Points**

- Vision Transformers (ViTs) now compete with CNNs on large datasets. CNNs generally remain attractive for small industrial datasets and constrained edge hardware because their built-in locality bias reduces data requirements [Inference]. Results vary with dataset, pretraining, and hardware.
- Hybrid designs (convolutional stem + attention blocks) are common in current practice.

### Industrial Data Modalities

#### 2D Images

- **Area-scan images**: discrete frames, used for part inspection, assembly verification, and OCR on labels.
- **Line-scan images**: continuous strips from a moving web (steel, textile, paper). They are typically processed as tiles.
- **Thermal and X-ray images**: single channel with different intensity semantics. Do not blindly reuse ImageNet normalization statistics.

Small defects need sufficient pixel resolution: the defect must span several pixels at the working resolution. If full-resolution frames are too large, use **overlapping tiling** (sliding window with overlap) and merge tile-level predictions.

#### 1D Signals

Raw vibration, acoustic emission, motor current, and force signals are modeled as $(\text{batch}, \text{channels}, \text{time})$ tensors. Wide first-layer kernels (for example, 16 to 64 samples) act as learned band-pass filters, which suits high-sampling-rate vibration data.

#### Time-Frequency Images

The **Short-Time Fourier Transform (STFT)** and **Continuous Wavelet Transform (CWT)** convert a 1D signal into a 2D time-frequency map that a 2D CNN can process, often with pretrained backbones:

$$\text{STFT}\{x\}(\tau,\omega) = \sum_{n} x[n]\, w[n-\tau]\, e^{-j\omega n}$$

#### Multivariate Sensor Windows

Treat each sensor as a channel and slide a fixed-length window over time, producing $(\text{batch}, C_{sensors}, T)$ tensors. This is the standard layout for RUL regression benchmarks (for example, turbofan run-to-failure datasets).

#### 3D Data

- **CT / volumetric scans**: 3D CNNs, or 2D CNNs over slices plus aggregation.
- **Point clouds**: usually voxelized or projected (bird's-eye view, range image) before applying convolutions; sparse convolution libraries handle large sparse volumes.

### Task Formulations

| Task | Output | Typical loss | Typical metrics |
| --- | --- | --- | --- |
| Classification | Class probabilities | Cross-entropy, focal loss | Accuracy, macro-F1, per-class recall |
| Object detection | Boxes + classes | Box regression + classification (task-specific) | mAP@IoU thresholds, recall at fixed precision |
| Semantic segmentation | Per-pixel class | Cross-entropy, Dice, combined | IoU / mIoU, Dice |
| Regression (RUL, quality value) | Scalar or vector | MSE, Huber, asymmetric scoring | RMSE, MAE, task-specific scoring function |
| Anomaly detection | Anomaly score / map | Reconstruction loss, or no loss with pretrained features | AUROC, PR-AUC, pixel-level AUROC |

Anomaly detection is often the only feasible formulation when defective samples are rare or novel failure modes appear. Two common CNN-based approaches are **convolutional autoencoders** (high reconstruction error indicates anomaly) and **pretrained-feature methods** that model the distribution of normal patch embeddings and score deviations.

### Example: 2D CNN for Surface Defect Classification

**Example**

The following model classifies grayscale surface-defect images (for example, six defect classes on 200x200 images, as in steel-surface benchmarks) using a compact VGG-style network with BatchNorm and global average pooling.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import DataLoader
from torchvision import datasets, transforms


class ConvBlock(nn.Module):
    def __init__(self, c_in, c_out, k=3, s=1, p=1):
        super().__init__()
        self.conv = nn.Conv2d(c_in, c_out, k, s, p, bias=False)  # BN supplies the bias
        self.bn = nn.BatchNorm2d(c_out)
        self.act = nn.ReLU(inplace=True)

    def forward(self, x):
        return self.act(self.bn(self.conv(x)))


class DefectNet(nn.Module):
    def __init__(self, in_ch=1, num_classes=6):
        super().__init__()
        self.features = nn.Sequential(
            ConvBlock(in_ch, 32), ConvBlock(32, 32), nn.MaxPool2d(2),
            ConvBlock(32, 64),    ConvBlock(64, 64), nn.MaxPool2d(2),
            ConvBlock(64, 128),   ConvBlock(128, 128), nn.MaxPool2d(2),
            ConvBlock(128, 256),
        )
        self.pool = nn.AdaptiveAvgPool2d(1)
        self.head = nn.Sequential(nn.Flatten(), nn.Dropout(0.3), nn.Linear(256, num_classes))

    def forward(self, x):
        return self.head(self.pool(self.features(x)))


def build_loaders(root, batch_size=32, num_workers=4):
    train_tf = transforms.Compose([
        transforms.Grayscale(1),
        transforms.Resize((200, 200)),
        transforms.RandomHorizontalFlip(),
        transforms.RandomVerticalFlip(),
        transforms.ColorJitter(brightness=0.2, contrast=0.2),
        transforms.ToTensor(),
        transforms.Normalize([0.5], [0.5]),
    ])
    eval_tf = transforms.Compose([
        transforms.Grayscale(1),
        transforms.Resize((200, 200)),
        transforms.ToTensor(),
        transforms.Normalize([0.5], [0.5]),
    ])
    train_ds = datasets.ImageFolder(f"{root}/train", train_tf)
    val_ds = datasets.ImageFolder(f"{root}/val", eval_tf)
    return (
        DataLoader(train_ds, batch_size, shuffle=True, num_workers=num_workers, pin_memory=True),
        DataLoader(val_ds, batch_size, shuffle=False, num_workers=num_workers, pin_memory=True),
        train_ds.classes,
    )


@torch.no_grad()
def evaluate(model, loader, device):
    model.eval()
    correct = total = 0
    for x, y in loader:
        x, y = x.to(device), y.to(device)
        correct += (model(x).argmax(1) == y).sum().item()
        total += y.numel()
    return correct / total


def train(root, epochs=30, lr=1e-3, device=None):
    device = device or torch.device("cuda" if torch.cuda.is_available() else "cpu")
    train_loader, val_loader, classes = build_loaders(root)
    model = DefectNet(1, len(classes)).to(device)
    opt = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-2)
    sched = torch.optim.lr_scheduler.OneCycleLR(
        opt, max_lr=lr, epochs=epochs, steps_per_epoch=len(train_loader)
    )
    use_amp = device.type == "cuda"
    scaler = torch.amp.GradScaler("cuda", enabled=use_amp)  # requires a recent PyTorch release

    for epoch in range(epochs):
        model.train()
        for x, y in train_loader:
            x, y = x.to(device, non_blocking=True), y.to(device, non_blocking=True)
            opt.zero_grad(set_to_none=True)
            with torch.autocast(device_type=device.type, enabled=use_amp):
                loss = F.cross_entropy(model(x), y, label_smoothing=0.05)
            scaler.scale(loss).backward()
            scaler.step(opt)
            scaler.update()
            sched.step()
        print(f"epoch={epoch+1} val_acc={evaluate(model, val_loader, device):.4f}")
    return model, classes
```

**Output**

Expected tensor shape trace for one $(1, 1, 200, 200)$ input, with approximately 0.58 million trainable parameters:

```plaintext
input                      (1, 1, 200, 200)
ConvBlock x2 + MaxPool     (1, 32, 100, 100)
ConvBlock x2 + MaxPool     (1, 64, 50, 50)
ConvBlock x2 + MaxPool     (1, 128, 25, 25)
ConvBlock                  (1, 256, 25, 25)
AdaptiveAvgPool2d(1)       (1, 256, 1, 1)
Flatten                    (1, 256)
Linear                     (1, 6)
```

**Key Points**

- Vertical and horizontal flips are only valid if defect semantics are orientation-invariant. For textured or directional surfaces (for example, rolled steel with oriented scratches), flips may alter class semantics, so verify before enabling them.
- Training and validation sets must be split by physical part, coil, or batch, not by random crop, to avoid near-duplicate leakage.

### Example: 1D CNN for Vibration Fault Diagnosis

**Example**

This pipeline segments raw vibration recordings into windows, splits by recording to prevent leakage, and trains a wide-first-kernel 1D CNN.

```python
import numpy as np
import torch
import torch.nn as nn
from sklearn.model_selection import GroupShuffleSplit
from sklearn.metrics import classification_report


def make_windows(signal: np.ndarray, win: int = 2048, hop: int = 1024) -> np.ndarray:
    n = (len(signal) - win) // hop + 1
    idx = np.arange(win)[None, :] + hop * np.arange(n)[:, None]
    w = signal[idx].astype(np.float32)                       # (n, win)
    w = (w - w.mean(axis=1, keepdims=True)) / (w.std(axis=1, keepdims=True) + 1e-8)
    return w


def build_dataset(recordings, labels, win=2048, hop=1024):
    """recordings: list of 1D np arrays; labels: list of int class ids (one per recording)."""
    X, y, groups = [], [], []
    for rec_id, (sig, lab) in enumerate(zip(recordings, labels)):
        w = make_windows(sig, win, hop)
        X.append(w); y.append(np.full(len(w), lab)); groups.append(np.full(len(w), rec_id))
    return np.concatenate(X), np.concatenate(y), np.concatenate(groups)


class VibNet1D(nn.Module):
    def __init__(self, in_ch=1, num_classes=10):
        super().__init__()

        def blk(ci, co, k, s=1):
            return nn.Sequential(
                nn.Conv1d(ci, co, k, s, padding=k // 2, bias=False),
                nn.BatchNorm1d(co),
                nn.ReLU(inplace=True),
            )

        self.net = nn.Sequential(
            blk(in_ch, 16, 64, 8), nn.MaxPool1d(2),   # wide kernel acts as learned filter bank
            blk(16, 32, 3), nn.MaxPool1d(2),
            blk(32, 64, 3), nn.MaxPool1d(2),
            blk(64, 64, 3),
            nn.AdaptiveAvgPool1d(1), nn.Flatten(),
            nn.Dropout(0.2), nn.Linear(64, num_classes),
        )

    def forward(self, x):                # x: (B, C, T)
        return self.net(x)


# Leakage-safe split: windows from one recording never appear in both sets
# X, y, g = build_dataset(recordings, labels)
# splitter = GroupShuffleSplit(n_splits=1, test_size=0.2, random_state=0)
# tr_idx, te_idx = next(splitter.split(X, y, groups=g))
# X_tr, y_tr = torch.from_numpy(X[tr_idx]).unsqueeze(1), torch.from_numpy(y[tr_idx])
# X_te, y_te = torch.from_numpy(X[te_idx]).unsqueeze(1), torch.from_numpy(y[te_idx])
```

Training uses the same loop structure as the 2D example (cross-entropy, AdamW, OneCycleLR). Evaluate with:

```python
@torch.no_grad()
def report(model, X_te, y_te, device, names=None):
    model.eval()
    preds = []
    for i in range(0, len(X_te), 256):
        preds.append(model(X_te[i:i + 256].to(device)).argmax(1).cpu())
    print(classification_report(y_te.numpy(), torch.cat(preds).numpy(), target_names=names, digits=4))
```

**Key Points**

- Randomly splitting overlapping windows across train and test sets inflates accuracy dramatically, because neighboring windows are near-duplicates. Always split by recording, machine, or run.
- Reported near-100% accuracy on public bearing benchmarks often reflects this leakage or same-machine, same-load test conditions. Cross-load and cross-machine evaluation gives a more realistic estimate of deployment performance.

#### Spectrogram Conversion

```python
def log_spectrogram(x: torch.Tensor, n_fft: int = 256, hop: int = 64) -> torch.Tensor:
    """x: (B, T) -> (B, F, frames). Add a channel dim before a 2D CNN."""
    window = torch.hann_window(n_fft, device=x.device)
    spec = torch.stft(x, n_fft=n_fft, hop_length=hop, window=window, return_complex=True).abs()
    return torch.log1p(spec)
```

### Example: Convolutional Autoencoder for Anomaly Detection

**Example**

When only normal samples are available, train an autoencoder to reconstruct them and flag high reconstruction error at inference.

```python
class ConvAE(nn.Module):
    def __init__(self, in_ch=1):
        super().__init__()
        self.enc = nn.Sequential(
            nn.Conv2d(in_ch, 32, 3, 2, 1), nn.ReLU(inplace=True),
            nn.Conv2d(32, 64, 3, 2, 1), nn.ReLU(inplace=True),
            nn.Conv2d(64, 128, 3, 2, 1), nn.ReLU(inplace=True),
        )
        self.dec = nn.Sequential(
            nn.ConvTranspose2d(128, 64, 4, 2, 1), nn.ReLU(inplace=True),
            nn.ConvTranspose2d(64, 32, 4, 2, 1), nn.ReLU(inplace=True),
            nn.ConvTranspose2d(32, in_ch, 4, 2, 1),
        )

    def forward(self, x):
        return self.dec(self.enc(x))


@torch.no_grad()
def anomaly_map(model, x):
    model.eval()
    return (x - model(x)).pow(2).mean(dim=1)      # (B, H, W) per-pixel error

# Image-level score, e.g. mean of top-k pixel errors; set the threshold on a
# held-out set of normal samples (for example, a high percentile of normal scores).
```

Input height and width must be divisible by 8 for exact shape recovery. Autoencoders can reconstruct anomalies too well if the bottleneck is too wide [Inference], so tune capacity empirically.

### Transfer Learning

Pretrained ImageNet backbones typically converge faster and need less labeled data than training from scratch, even for non-natural images such as spectrograms or thermal scans. Gains vary with domain gap.

```python
import torch.nn as nn
from torchvision import models

def build_resnet18(num_classes: int, in_ch: int = 1, freeze_backbone: bool = False):
    m = models.resnet18(weights=models.ResNet18_Weights.DEFAULT)
    if in_ch != 3:
        old = m.conv1
        new = nn.Conv2d(in_ch, 64, 7, 2, 3, bias=False)
        with torch.no_grad():
            new.weight.copy_(old.weight.mean(dim=1, keepdim=True).repeat(1, in_ch, 1, 1))
        m.conv1 = new
    if freeze_backbone:
        for p in m.parameters():
            p.requires_grad = False
    m.fc = nn.Linear(m.fc.in_features, num_classes)   # new head is always trainable
    return m
```

**Key Points**

- Fine-tuning schedule: train the head first, then unfreeze the backbone with a learning rate about 10x smaller than the head's.
- Channel adaptation: averaging the pretrained RGB filters into a single-channel stem preserves useful edge detectors for grayscale input.

### Training Practice

#### Class Imbalance

Defective samples are typically rare. Options, often combined:

- **Class-weighted loss** or **weighted sampling**.
- **Focal loss**, which down-weights easy examples:

$$\text{FL}(p_t) = -\alpha_t (1 - p_t)^{\gamma} \log(p_t)$$

- **Targeted augmentation** or synthetic defect generation (copy-paste of defects, GAN/diffusion-based synthesis). Validate that synthetic defects do not shift the real distribution in a way that inflates validation scores.
- **Threshold tuning** on the validation set according to the cost of misses versus false rejects.

#### Optimization Defaults

| Hyperparameter | Typical starting point | Notes (behavior varies by task and dataset) |
| --- | --- | --- |
| Optimizer | AdamW or SGD + momentum 0.9 | AdamW is a robust default for small data |
| Learning rate | $10^{-3}$ from scratch; $10^{-4}$ to $3 \times 10^{-4}$ fine-tuning | Use warmup or OneCycle schedules |
| Weight decay | $10^{-4}$ (SGD); $10^{-2}$ (AdamW) | Tune on validation |
| Batch size | 16 to 128 | Switch to GroupNorm if forced below about 8 |
| Kernel size | $3\times3$ (2D); 3 to 7 (1D), wide first layer for raw signals | Stack small kernels for larger receptive fields |
| Dropout | 0.1 to 0.5 before the head | Lower for BatchNorm-heavy nets |
| Label smoothing | 0 to 0.1 | Helps calibration under noisy labels |
| Early stopping | Patience 5 to 10 epochs on validation metric | Monitor macro-F1 or recall, not only accuracy |

#### Augmentation Guidelines

- Use **physically plausible** transforms only: small brightness/contrast shifts (lighting drift), small rotations or translations (part placement tolerance), Gaussian noise, blur (focus drift).
- For vibration and current signals: additive noise at realistic SNR, amplitude scaling, random time shift, and mixing with background noise from the real plant. Avoid time reversal or arbitrary frequency warping unless the physics permits.
- Do not augment validation or test data.

### Evaluation

- **Accuracy** is misleading under imbalance. Report per-class precision, recall, and F1, plus macro-averaged scores.
- Prefer **PR-AUC** to ROC-AUC when positives are rare.
- Select the operating threshold by expected cost:

$$C = c_{FN} \cdot N_{FN} + c_{FP} \cdot N_{FP}$$

where missed defects ($c_{FN}$) and false rejects ($c_{FP}$) usually have very different costs.

- **Detection / segmentation**: Intersection-over-Union

$$\text{IoU} = \frac{|A \cap B|}{|A \cup B|}, \qquad \text{Dice} = \frac{2|A \cap B|}{|A| + |B|}$$

and mAP at stated IoU thresholds.

- **Calibration**: expected calibration error (ECE) and reliability diagrams. Uncalibrated softmax scores are overconfident in many networks; temperature scaling is a common post-hoc correction.
- **Domain-shift testing**: hold out an entire machine, shift, production line, or lighting condition and report performance separately.

### Explainability with Grad-CAM

Gradient-weighted Class Activation Mapping highlights the image regions driving a prediction, which helps verify that the network focuses on the defect rather than on background artifacts (fixtures, labels, or lighting gradients).

$$\alpha_k^c = \frac{1}{Z}\sum_{i,j}\frac{\partial y^c}{\partial A^k_{ij}}, \qquad L^c_{\text{Grad-CAM}} = \text{ReLU}\left(\sum_k \alpha_k^c A^k\right)$$

```python
import torch
import torch.nn.functional as F

class GradCAM:
    def __init__(self, model, target_layer):
        self.model = model.eval()
        self.acts, self.grads = None, None
        target_layer.register_forward_hook(self._on_forward)

    def _on_forward(self, module, inputs, output):
        self.acts = output.detach()
        output.register_hook(lambda g: setattr(self, "grads", g.detach()))

    def __call__(self, x, class_idx=None):
        logits = self.model(x)
        if class_idx is None:
            class_idx = logits.argmax(1)
        self.model.zero_grad(set_to_none=True)
        logits.gather(1, class_idx.view(-1, 1)).sum().backward()
        weights = self.grads.mean(dim=(2, 3), keepdim=True)
        cam = F.relu((weights * self.acts).sum(dim=1, keepdim=True))
        cam = F.interpolate(cam, size=x.shape[-2:], mode="bilinear", align_corners=False)
        cam = cam - cam.amin(dim=(2, 3), keepdim=True)
        cam = cam / (cam.amax(dim=(2, 3), keepdim=True) + 1e-8)
        return cam.squeeze(1)          # (B, H, W) in [0, 1]

# cam = GradCAM(model, model.features[-1])(x_batch)   # x_batch requires no grad flag; input must be a normal tensor
```

Grad-CAM maps are coarse (limited by the last feature-map resolution) and show correlation with the prediction, not guaranteed causal evidence. Treat them as a debugging aid, not a safety argument.

### Deployment in Cyber-Physical Systems

#### Sizing the Inference Rate

For a conveyor moving at speed $v$ past a camera with field of view $L_{fov}$ along the motion axis, and frame overlap fraction $o$, the minimum sustained inference rate is:

$$f_{min} = \frac{v}{L_{fov}\,(1 - o)}$$

For example, $v = 0.5$ m/s, $L_{fov} = 0.1$ m, $o = 0$ gives $f_{min} = 5$ frames per second. End-to-end latency (capture, transfer, preprocessing, inference, decision, actuation) must also fit the physical distance between the camera and the reject actuator.

#### Edge Deployment Architecture

```mermaid
flowchart LR
    subgraph Field["Field Level"]
        CAM["Industrial Camera / Vibration Sensor"]
        PLC["PLC / Actuator"]
    end
    subgraph Edge["Edge Node"]
        PRE["Preprocessing: resize, normalize, window, STFT"]
        INF["CNN Inference: ONNX Runtime / TensorRT / OpenVINO"]
        POST["Post-processing: threshold, NMS, debounce"]
    end
    subgraph Plant["Plant / Cloud Level"]
        MQ["MQTT / OPC UA Broker"]
        STORE["Data Lake + Labeling"]
        TRAIN["Retraining Pipeline"]
        REG["Model Registry"]
    end
    CAM --> PRE --> INF --> POST
    POST -->|"reject / alarm"| PLC
    POST -->|"results + low-confidence samples"| MQ
    MQ --> STORE --> TRAIN --> REG
    REG -->|"signed model update"| INF
```

#### Export and Optimization

```python
model.eval()
dummy = torch.randn(1, 1, 200, 200)
torch.onnx.export(
    model, dummy, "defectnet.onnx",
    input_names=["image"], output_names=["logits"],
    dynamic_axes={"image": {0: "batch"}, "logits": {0: "batch"}},
    opset_version=17,
)
```

```python
import numpy as np
import onnxruntime as ort

sess = ort.InferenceSession("defectnet.onnx", providers=["CUDAExecutionProvider", "CPUExecutionProvider"])
logits = sess.run(["logits"], {"image": np.random.randn(1, 1, 200, 200).astype(np.float32)})[0]
```

```bash
# NVIDIA TensorRT engine build (FP16); INT8 additionally needs a calibration dataset
trtexec --onnx=defectnet.onnx --fp16 --saveEngine=defectnet.plan
```

| Technique | Effect | Caveat |
| --- | --- | --- |
| Operator fusion (Conv+BN+ReLU) | Lower latency and memory traffic | Performed automatically by most runtimes |
| FP16 / BF16 | Roughly halves memory; faster on tensor-core hardware | Check numerical stability |
| INT8 post-training quantization | Often 2 to 4x faster on supported hardware [Inference] | Needs representative calibration data; validate accuracy drop per class |
| Quantization-aware training | Recovers accuracy lost to INT8 | More training effort |
| Structured pruning | Fewer channels, real speedups | Needs fine-tuning after pruning |
| Knowledge distillation | Small student matches large teacher | Requires a good teacher |
| Efficient backbones (MobileNet, EfficientNet-Lite) | Lower MACs by design | Verify actual speed on target hardware, as MAC counts do not always predict latency |

Measured latency and speedups depend on hardware, batch size, runtime version, and operator support. Always benchmark on the target device.

#### Integration Patterns

- **Protocols**: publish results via MQTT or OPC UA to supervisory systems. Use digital I/O or fieldbus for time-critical reject signals so that control does not depend on network round trips.
- **Fail-safe behavior**: define what happens when inference times out, the model errors, or confidence is low (for example, route the part to manual inspection).
- **Monitoring**: log input statistics, prediction distribution, confidence histograms, and latency. Drift in these signals is an early warning of distribution shift.
- **Model governance**: version models, preprocessing code, and thresholds together. Roll out through shadow mode (predictions logged, not acted on) before enabling actuation.

### Robustness and Safety

- **Distribution shift**: lighting, lens contamination, camera repositioning, new material suppliers, tool wear, and sensor replacement all change input statistics. Collect data across these conditions or apply domain adaptation.
- **Out-of-distribution (OOD) inputs**: softmax confidence is not a reliable OOD detector. Approaches include energy scores, Mahalanobis distance on embeddings, ensembles, or Monte Carlo dropout. Effectiveness varies by dataset [Unverified for any specific plant deployment].
- **Adversarial and physical perturbations**: CNNs can be sensitive to small crafted or natural perturbations such as stickers, glare, or dust. Treat networked inference endpoints as an attack surface and authenticate model updates.
- **Functional safety**: a CNN is generally hard to verify exhaustively. For safety-relevant functions (for example, human detection near machinery), pair it with independent deterministic safeguards (light curtains, safety-rated sensors) in line with applicable standards such as IEC 61508 or ISO 13849, and consult the standards for what evidence is required.
- **Label quality**: inspector disagreement and ambiguous defect boundaries cap achievable accuracy. Measure inter-annotator agreement and consider soft labels or consensus review.

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Window or crop leakage | Near-perfect validation, poor field accuracy | Split by recording, part, or batch |
| Forgetting `model.eval()` | Inference results vary run to run; BatchNorm uses batch stats | Always switch modes; test determinism |
| Train/serve preprocessing mismatch | Accuracy collapses after export | Share one preprocessing module; test on exported model |
| Resizing away small defects | Low recall on fine defects | Preserve resolution; tile with overlap |
| Optimizing accuracy on imbalanced data | High accuracy, zero defect recall | Use recall/F1/PR-AUC and cost-based thresholds |
| Background shortcuts | Model keys on fixture, shift, or label text | Grad-CAM audits; randomized backgrounds; masking |
| Ignoring sampling-rate or sensor changes | Fault model fails on new hardware | Resample consistently; include sensor diversity in training |
| Over-compressing for the edge | Silent accuracy loss on rare classes | Per-class regression tests after quantization |

### Conclusion

CNNs convert spatially or temporally local structure in industrial sensor data into hierarchical features through weight-shared filters. Success in Industry 4.0 settings depends on matching kernel dimensionality and receptive field to the physical signal, handling scarce and imbalanced labels, preventing evaluation leakage, validating under domain shift, and engineering the model for deterministic, monitored operation on edge hardware inside the control loop.

**Next Steps**

- Implement the 2D and 1D examples on a public benchmark and compare random-split versus group-split accuracy to quantify leakage.
- Export a trained model to ONNX, benchmark FP32, FP16, and INT8 variants on the target device, and record per-class accuracy changes.
- Add Grad-CAM audits and a drift-monitoring dashboard to the inference service.

**Related Topics**

- Temporal Convolutional Networks and Dilated Causal Convolutions
- Object Detection Architectures (YOLO, Faster R-CNN, anchor-free detectors)
- Semantic Segmentation (U-Net, DeepLab) for Pixel-Level Defect Mapping
- Unsupervised and Self-Supervised Anomaly Detection (PatchCore-style methods, autoencoders)
- Vision Transformers and Hybrid Convolution-Attention Models
- Transfer Learning and Domain Adaptation for Industrial Data
- Model Compression: Quantization, Pruning, Distillation
- Edge AI Runtimes (TensorRT, ONNX Runtime, OpenVINO, TFLite)
- Explainable AI Methods (Grad-CAM, Integrated Gradients, SHAP)
- Uncertainty Estimation and Out-of-Distribution Detection
- Predictive Maintenance and Remaining Useful Life Estimation
- MLOps for CPS: Model Registries, Shadow Deployment, Drift Monitoring
- Industrial Protocol Integration (OPC UA, MQTT) for Inference Services