# FFT256 R22SDF CORDIC

A pipelined 256-point FFT implementation using Radix-\(2^2\) architecture with CORDIC-based magnitude calculation.

the project is running on Vivado 2025.1

---
## structure overview

!["overall structure of FFT256 with magnitude calculation"](images/structure_overview.png)

---

## mathematical background of radix-4 FFT

Let \( x[n] \), \( n = 0, 1, \dots, N-1 \), be an \(N\)-point sequence, where \( N = 4^m \).
The \(N\)-point DFT is defined as

\[
X[k] = \sum_{n=0}^{N-1} x[n] \, W_N^{nk},
\quad W_N = e^{-j\frac{2\pi}{N}}.
\]


Decompose the frequency index:

\[
k = r + m\frac{N}{4}, \quad m = 0,1,2,3,
\quad r = 0,1,\dots,\frac{N}{4}-1.
\]

Substitute into the DFT:

\[
\begin{aligned}
X\!\left(r + m\frac{N}{4}\right)
&= \sum_{n=0}^{N-1} x[n] W_N^{n(r+mN/4)} \\
&= \sum_{n=0}^{N-1} x[n] W_N^{nr} \cdot W_N^{nmN/4}.
\end{aligned}
\]

Using

\[
W_N^{nN/4} = e^{-j\frac{\pi}{2}n} = (-j)^n,
\]

the modulation term reduces to factors in \(\{1, \pm 1, \pm j\}\).

### Multiplier-Free Part of FFT Stage

Split the time index:

\[
n = r + l\frac{N}{4}, \quad l = 0,1,2,3.
\]

Define the four inputs:

\[
\begin{aligned}
a_0 &= x[r], \\
a_1 &= x[r+N/4], \\
a_2 &= x[r+N/2], \\
a_3 &= x[r+3N/4].
\end{aligned}
\]

The radix-4 butterfly outputs are:

\[
\begin{aligned}
B_0(r) &= a_0 + a_1 + a_2 + a_3, \\
B_1(r) &= a_0 - j a_1 - a_2 + j a_3, \\
B_2(r) &= a_0 - a_1 + a_2 - a_3, \\
B_3(r) &= a_0 + j a_1 - a_2 - j a_3.
\end{aligned}
\]

### Properties
- Only additions/subtractions
- Multiplication by \(\pm j\) ⇒ real/imag swap + sign change
- **No real multipliers required**

### Twiddle Factor Multiplication (Second Part)

After the butterfly, twiddle factors are applied:

\[
\begin{aligned}
Y_0(r) &= B_0(r), \\
Y_1(r) &= B_1(r)\cdot W_N^{r}, \\
Y_2(r) &= B_2(r)\cdot W_N^{2r}, \\
Y_3(r) &= B_3(r)\cdot W_N^{3r}.
\end{aligned}
\]


### Properties
- These are general complex multiplications and are the **only place**
- For the **last layer** of FFT, twiddle factors are unity, no multipliers needed
- Consider the symmetry and periodicity of twiddle factors, only **one quart** of them need to be stored

---

## Implement butterfly structure in RTL

!["input=16 butterfly structure"](images/butterfly_structure.png)

As the formula shown above, one layer of butterfly structure can be divided into two parts(with second parts contain half of add and all mul ops).

The flow and the operation is clear in the figure above. We just consider the data flow, especially the register for stage the input data here. Cause two part with the same design logic, we mainly explain the first part here.

Consider a complete block of **16 input samples** processed in a streaming manner as shown above.

### First Half: On-the-Fly Computation and Storage (Green Path)

Because the **second half of the data is not yet available** when the first half arrives, the early samples must be temporarily stored in a **delay buffer**.

When the **8th sample** (index 8, shown in green) arrives:

1. **Computation**
   - Sample **0** is read out from the **delay buffer**.
   - Sample **8** bypasses its input register and is fed directly into the adder.
   - The first addition of the butterfly is performed using samples 0 and 8.

2. **Storage**
   simultaneous with computation:
   - Sample **0** is stored in the **upper register bank**.
   - Sample **8** is stored in the **lower register bank**.

This process continues sequentially as samples **8 through 15** arrive, completing the **upper-half butterfly computations** for the current 16-point block.

### Second Half: Register-Based Computation (Purple Path)

When the next group of 16 input samples begins to arrive:

- The **previous block still has its lower-half butterfly operations unfinished**.
- No new delay is introduced at this stage.

For the remaining butterfly operations of the previous block:

- Data is **read directly from the register outputs**.
- The lower-half butterfly computations are performed sequentially,
  as indicated by the purple path.

This completes the full radix-4 butterfly processing for the 16-point input block.

### Bypass Design: Advantages and Disadvantages

#### Advantages

- **Consistent register indexing across all layers**
  With bypassing, the register indices remain identical for every FFT stage (layer), which greatly simplifies:
  - reset logic design
  - control logic
  - scalability to larger FFT sizes

- **Cleaner architectural abstraction**
  The data path appears uniform across layers, making the overall design easier to understand, maintain, and extend.

#### Disadvantages

- **Long critical path**
  The bypass creates a long combinational path.
  - span almost the **entire FFT processing chain**
  - significantly limit the maximum achievable clock frequency

#### Design Recommendation

- For **moderate clock frequencies**, a bypass-based design is acceptable and offers clear structural simplicity.
- For **high-frequency designs**, it is **strongly recommended to remove the bypass**:
  - always read data from registers
  - insert an additional pipeline stage (one extra clock cycle)

---

## Pipeline Structure of R22SDF FFT

The R22SDF (Radix-\(2^2\) Single-Path Delay Feedback) FFT adopts a deeply pipelined, fully streaming architecture.

!["pipeline between layers"](images/pipeline.png)

### Layer-by-Layer Streaming Behavior

- Each stage (layer) **outputs exactly one sample per clock cycle** (though with some delay of the corresponding input).
- The output of each stage is **captured by the registers of the next stage**.

### Inter-Stage Timing Relationship

Assume the input size of the current stage is **\(4N\)**.

- To complete **one butterfly computation** in the next stage, it is sufficient to wait until the current stage has produced **\(N\) output samples**.

Early Start of the Next Stage

- Once the current stage produces its **first output sample**, the next stage only needs to wait **\(N/2\) clock cycles** before it can start its butterfly computation.
- This enables **overlapping execution** between adjacent stages.


The butterfly unit in the next stage can be **time-multiplexed**:

- While computing the **first group of \(N\) samples**, new data continues to arrive.
- When the second group of \(N\) samples is required to compute, the butterfly has already finished processing the first group.

As a result:

- The butterfly hardware is efficiently reused in time.
- Pipeline utilization is 100%(using bypass strategy).

---

## magnitude calculation using CORDIC

### Standard Rotation Matrix

For a 2D vector \((x, y)\), a rotation by an angle \(\theta\) is represented as:

\[
\begin{bmatrix}
\cos \theta & -\sin \theta \\
\sin \theta & \cos \theta
\end{bmatrix}
\begin{bmatrix}
x \\
y
\end{bmatrix}
= \
\begin{bmatrix}
x' \\
y'
\end{bmatrix}
\]

Here, \(x'\) and \(y'\) are the rotated coordinates.

Using Half-Angle Tangent Substitution

Let

\[t = \tan(\theta/2)\]

Then the rotation matrix can be rewritten using trigonometric identities:

\[
\sin\theta = \frac{2t}{1+t^2}, \quad
\cos\theta = \frac{1-t^2}{1+t^2}
\]

\[
\begin{bmatrix}
\cos\theta & -\sin\theta \\
\sin\theta & \cos\theta
\end{bmatrix}
= \
\frac{1}{1+t^2}
\begin{bmatrix}
1 - t^2 & -2t \\
2t & 1 - t^2
\end{bmatrix}
\]

### Approximating \( t \) as Powers of Two

In CORDIC, the rotation angle is decomposed into micro-rotations:

\[
\theta = \sum_i \sigma_i \arctan(2^{-i}), \quad \sigma_i = \pm 1
\]

Then each micro-rotation satisfies:

\[
t_i = \tan(\theta_i/2) \approx 2^{-i}
\]

This converts multiplications with simple bit-shifts

### CORDIC Iteration Formulas

Ignoring the scaling factor \( \frac{1}{1+t_i^2} \), each iteration is:

\[
\begin{aligned}
x_{i+1} &= x_i - \sigma_i \cdot y_i \cdot 2^{-i} \\
y_{i+1} &= y_i + \sigma_i \cdot x_i \cdot 2^{-i} \\
z_{i+1} &= z_i - \sigma_i \cdot \arctan(2^{-i})
\end{aligned}
\]

- \(z_i\) tracks remaining rotation. (no need for implementation in magnitude calculation)
- \(\sigma_i = \operatorname{sign}(y_i)\).
- After N iterations, \(y_N \approx 0\) and \(x_N \approx K \cdot \sqrt{x_0^2 + y_0^2}\).

### Scaling Factor

Each iteration introduces:

\[
K_i = \frac{1}{\sqrt{1 + 2^{-2i}}}
\]

Total scaling factor:

\[
K = \prod_{i=0}^{N-1} K_i \approx 0.607252935
\]

It can be applied **once at the end**.

### Convergence Reason

- Each iteration rotates the vector by a progressively smaller angle (\(\arctan(2^{-i})\)), reducing the y-component.
- Because the angles decrease exponentially, the cumulative rotation quickly approaches the target, ensuring rapid convergence.
- Like \[ \sum_{i=-1, -2, ...}{\sigma_i 2^i},\quad \sigma=\pm 1\] can represent any real number in \((-1, 1)\), this convergence proving just add convexity.

### Implementation Details

we connect 16 CORDIC units in series just for fun.

---

## bit-reversal ordering

omit here, the mathod of bit-reversal ordering is the same as usual radix-2 FFT


---

## Quantization choose of FFT design

For convenience, we choose **scale factors as powers of two** (\(2^n\)).

Different stages of the FFT prefer different dynamic ranges. Generally, the earlier stages (closer to the input) need more bits to represent the data.

### Twiddle Factor Precision

The **critical criterion** for twiddle factor quantization is:

\[
\text{Minimum difference between two consecutive twiddle factors} \approx {10} \times \text{smallest representable quantized value}
\]

Finally, we choose 15, 11, 7 for the first three stages of twiddle factors respectively.

This ensures that the twiddle factor precision is sufficient, while also maintaining input precision.

The input bit width is adjusted along with the twiddle factor width to guarantee that the product fits within 32 bits.
Input for the whole module is q15.

### Overflow Considerations

Overflow can occur!
Each stage typically performs **only a single right shift** (\(>>1\)) to prevent saturation. But to prevent overflow, it need to shift twice for 4 operants addition.
In early design stages, considering **voice signal scenarios**, the scaling might sufficient with specific windows(like hanning) adds to the input signal.
