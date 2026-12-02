# Zybo Z7 相机视频流边缘预览处理系统

输入为每像素 24 位的 RGB 视频流。边缘处理模块按帧选择原图或黑白轮廓。下游暂停接收时，像素与帧首、行尾标记一起保持。下面的测试台可以直接检查阈值边界和连续反压。

## 仿真视频反压下的边缘输出

运行环境为 Icarus Verilog 和 vvp。

```sh
cd project-extensions/fpga-camera-preview
sh run.sh
```

Icarus 模块仿真逐一比对 10 个参考像素，亮度差等于阈值 20 时输出黑色，超过时输出白色。连续反压最长 4 个时钟，像素和帧行标志均保持稳定。

## 实现与文档

- [查看核心源码 · axis_horizontal_edge.sv](project-extensions/fpga-camera-preview/axis_horizontal_edge.sv)
- [Zybo相机到HDMI板级工程](projects/zybo_z7/zybo_z7_imx219_hdmi) · [视频与总线RTL](rtl) · [仿真测试台](testbench)
- [接口、输入格式与示例](project-extensions/fpga-camera-preview/IMPLEMENTATION.md)

## 开源组件与许可

Jelly 提供Zybo Z7 的 IMX219 相机输入与 HDMI 输出工程。板级相机示例和 AXI4-Stream 边缘模块各有独立入口。本页结果来自模块仿真。 [Jelly 固定版本](https://github.com/ryuz/jelly/tree/372df8531f4a33a279fc054645ac90a112ee25cb) · [构建文档](README.upstream.md) · [许可说明](license.txt)
