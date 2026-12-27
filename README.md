# Nexys 4 DDR 五层电梯控制器

针对课件第 15–17 页，器件 xc7a100tcsg324-1，时钟 100 MHz。教材第 314 页未随附件提供。此设计用于教学演示，不能控制真实电梯。

## 下载与演示

1. 用支持数据传输的 USB 线接板上 PROG 接口，选择 JTAG 并上电。打开 Vivado 2018.3 → Hardware Manager → Open Target → Auto Connect。
2. 选中 xc7a100t，点 Program Device。Verilog 实验选 rtl.bit，处理器实验选 mb.bit。两版单独下载，后下载的会替换前一版。MicroBlaze 程序已包含在 bit 中。JTAG 下载断电失效。
3. 按 CPU RESET 后松开，最右位应为 1。左五位从左到右为 12345，当前楼层闪烁，中间两位熄灭。闪烁是对示意图中颜色区分的替代。LED 亮表示尚未服务。

|楼层|1|2|3|4|5|
|---|---|---|---|---|---|
|按键|下 BTND|左 BTNL|中 BTNC|右 BTNR|上 BTNU|
|指示灯|LD0|LD1|LD2|LD3|LD4|

先按上，再在 2 秒内按中。显示 2 时按下。预期经过 2，在 3 清 LD2，经过 4，在 5 清 LD4，最后经 4、3、2 回到 1 清 LD0。每层约 2 秒，到站另停 1 秒。按本层键直接服务，灯可能看不到。长按只切换一次。待响应的楼层再按一次即可取消，灯灭后再按可重新登记。例：在一层按中、上、中，确认 LD2 灭、LD4 亮，经过三层不停。若运行中取消最后一个请求，抵达下一层后待机。

## 实现原理

lift.v 负责两级同步、各键独立 10 ms 消抖、按下沿提取和低有效动态扫描。五位请求按位异或切换。到站先服务本层，再优先保持原方向，前方无请求才折返。运行途中保持上次到达的楼层号，不在层间掉头。复位回一层，初始向上。停站 1 秒和同向优先是本设计的选择。

- RTL 版由 dispatch 保存方向、运行标志、剩余周期、当前楼层和请求。单时钟计数，两个楼层间的运行计数为 200000000。
- MB 版由 processor.v 接入 MicroBlaze 的指令和数据 LMB。指令 ROM 和数据 RAM 各 4 KiB，start.S 设置栈后进入 main.c。0x10000 读取并清除锁存按键，0x10004 读自由计数器，0x10008 写楼层和 LED，0x1000C 读每秒周期数。无符号差值处理计数回绕。轮询会带来微秒量级误差。

## 工程和复现

从 GitHub 的 Code → Download ZIP 下载并解压到短英文路径。直接上板可使用仓库中的 bit 文件。若要重建工程，在源码目录新建 work 子目录，在配置了 Vivado 环境的命令提示符中进入该子目录，执行以下命令，按需要选择版本。build.tcl 会重建脚本所在目录的对应同名工程，先备份自行修改的工程。

    vivado -mode batch -source ../build.tcl -tclargs rtl
    vivado -mode batch -source ../build.tcl -tclargs mb
    vivado -mode batch -source ../sim.tcl -tclargs rtl
    vivado -mode batch -source ../sim.tcl -tclargs mb

上述命令假设工作目录是源码目录的直接子目录。修改 C 后先运行 compile.ps1 更新 code.mem，再重新构建 mb。请先将 compile.ps1 中的 $bin 改成你的 SDK 2018.3 编译器目录。预编译的 code.mem 可直接使用。

test.v 将每秒缩短到 2000 周期，滤波缩短到 5 周期。查看 *_sim.txt，时间单位 ps。构建后可打开 rtl/rtl.xpr 或 mb/mb.xpr，并查看生成的时序和资源报告。检查内部时序时使用 10 ns 时钟，异步按键和显示接口没有外部延迟约束。仿真不替代实际按键与数码管验收。

引脚依据 https://github.com/Digilent/digilent-xdc/blob/master/Nexys-4-DDR-Master.xdc
本机验证记录见 verification.txt。Vivado 提示 Memdata 28-127，工程未采用 data2mem 后加载。已逐字比对布线后的 ROM 与 code.mem，1024 字全部相同。下载记录只验证配置完成，机械按键和显示需要现场观察。工程还提示未显式指定配置电压 CFGBVS。压缩包包含重建脚本，不含 Vivado 缓存和生成工程目录。



[10 个分日期实验工程与使用说明](labs/README.md)
