## Transfer Learning with Pretrained CNNs

### Overview

Transfer learning with pretrained CNNs adapts a network already trained on a large source dataset — most commonly a large-scale image dataset such as ImageNet — to a target predictive maintenance fault diagnosis task, rather than training an architecture from randomly initialized weights on the (typically much smaller) target dataset alone. This is particularly relevant when fault diagnosis is approached via 2D-CNNs on time-frequency representations (spectrograms, scalograms), since the resulting input format resembles the natural images that large pretrained vision models were originally trained on, making their learned low-level feature extractors a plausible starting point despite the substantial domain difference between natural images and vibration-derived time-frequency representations.

### Motivation: Why Transfer Learning for PdM Fault Diagnosis

**Key Points**

- **Labeled fault data scarcity**: Failure events are inherently rare relative to normal operation, and labeled fault data — especially for specific rare fault subtypes — is typically far more limited than the millions of labeled images in datasets like ImageNet used to pretrain standard vision architectures. Training a deep CNN from scratch on a small PdM dataset risks overfitting; transfer learning provides a way to leverage learned general-purpose visual feature extractors as a starting point.
- **Low-level feature reusability**: Early convolutional layers in image-pretrained networks typically learn generic, low-level visual features (edge detectors, texture patterns, local gradient structures) that are not inherently image-domain-specific and may transfer reasonably well to detecting analogous local structure in spectrogram/scalogram representations, even though the represented physical quantity differs entirely.
- **Reduced training time and compute**: Starting from pretrained weights, particularly when only fine-tuning later layers, typically requires fewer training epochs and less compute to reach a given performance level than training an equivalently sized architecture from random initialization.

### Transfer Learning Strategies

#### 1. Feature Extraction (Frozen Backbone)

The pretrained CNN's convolutional layers are frozen (weights not updated during training), used purely as a fixed feature extractor; only a new classification head (one or a few fully connected layers) is trained on top of the extracted features for the target fault classes.

**Key Points**

- Requires the least target-domain training data and compute, since the vast majority of the network's parameters are not updated.
- Most appropriate when the target dataset is very small, or when the domain gap between the pretrained source (natural images) and target (spectrograms) is expected to be modest enough that frozen low-level features remain useful without adaptation — an assumption that should be validated empirically given the substantial physical difference between the two domains.
- Fastest to train, but performance is capped by how well the frozen features happen to suit the target task, without any opportunity for the network to adapt its representations to fault-specific time-frequency patterns.

#### 2. Fine-Tuning (Full or Partial)

The pretrained weights initialize the network, but some or all layers continue to be updated (typically with a smaller learning rate than training from scratch) during training on the target dataset.

- **Full fine-tuning**: All layers, including early convolutional layers, are updated. Most appropriate when the target dataset is reasonably large and/or the domain gap from the pretrained source is substantial (as is generally the case for spectrogram/scalogram input relative to natural images) — full fine-tuning allows the network the greatest flexibility to adapt away from natural-image-specific representations toward fault-diagnostic time-frequency patterns.
- **Partial fine-tuning (layer freezing)**: Early layers are frozen (retaining generic low-level features), while later layers (closer to the classification head, generally learning more task-specific, higher-level representations in the original pretraining domain) are fine-tuned — a common middle-ground strategy balancing adaptation capacity against overfitting risk on smaller target datasets.
- **Discriminative learning rates**: Applying progressively smaller learning rates to earlier layers (which should change less, since they encode more generic features) and larger learning rates to later layers (which should adapt more substantially to the target task) is a refinement of the fine-tuning strategy that can improve stability, particularly when fine-tuning the full network.

#### 3. Architecture Adaptation for Single-Channel Input

Standard pretrained vision architectures (ResNet, VGG, EfficientNet, etc.) expect 3-channel (RGB) input, while spectrograms/scalograms are naturally single-channel (magnitude or power at each time-frequency bin). Two common adaptation approaches:

- **Channel replication**: Replicate the single-channel spectrogram across all three input channels, allowing direct use of the unmodified pretrained input layer — simple to implement, though it does not add genuine additional information across the replicated channels.
- **First-layer modification**: Replace the pretrained network's first convolutional layer with a new layer accepting single-channel input, either randomly initialized or initialized by averaging the pretrained layer's RGB channel weights — requires the first layer to be at least partially retrained (since its weight shape has changed), but avoids the redundant replication approach.
- **Multi-channel time-frequency construction**: Alternatively, constructing a genuinely 3-channel input by stacking multiple related time-frequency representations (e.g., magnitude spectrogram, phase information, and a wavelet-based representation as three separate channels) allows the pretrained 3-channel architecture to be used without modification while providing genuinely distinct information per channel, rather than redundant replication.

### Domain Gap Considerations

**Key Points**

- **Natural images vs. spectrograms**: Natural images exhibit spatial structure fundamentally different from time-frequency representations — spatial translation invariance across both image axes is a reasonable assumption for natural images, but a spectrogram's frequency axis and time axis are not interchangeable or symmetric in the way that an image's two spatial axes typically are, meaning some assumptions baked into standard 2D-CNN architectures (uniform treatment of both spatial axes) may not perfectly suit the time-frequency domain.
- **Benefit is empirically variable, not guaranteed**: The degree to which pretrained natural-image features transfer usefully to time-frequency fault diagnosis representations is dataset- and task-dependent, and should be established through direct comparison against training from scratch (or against classical ML/1D-CNN alternatives) rather than assumed from transfer learning's general reputation in the broader deep learning literature [Inference — the magnitude of transfer learning benefit for this specific domain pairing is not a settled, universally quantified result].
- **Domain-specific pretraining as an alternative**: Where available, pretraining on a related but more domain-appropriate source (e.g., a large aggregate vibration/acoustic dataset spanning multiple machines or fault types, if one exists for the target application) can offer a smaller domain gap than natural-image pretraining, though such domain-specific pretrained models are far less commonly available than general-purpose vision models.

### Comparison Table

| Strategy | Data Requirement | Compute Cost | Adaptation Flexibility | Best Suited For |
| --- | --- | --- | --- | --- |
| Frozen feature extraction | Lowest | Lowest | Lowest | Very small target datasets, quick baseline |
| Partial fine-tuning | Moderate | Moderate | Moderate | Moderate-sized datasets, balancing overfitting risk |
| Full fine-tuning | Higher | Higher | Highest | Larger target datasets, substantial domain gap |
| Training from scratch | Highest | Highest (more epochs typically needed) | Full (no pretrained bias) | Very large target datasets, or when domain gap is judged too large for transfer to help |

### Mermaid: Transfer Learning Strategy Selection

```mermaid
flowchart TD
    A[Target fault diagnosis dataset] --> B{Target dataset size}
    B -->|Very small| C[Frozen feature extraction + new classification head]
    B -->|Moderate| D{Domain gap from natural images judged significant?}
    B -->|Large| E[Full fine-tuning or training from scratch]
    D -->|Yes| F[Partial fine-tuning: unfreeze later layers]
    D -->|Uncertain| G[Empirically compare frozen vs. partial vs. full fine-tuning]
    C --> H{Input channel format}
    F --> H
    E --> H
    H -->|Single-channel spectrogram| I{Channel replication or first-layer modification?}
    I -->|Simplicity priority| J[Replicate single channel to 3 channels]
    I -->|Avoid redundancy| K[Modify first conv layer for single-channel input]
```

### Example

```python
import torch
import torch.nn as nn
import torchvision.models as models

def build_transfer_model(n_classes=4, strategy="partial_finetune", input_channels=1):
    backbone = models.resnet18(weights=models.ResNet18_Weights.IMAGENET1K_V1)

    if input_channels == 1:
        # Modify first conv layer for single-channel input, averaging pretrained RGB weights
        old_conv = backbone.conv1
        new_conv = nn.Conv2d(1, old_conv.out_channels, kernel_size=old_conv.kernel_size,
                              stride=old_conv.stride, padding=old_conv.padding, bias=False)
        with torch.no_grad():
            new_conv.weight = nn.Parameter(old_conv.weight.mean(dim=1, keepdim=True))
        backbone.conv1 = new_conv

    # Replace final classification layer for target fault classes
    backbone.fc = nn.Linear(backbone.fc.in_features, n_classes)

    if strategy == "frozen":
        for name, param in backbone.named_parameters():
            if "fc" not in name:
                param.requires_grad = False

    elif strategy == "partial_finetune":
        # Freeze early layers (layer1, layer2), fine-tune later layers (layer3, layer4, fc)
        for name, param in backbone.named_parameters():
            if any(layer in name for layer in ["layer1", "layer2", "conv1", "bn1"]):
                param.requires_grad = False

    # strategy == "full_finetune": all parameters remain trainable by default

    return backbone

model = build_transfer_model(n_classes=4, strategy="partial_finetune", input_channels=1)

# Discriminative learning rates: smaller for earlier (more generic) layers
trainable_params = [
    {"params": model.layer3.parameters(), "lr": 1e-4},
    {"params": model.layer4.parameters(), "lr": 5e-4},
    {"params": model.fc.parameters(), "lr": 1e-3},
]
optimizer = torch.optim.Adam(trainable_params)

sample_input = torch.randn(16, 1, 128, 128)  # batch=16, 1-channel spectrogram, 128x128
output = model(sample_input)
print(f"Output shape: {output.shape}")  # (16, 4)
```

### Common Pitfalls

- Assuming transfer learning from ImageNet automatically improves performance over training from scratch on spectrogram/scalogram data without empirical validation — the domain gap between natural images and time-frequency vibration representations is substantial, and benefit is not guaranteed for every dataset or fault type.
- Using a learning rate for fine-tuning too close to the rate appropriate for training from scratch, risking catastrophic forgetting of useful pretrained features rather than gradual, stable adaptation — fine-tuning generally requires a smaller learning rate than random-initialization training.
- Applying channel replication for single-channel spectrogram input without considering the alternative of modifying the first convolutional layer directly, particularly when computational efficiency matters, since replication triples the effective input channel processing without adding genuine information.
- Freezing too many layers on a target dataset that is actually large enough to support more extensive fine-tuning, unnecessarily capping achievable performance by over-constraining adaptation capacity relative to what the available data could support.
- Neglecting to verify that the classification head's output class count and label ordering are correctly configured for the target fault classes, a straightforward but easy-to-overlook step when adapting a pretrained architecture originally configured for a different number of output classes (e.g., 1000-class ImageNet).

**Related Topics**

- Two Dimensional CNNs on Time Frequency Representations
- One Dimensional CNNs for Vibration Signal Classification
- Evaluation Metrics for Imbalanced Fault Data
- Model Robustness Testing
- Multi Scale Feature Extraction Architectures