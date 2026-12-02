# Zybo Z7 相机视频流边缘预览处理系统

系统工程使用 Jelly 的 Zybo Z7 / IMX219 / HDMI 设计。扩展目录保留原先针对 AXI4-Stream 的水平边缘 RTL 与模块仿真，两者未做实板联调。

## 系统源码

系统采用 [jelly](https://github.com/ryuz/jelly/tree/372df8531f4a33a279fc054645ac90a112ee25cb) 的源码快照，点击下列目录或文件即可查看实现。

- [Zybo相机到HDMI板级工程](projects/zybo_z7/zybo_z7_imx219_hdmi)
- [视频与总线RTL](rtl)
- [仿真测试台](testbench)

[原工程构建与运行说明](README.upstream.md)

## 本仓库扩展

**[查看核心源码 · `axis_horizontal_edge.sv`](project-extensions/fpga-camera-preview/axis_horizontal_edge.sv)**

[扩展说明、输入样例及运行步骤](project-extensions/fpga-camera-preview/README.md)。运行其中命令前，将当前目录切换到 `project-extensions/fpga-camera-preview`。

板级库或第三方依赖按原工程的 `.gitmodules` 固定版本，按构建说明初始化相应子模块。

