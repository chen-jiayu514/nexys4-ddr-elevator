# Nexys 4 DDR 数字逻辑与 CPU 实验

Vivado 2018.3，XC7A100T-CSG324-1。下载整个仓库并解压至短英文路径，进入日期_序号目录，双击同名 .xpr。保留同目录的源码、约束、IP 库和固件。首次打开时可在 IP Sources 中选择 Generate Output Products。

| 日期 | 01 | 02 | 03 | 04 |
|---|---|---|---|---|
| 20261202 | 开关控制 LED | 二选一多路器仿真 | | |
| 20261209 | Verilog 数字钟 | IP 原理图数字钟 | 74LS74 分频仿真 | 12 步脉冲序列 |
| 20261216 | 串口 Hello World | GPIO 开关与按键 | 两位数码管 | DDR2 内存测试 |

12 月 16 日前三项使用 MicroBlaze 和自定义寄存器。修改 C 程序后，按本机 SDK 路径调整 compile.ps1 并运行，刷新 code.mem 后重新综合。01、02 串口采用 115200 8N1。02 每秒报告 SW 值，开关控制 LED，按键输出名称。03 上板曾显示 8.8.，已修正 RAM 初始化，待复测。

04 使用 9600 8N1。打开前在 Vivado Tcl Console 中执行 set_param board.repoPaths [list {D:/path/to/20261216_04/boards}]，替换为实际路径。测试会覆盖外部 DDR2 全部 128 MiB，使用片内程序 program.elf，系统连接已检查，待综合和上板验证。
