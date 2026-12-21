# Camellia oleifera single-cable vibratory harvesting — data and MATLAB code

油茶单索振枝振动采收：试验数据与 MATLAB 参数辨识脚本。

Data and code supporting the paper *"Piecewise nonlinear dynamics and inverse design of
excitation parameters for single-cable vibratory harvesting of Camellia oleifera."*

## Supplementary Material 1 — Free decay at three clamping positions

[九条自由衰减记录 / Records](附件1_九组自由衰减/) · [逐条频谱结果 / Results](附件1_九组自由衰减/spectral_results.csv) · [复算脚本 / MATLAB](verify_records.m)

Three free decays were recorded at each of three positions on the same second-order branch of one tree. The file prefixes `d`, `z` and `g` identify positions, and the suffixes 1–3 identify repeats. Use each file once. The matching filenames in §1.11 refer to copies of the same records.

The CSV lists the primary peak frequency (Hz) and the secondary-to-primary amplitude and energy ratios (%). Values were transcribed from the reference values in an earlier comparison of spectral methods. The script checks the nine time series and calculates the statistics from the archived estimates. The original peak-selection routine is unavailable here. These checks do not independently reproduce the peak estimates from the waveforms.

| Quantity | Range across nine records |
|---|---:|
| Primary peak frequency | 7.79–9.38 Hz |
| Amplitude ratio | 10.2–27.7 % |
| Energy ratio | 1.05–7.65 % |

Each record has equal weight. For the nine energy ratios in percent, the mean is $\bar e=\sum_{i=1}^{9}e_i/9$ (3.75 %). The sample standard deviation is $s=\sqrt{\sum_{i=1}^{9}(e_i-\bar e)^2/8}$ (2.51 percentage points). Use the energy column directly to avoid further rounding of the displayed amplitude ratios.

## 1. 目录说明 / Contents

图表号对应当前论文。未注明“论文”的 § 编号指本页小节。主分支包含 105 个 MAT 文件（含重复存放的记录）、柔索静态拉伸记录和参数辨识脚本。三段补充视频见 [v1.2.1 发布页](https://github.com/DuanLi-Li/camellia-single-cable-harvesting/releases/tag/v1.2.1)。该版本不含后续加入的柔索静态拉伸记录（§1.13）及近根部 10 Hz 的六次复测（§1.3）。复现当前表 4 和图 22、23 时请使用 `main` 分支。

激励记录一般按 `sdd_<位置><频率>hz<幅值>a<偏置>b.mat` 命名。`d`、`z`、`g` 分别表示近根部、中间位置、近自由端。部分文件使用大写字母或省略 `hz` 中的字符。

| 符号 | 含义 |
|---|---|
| $T_{\mathrm r}$ | 电机额定转矩，2.39 N·m |
| $T_{\mathrm{ac}}/T_{\mathrm r}$ | 交变转矩幅值与额定转矩之比，通常为文件名中 `a` 前的数值 |
| $T_{\mathrm b}/T_{\mathrm r}$ | 静态偏置转矩与额定转矩之比，通常为文件名中 `b` 前的数值 |
| $T_{\mathrm{crit}}$ | 各工况的临界偏置转矩，见式（34）和式（63）的等号条件 |
| $T_{\mathrm b}/T_{\mathrm{crit}}$ | 以临界偏置为基准的比值，对应拉力文件中的 `Description.BiasMultiplier` |

### 1.1 自由衰减标定与参数辨识（论文 §4.1 / 表 1、表 2 / 图 15）

| 文件 | 位置 | 等效刚度 $k$ (N/m) |
|---|---|---|
| `自由衰减&辨识代码/sdd_928d_1~3.mat` | 近根部 | 8667.1 |
| `自由衰减&辨识代码/sdd_928z_1~3.mat` | 中间位置 | 3917.0 |
| `自由衰减&辨识代码/sdd_928g_1~3.mat` | 近自由端 | 2290.35 |

脚本：`自由衰减&辨识代码/bianshi.m`（非线性最小二乘拟合）。拟合窗口以记录中的**最高峰为起点**，
向后取 2.5 s（或至记录末尾）；初值由首峰幅值与平均峰间距给出，阻尼比初值取 2%；
仅去直流、不滤波，输出等效质量、等效阻尼与 R²。

表 1 给出静载标定结果。图 15 和表 2 使用上述九条台架自由衰减记录。逐条复算时需匹配原拟合窗口。默认窗口下的结果可能与表 2 略有差异，尤其是近根部的阻尼估计。

### 1.2 典型工况响应（论文 §4.4 / 表 3 / 图 18）

| 位置 | 7 Hz | 10 Hz | 13 Hz |
|---|---|---|---|
| 近根部 | `典型工况/sdd_d7hz0.25a0.4b.mat` | `典型工况/sdd_d10h0.2a1b.mat` | `典型工况/sdd_d13hz0.3a1b.mat` |
| 中间位置 | `典型工况/sdd_z7H0.2A0.8B.mat` | `典型工况/sdd_z10hz0.35a1.1b.mat` | `典型工况/sdd_z13hz0.35a0.95b.mat` |
| 近自由端 | `典型工况/sdd_g7hz0.2a1b.mat` | `典型工况/sdd_g10hz0.7a1b.mat` | `典型工况/sdd_g13hz0.2a1b.mat` |

每个文件含两路加速度（通道 1 为仿真、通道 2 为实测），用于计算基波幅值误差、
波形相关系数与相位差。

### 1.3 逆向设计验证（论文 §4.5 / 表 4 / 图 22、图 23）

目标基频加速度幅值为 40 m/s²，电机额定转矩为 2.39 N·m。近根部 10 Hz 六次复测采用 0.97 倍额定转矩的静态偏置，其余五个工况采用 1.00 倍额定转矩。下表按论文表 4 排列。幅值单位为 m/s²，有符号误差为（实测幅值 − 40）/ 40 × 100 %。

| 夹持位置 | 频率 (Hz) | 图 22 | 实测幅值 | 相对目标误差 | 数据来源 |
|---|---:|:---:|---:|---:|---|
| 近根部 | 13 | (b) | 45.92 | +14.8 % | [单次记录](逆推数据/sdd_d13hz0.3784a1b.mat) |
| 近根部 | 10 | (a) | **39.02** | **−2.5 %** | [六次复测](逆推数据/近根部10Hz复测/)，波形取[第 2 次](逆推数据/近根部10Hz复测/sdd_d10hz0.1892a0.97b_2.mat) |
| 中间位置 | 13 | (d) | 36.79 | −8.0 % | [单次记录](逆推数据/sdd_z13hz0.3936a1b.mat) |
| 中间位置 | 10 | (c) | 33.24 | −16.9 % | [单次记录](逆推数据/sdd_z10hz0.3a1b.mat) |
| 近自由端 | 13 | (f) | 33.34 | −16.7 % | [单次记录](逆推数据/sdd_g13hz0.4090a1b.mat) |
| 近自由端 | 10 | (e) | 37.89 | −5.3 % | [单次记录](逆推数据/sdd_g10hz0.3584a1b.mat) |

**近根部 10 Hz 复测。** 2026 年 12 月 18 日，交变转矩幅值比为 0.1892，静态偏置比为 **0.97**（2.3183 N·m）。六次复测的文件名已由 `1b` 更正为 `0.97b`，MAT 文件内容和内部变量名均未改变。预试验中通过 dSPACE 实时观察到较高预加载下的加速度响应有减弱趋势，据此选择该偏置。

**Fig. 23, fourth group (0.97–1.00 times the rated torque).** All six near-root repeats at 10 Hz used a static bias of 0.97 times the rated torque. The six filenames now use `0.97b` instead of `1b`. The MAT files and their internal variable names are unchanged. The other five conditions in Table 4 used the rated torque as the static bias.

文件 `sdd_d10hz0.1892a0.97b_1.mat` 至 `sdd_d10hz0.1892a0.97b_6.mat` 按序号对应的实测幅值为 36.33、39.32、39.38、39.73、39.51 和 39.84 m/s²。全部六次均纳入统计，均值为 39.02 m/s²，相对目标误差为 −2.5 %，样本标准差为 1.33 m/s²，变异系数为 3.41 %。图 22(a) 展示幅值最接近均值的第 2 次记录，表 4 使用六次均值。

**复算方法。** 对每条记录的仿真和实测通道分别取末段约 70 %（MATLAB 索引 `round(0.30*N):N`，`N` 为采样点数）。各通道减去该段均值后，用常数项及激励频率的第 1～3 阶正、余弦项作最小二乘拟合。基频幅值为一阶正、余弦系数的平方和开方。先按工况分别求实测和仿真幅值的均值，再计算误差。所有统计使用未舍入值，表中数值仅作显示。

**记录归属。** 原单次记录 `逆推数据/sdd_d10hz0.1892a1b.mat`（35.28 m/s²）仅作历史对照，不计入本轮复测或当前表 4、图 22、图 23。`加速度_1.0Tr/` 中的六个文件与 `逆推数据/` 根目录的六个文件相同，不重复计数。近根部 13 Hz 的原始文件名保留 0.3784，表 4 所列名义设计值为 0.3785。

### 1.4 田间原位试验（论文 §4.6 / 表 5 / 图 24、图 25）

| 文件 | 说明 |
|---|---|
| `田间实验/sdd_10_8_1~3.mat` | 田间枝条三次自由衰减标定 |
| `田间实验/sdd_2cha7hz0.2a0.7b.mat` | 田间 7 Hz（Amp 0.20，Bias 0.70） |
| `田间实验/sdd_2cha10hz0.45a0.85b.mat` | 田间 10 Hz（Amp 0.45，Bias 0.85） |

### 1.5 庞加莱映射与相图（论文 §4.2 / 图 16）

| 文件 | 工况 |
|---|---|
| `11_14新庞加莱映射数据/sdd_5H0.3A0.1B.mat` | 5 Hz，偏置不足（0.1 倍额定） |
| `11_14新庞加莱映射数据/sdd_13H0.4A0.8B.mat` | 13 Hz，偏置充足（0.8 倍额定） |

图 16(a)、(b) 对应 5 Hz，图 16(c)、(d) 对应 13 Hz。相图横轴为速度 $v_{\mathrm t}$（m/s），纵轴为相对平衡位置的位移 $x_{\mathrm t}-x_{\mathrm{eq}}$（mm）。

实测与仿真加速度均去除三次趋势，保留激励频率 0.7 ～ 8 倍的频率分量。在频域积分得到速度和位移，逆变换后分别减去各自记录最后 70 % 的均值。相图显示区间为 1 ～ 2 s。

按式（35），在相对位移为正时，取速度由正向负穿越零点的事件，在相邻采样点间线性插值得到返回位移。一个激励周期内可有多次穿越。5 Hz 工况下，实测和仿真分别得到 10 和 12 个返回点。

### 1.6 近根部 7 Hz 补充对比记录

| 文件 | 说明 |
|---|---|
| `偏置不足对比数据/sdd_d7hz0.25a0.4b.mat` | 近根部 7 Hz，偏置 0.4（与典型工况同源） |
| `偏置不足对比数据/sdd_di7HZ0.7137a1.3139b.mat` | 近根部 7 Hz，高幅值/高偏置对比 |

### 1.7 模态缩聚验证（论文 §2.1 / 补充材料 1）

九条记录来自同一棵树同一二级枝的三个夹持位置，每处重复三次。建议按 §1.11 的 `附件1_九组自由衰减/` 分组读取。`模态缩聚9组自由衰减工况/` 保留了另一套文件名，两组记录不重复计数。

### 1.8 三档偏置下的柔索拉力（论文 §4.5 / 图 19～21）

`拉力试验_三档偏置/` 包含 18 条拉力记录，文件名以 `lali.mat` 结尾。各图左列为 10 Hz，右列为 13 Hz。各行子图 (a, b)、(c, d)、(e, f) 的 $T_{\mathrm b}/T_{\mathrm{crit}}$ 依次为 1.0、1.5、2.0。

[逐图数据索引 / Tension and acceleration index](tension_index.csv) 按当前图号和子图字母列出夹持位置、频率、偏置倍数、两个文件路径及拉力采样点数。配对依据为工况，不假定两路记录的时间戳同步。

**时间范围 / Time window.** Minimum tensions are calculated from the pre-interpolation readings in kgf multiplied by 9.80665 N/kgf. The first 5 s correspond to Figs. 19–21. For Fig. 21(c) (near free end, 10 Hz, 1.5 times the critical bias), the minimum was 0.02203 N over 0–5 s and 0 N over the full record (about 30 s). The observation of positive minima in all six conditions at this bias applies to the plotted interval. The script reports both intervals.

下表按这三档的顺序列出文件名中的额定转矩归一化偏置 $T_{\mathrm b}/T_{\mathrm r}$。

| 夹持位置 | 当前图号 | 10 Hz | 13 Hz |
|---|---|---|---|
| 近根部 | 图 19 | 0.2531、0.37965、0.5062 | 0.0432、0.0648、0.0864 |
| 中间位置 | 图 20 | 0.0716、0.1074、0.1432 | 0.0621、0.09315、0.1242 |
| 近自由端 | 图 21 | 0.0081、0.01215、0.0162 | 0.0816、0.1224、0.1632 |

例如，近根部 10 Hz 的首档记录中，文件名的 0.2531 表示 $T_{\mathrm b}/T_{\mathrm r}$，而 `BiasMultiplier` 为 1.0。近根部 13 Hz 第三档文件名为 `sdd_d13hz0.37850.0864blali.mat`，幅值与偏置之间省略了 `a`。

| 字段 | 内容 |
|---|---|
| `X.Data` / `Y.Data` | 图 19～21 的 0 ～ 5 s 绘图数据，时间（s）和拉力（N）。相邻传感器更新点之间采用分段三次 Hermite 保形插值（PCHIP），仅用于显示。 |
| `BeforePchip.X.Data` / `BeforePchip.Y.Data` | 时间 (s) / 拉力 (kgf)。插值前数据。 |
| `Description` | `FigureNumber`、`Panel`、`ClampingPosition`、`FrequencyHz`、`BiasMultiplier`、`KgfToN = 9.80665` |
| `Inset` | 图 19(c) 和图 19(e) 的放大窗时间 (s) / 拉力 (N)。 |

### 1.9 三档偏置下的加速度（论文 §4.5 / 图 23）

`加速度_三档偏置/` 包含 18 条双通道记录。按位置、频率和偏置与 §1.8 匹配。部分文件名的频率写法不同，例如近自由端 13 Hz 首档为 `sdd_g130.409a0.0816b.mat`。图 23 第四组标为 **0.97–1.00 $T_{\mathrm r}$**（§1.3，共 11 条记录）。近根部 10 Hz 使用 0.97 倍额定转矩，其余五个工况使用 1.00 倍。

每组均有六个工况。蓝色箱线图以模型预测基波幅值为参考，红色箱线图以 40 m/s² 为参考。绝对相对误差为实测值与参考值之差的绝对值除以参考值，以百分数表示。

第四组中，近根部 10 Hz 的六次复测合并为一个工况。六个工况等权平均后，相对模型预测值的平均绝对相对误差为 **11.7 %**，相对设计目标的为 **10.7 %**。

### 1.10 树干与枝干夹持的冠层加速度（论文 §4.3 / 图 17）

`传递效率_树干VS枝干/` 中，`sdd_gan*` 与 `sdd_zhi*` 分别为树干与枝干夹持记录。两种夹持方式均采用 $T_{\mathrm{ac}}/T_{\mathrm r}=0.30$、$T_{\mathrm b}/T_{\mathrm r}=1.00$。

图 17(a) 取 1 ～ 9 s 区间，减去该区间均值后计算加速度均方根（RMS）。7、10、13 Hz 下，枝干夹持与树干夹持的 RMS 比值分别为 8.18、4.01 和 5.75。图 17(b)～(d) 分别给出这三个频率下的时程。

### 1.11 补充材料 1 的九条自由衰减记录

`附件1_九组自由衰减/` 中的 `sdd_d1.mat` ～ `sdd_d3.mat`、`sdd_z1.mat` ～ `sdd_z3.mat`、`sdd_g1.mat` ～ `sdd_g3.mat` 分别对应三个位置的重复测量。论文 §2.1 使用这九条记录比较主峰与次峰。表 2 的台架辨识数据另见 §1.1。

在 §1.7 的目录中，`d`、`g` 两组文件同名，`z` 组对应 `sdd_10_8_1.mat` ～ `sdd_10_8_3.mat`。后者与 §1.4 中同名的田间自由衰减文件内容一致。

### 1.12 文件内原图号与当前图号

| 仓库中的标识 | 当前论文 | 内容 |
|---|---|---|
| `Fig18_树干VS枝干对比.png` | 图 17 | 冠层加速度对比 |
| `Description.FigureNumber = 20` | 图 19 | 近根部拉力 |
| `Description.FigureNumber = 21` | 图 20 | 中间位置拉力 |
| `Description.FigureNumber = 22` | 图 21 | 近自由端拉力 |

拉力文件的 `Description.Panel` 对应当前子图字母。

### 1.13 柔索静态拉伸标定（论文 §4.1 / 图 13b）

[试件 N1 原始拉伸记录](柔索静态拉伸标定/N1.txt) 为试验机导出的制表符分隔文本（GB18030 兼容编码）。跳过空行后，第 5 行为列名，随后为 1883 个采样点。第 1 列 `Load` 为拉力（N），第 4 列 `Displacement` 为位移（mm）。

柔索的等效轴向刚度取原点与峰值载荷点之间的割线斜率。第 1661 个采样点的拉力达到峰值 435.14 N，对应的原始位移为 9.191437 mm。

为复现论文采用的刚度值，先将峰值载荷对应的位移按毫米四舍五入至小数点后四位，得到 **9.1914 mm**，再换算为 0.0091914 m。由此得到

$$
K_{\mathrm r}=\frac{435.14\thinspace\mathrm{N}}{0.0091914\thinspace\mathrm{m}}\approx 47342.08\thinspace\mathrm{N/m}.
$$

若直接使用原始位移 9.191437 mm 计算，结果为 47 341.89 N/m。两者相差约 0.19 N/m，差异来自计算前对位移的舍入。

## 2. 运行 / How to run

在仓库根目录运行 [verify_records.m](verify_records.m)，可检查补充材料 1 的逐条结果汇总、图 19～21 插值前的最小拉力、图 22 和表 4 的基波幅值，以及图 23 第四组的平均误差。该脚本只读取文件，已在 MATLAB R2024b 中测试。

```matlab
verify_records
```

**辨识脚本**

1. 把整个仓库下载到本地（Code → Download ZIP）；
2. 打开 MATLAB（R2020b 或更高，需要 Signal Processing Toolbox 的 `findpeaks`）；
3. 参数辨识：
```matlab
cd('自由衰减&辨识代码')
bianshi
```
4. 复算其他台架记录时，将脚本中的 `dataFile` 和 `k` 改为 §1.1 中相应的文件名和刚度。其余数据可按下表和 §4 的字段说明读取。

## 3. 论文图表与数据对照 / Data map

| 论文位置 | 数据来源 | 使用说明 |
|---|---|---|
| §2.1、补充材料 1 | §1.7、§1.11 | 同一枝条三个位置的频谱分析 |
| 图 12、图 13 | §1.13 | 图 12 为辨识流程，图 13(b) 使用 N1 的力–位移记录 |
| 图 14、表 1 | 论文表 1 | 枝条静载标定及三个位置的等效刚度 |
| 图 15、表 2 | §1.1 | 九条台架自由衰减记录及 `bianshi.m` |
| 图 16 | §1.5 | 加速度、相轨迹及式（35）的半截面返回点 |
| 图 17 | §1.10 | 冠层加速度 RMS 与时程 |
| 图 18、表 3 | §1.2 | 九个工况的实测与仿真响应 |
| 图 19～21 | §1.8 | 三个位置的柔索拉力 |
| 图 22、表 4 | §1.3 | 按表 4 设置偏置的六个反设计工况，近根部 10 Hz 采用六次复测 |
| 图 23 | §1.9、§1.3 | 四档偏置，每档六个工况，按工况等权统计 |
| 图 24、表 5、图 25 | §1.4、论文表 5 | 田间布置、枝条标定及两个频率下的夹持点加速度 |

## 4. 数据格式 / Data format

用 MATLAB 的 `load` 读取文件。若返回结构体中没有 `X` 字段，先取出其中的记录结构体。时间向量 `X.Data` 的单位为 s。采样率可由相邻时间差计算。

| 数据类型 | 字段与单位 |
|---|---|
| 自由衰减、冠层响应 | 单通道 `Y(1).Data`，实测加速度（m/s²） |
| 典型工况、反设计、庞加莱映射及田间激励等双通道记录 | `Y(1).Data` 为仿真加速度，`Y(2).Data` 为实测加速度（m/s²） |
| 柔索拉力（MAT v5） | `Y.Data` 为拉力（N），`BeforePchip.Y.Data` 为插值前读数（kgf），详见 §1.8 |
| 柔索静态拉伸（TXT） | 拉力（N）和位移（mm），详见 §1.13 |

论文 §4.4 在相同稳态窗口内通过谐波回归估计基波幅值和相位。幅值相对误差以仿真幅值为分母，相位差按实测相位减去仿真相位计算。图 23 采用 §1.9 所列的两种参考值。

## 5. 引用 / Citation

若使用本仓库的代码或数据，请引用本文：

> （论文信息待补：作者、题名、期刊、年、DOI）

## 6. 许可 / License

代码与数据采用 MIT 许可，见 `LICENSE`。

