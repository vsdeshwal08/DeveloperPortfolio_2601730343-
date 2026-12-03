# Workstation System Profile

## Hardware & OS Specifications

| Component | Specification |
| --- | --- |
| **CPU Model & Cores** | 11th Gen Intel(R) Core(TM) i7-1185G7 @ 3.00GHz (4 Physical Cores, 8 Logical Processors) |
| **Total & Available RAM** | 31.73 GiB Total (~32 GB) / 16.92 GiB Available |
| **Primary Storage** | 512 GB NVMe SSD (`PM9A1 NVMe Samsung 512GB`) |
| **Operating System & Kernel** | Microsoft Windows 11 Pro (Build 26300) / MSYS2 `MINGW64_NT-10.0-26300 3.6.10-5a1665c8.x86_64` |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75`

Repeatedly divide by `2` and record the quotient and remainder at each step:

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top (most significant bit to least significant bit):

**`75₁₀ = 1001011₂`**

---

### 2. Binary to Decimal Conversion: `110101`

Using the positional weight method (powers of `2` from right to left starting at `2⁰`):

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
| --- | --- | --- | --- | --- | --- | --- |
| **Position (Power of 2)** | `2⁵` | `2⁴` | `2³` | `2²` | `2¹` | `2⁰` |
| **Weight** | 32 | 16 | 8 | 4 | 2 | 1 |
| **Contribution** | `1 × 32 = 32` | `1 × 16 = 16` | `0 × 8 = 0` | `1 × 4 = 4` | `0 × 2 = 0` | `1 × 1 = 1` |

Summing the contributions:

`32 + 16 + 0 + 4 + 0 + 1 = 53`

**`110101₂ = 53₁₀`**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware relies on billions of microscopic transistors that act as reliable two-state switches (ON/OFF, high/low voltage), making two-state logic far less susceptible to electrical noise and signal degradation than multi-level systems.
