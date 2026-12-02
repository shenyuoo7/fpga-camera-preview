# AXI4-Stream horizontal-gradient preview

This original RTL stage targets the AXI4-Stream video path in Digilent's
[Zybo Z7-20 Pcam 5C demo](https://github.com/Digilent/Zybo-Z7/releases/tag/20/Pcam-5C/2025.1-1).
It keeps the camera-to-display stream protocol: 24-bit pixel data, TUSER for
start of frame, TLAST for end of line, and one elastic streaming register.
The RGB byte offsets are configurable for the eventual integration point.

The edge mode uses fixed-point `Y = (77R + 150G + 29B) >> 8` and compares
the difference between horizontally adjacent pixels against a threshold.
It emits white for differences strictly above the threshold and black for
the first pixel of each line. Bypass preserves the source pixel and flags.
Control inputs are synchronous and sampled when the first pixel of a frame
is accepted. During backpressure the output data and flags remain stable.

Run `sh run.sh` with Icarus Verilog from this directory. The test drives
known colors, start/end markers, frame controls and output stalls. The
hardware and software of the upstream release are separate Git submodules.
The standalone simulation exercises this stage. A Vivado block design,
control-register or UART connection, timing closure, camera input and
HDMI output require board flow validation.
