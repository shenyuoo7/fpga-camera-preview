# Zybo Z7 相机视频流边缘预览处理系统

面向相机预览链路设计 AXI4-Stream 视频处理通路，输入 24 位 RGB 像素，按帧选择原图透传或黑白边缘输出。处理过程中一并传递帧首、行尾标志，下游可在任一像素处暂停接收。

**[查看核心源码 · `axis_horizontal_edge.sv`](axis_horizontal_edge.sv)**

[tb_axis_horizontal_edge.sv](tb_axis_horizontal_edge.sv)

## 快速运行

在本仓库根目录运行。环境要求：Icarus Verilog 和 vvp。

```sh
sh run.sh
```

## 验证范围

Icarus 模块仿真逐一比对 10 个参考像素，亮度差等于阈值 20 时输出黑色，超过时输出白色。连续反压最长 4 个时钟，像素和帧行标志均保持稳定。

[输入格式、接口说明与更多用法](IMPLEMENTATION.md)

## 接口与来源

接口或数据格式参考 Zybo-Z7。[来源与对应版本](UPSTREAM.md)
