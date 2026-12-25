# Camellia oleifera single-cable vibratory harvesting — data and MATLAB code

Data and code supporting the paper *"Piecewise nonlinear dynamics and inverse design of
excitation parameters for single-cable vibratory harvesting of Camellia oleifera."*

## Supplementary Material 1 — Free decay at three clamping positions

[Free-decay records](supplementary_1_free_decay_records/) · [Per-record spectral results](supplementary_1_free_decay_records/spectral_results.csv) · [Verification script](verify_records.m)

Three free decays were recorded at each of three positions on the same second-order branch of one tree. The file prefixes `d`, `z` and `g` identify the near-root, middle and near-free-end positions, respectively, and the suffixes 1–3 identify repeats. Use each file once. The matching filenames in Section 1.11 refer to copies of the same records.

The CSV lists the primary peak frequency (Hz) and the secondary-to-primary amplitude and energy ratios (%). Values were transcribed from the reference values in an earlier comparison of spectral methods. The script checks the nine time series and calculates the statistics from the archived estimates. The original peak-selection routine is unavailable here. These checks do not independently reproduce the peak estimates from the waveforms.

| Quantity | Range across nine records |
|---|---:|
| Primary peak frequency | 7.79–9.38 Hz |
| Amplitude ratio | 10.2–27.7 % |
| Energy ratio | 1.05–7.65 % |

Each record has equal weight. For the nine energy ratios in percent, the mean is $\bar e=\sum_{i=1}^{9}e_i/9$ (3.75 %). The sample standard deviation is $s=\sqrt{\sum_{i=1}^{9}(e_i-\bar e)^2/8}$ (2.51 percentage points). Use the energy column directly to avoid further rounding of the displayed amplitude ratios.

## 1. Repository contents

Figure, table and equation numbers refer to the current manuscript. Section numbers preceded by "Section" refer to sections of this README. The `main` branch contains 105 MAT files (including duplicated records), the cable static-tension record and the parameter-identification script. The three supplementary videos are available on the [v1.2.1 release page](https://github.com/DuanLi-Li/camellia-single-cable-harvesting/releases/tag/v1.2.1). That release does not contain the cable static-tension record (§1.13) or the six near-root repeat tests at 10 Hz (§1.3) added later. Use the `main` branch to reproduce the current Table 4 and Figs. 22 and 23.

Excitation records are generally named `sdd_<position><frequency>hz<amplitude>a<bias>b.mat`. The position codes `d`, `z` and `g` denote the near-root, middle and near-free-end positions, respectively. Some files use uppercase letters or omit a character in `hz`.

| Symbol | Meaning |
|---|---|
| $T_{\mathrm r}$ | Rated motor torque, 2.39 N·m |
| $T_{\mathrm{ac}}/T_{\mathrm r}$ | Ratio of alternating torque amplitude to rated torque; normally the value before `a` in the filename |
| $T_{\mathrm b}/T_{\mathrm r}$ | Ratio of static bias torque to rated torque; normally the value before `b` in the filename |
| $T_{\mathrm{crit}}$ | Critical bias torque for each condition, given by the equality condition in Eqs. (34) and (63) |
| $T_{\mathrm b}/T_{\mathrm{crit}}$ | Ratio normalized by the critical bias; stored as `Description.BiasMultiplier` in the cable-tension files |

### 1.1 Free-decay calibration and parameter identification (Section 4.1; Tables 1 and 2; Fig. 15)

| Files | Position | Equivalent bending stiffness $k$ (N/m) |
|---|---|---:|
| `free_decay_identification/sdd_928d_1.mat`–`sdd_928d_3.mat` | Near-root | 8667.1 |
| `free_decay_identification/sdd_928z_1.mat`–`sdd_928z_3.mat` | Middle position | 3917.0 |
| `free_decay_identification/sdd_928g_1.mat`–`sdd_928g_3.mat` | Near-free-end | 2290.35 |

Script: `free_decay_identification/identify_parameters.m` (nonlinear least-squares fitting). The fitting window starts at the **highest peak in the record** and extends for 2.5 s (or to the end of the record). Initial values are obtained from the first-peak amplitude and the mean peak spacing; the initial damping ratio is 2 %. Only the DC offset is removed; no filtering is applied. The script outputs the equivalent mass, equivalent damping and R².

Table 1 reports the static-calibration results. Fig. 15 and Table 2 use the nine bench free-decay records listed above. Record-by-record recomputation requires the original fitting window. Results obtained with the default window may differ slightly from Table 2, especially the damping estimate near the root.

### 1.2 Response under typical operating conditions (Section 4.4; Table 3; Fig. 18)

| Position | 7 Hz | 10 Hz | 13 Hz |
|---|---|---|---|
| Near-root | `typical_operating_conditions/sdd_d7hz0.25a0.4b.mat` | `typical_operating_conditions/sdd_d10h0.2a1b.mat` | `typical_operating_conditions/sdd_d13hz0.3a1b.mat` |
| Middle position | `typical_operating_conditions/sdd_z7H0.2A0.8B.mat` | `typical_operating_conditions/sdd_z10hz0.35a1.1b.mat` | `typical_operating_conditions/sdd_z13hz0.35a0.95b.mat` |
| Near-free-end | `typical_operating_conditions/sdd_g7hz0.2a1b.mat` | `typical_operating_conditions/sdd_g10hz0.7a1b.mat` | `typical_operating_conditions/sdd_g13hz0.2a1b.mat` |

Each file contains two acceleration channels (channel 1: simulation; channel 2: measurement) and is used to calculate the fundamental-amplitude error, waveform correlation coefficient and phase difference.

### 1.3 Inverse-design verification (Section 4.5; Table 4; Figs. 22 and 23)

The target fundamental acceleration amplitude at the clamping point is 40 m/s², and the rated motor torque is 2.39 N·m. The six near-root repeat tests at 10 Hz used a static bias of 0.97 times the rated torque; the other five conditions used 1.00 times the rated torque. The table follows the order of Table 4 in the manuscript. Amplitudes are in m/s². The signed relative error is (measured amplitude − 40) / 40 × 100 %.

| Clamping position | Frequency (Hz) | Fig. 22 | Measured amplitude | Relative error vs. target | Data source |
|---|---:|---:|---:|---:|---|
| Near-root | 13 | (b) | 45.92 | +14.8 % | [Single record](inverse_design_data/sdd_d13hz0.3784a1b.mat) |
| Near-root | 10 | (a) | **39.02** | **−2.5 %** | [Six repeat tests](inverse_design_data/near_root_10Hz_repeat_tests/); waveform from [repeat 2](inverse_design_data/near_root_10Hz_repeat_tests/sdd_d10hz0.1892a0.97b_2.mat) |
| Middle position | 13 | (d) | 36.79 | −8.0 % | [Single record](inverse_design_data/sdd_z13hz0.3936a1b.mat) |
| Middle position | 10 | (c) | 33.24 | −16.9 % | [Single record](inverse_design_data/sdd_z10hz0.3a1b.mat) |
| Near-free-end | 13 | (f) | 33.34 | −16.7 % | [Single record](inverse_design_data/sdd_g13hz0.4090a1b.mat) |
| Near-free-end | 10 | (e) | 37.89 | −5.3 % | [Single record](inverse_design_data/sdd_g10hz0.3584a1b.mat) |

**Near-root repeat tests at 10 Hz.** On 18 December 2026, the alternating torque amplitude ratio was 0.1892 and the static bias ratio was **0.97** (2.3183 N·m). The six repeat-test filenames were corrected from `1b` to `0.97b`; the MAT-file contents and internal variable names were not changed. During preliminary tests, dSPACE real-time measurements showed a tendency for the acceleration response to weaken at higher preload. This bias was selected on that basis.

**Fig. 23, fourth group (0.97–1.00 times rated torque).** All six near-root repeats at 10 Hz used a static bias of 0.97 times rated torque. The six filenames now use `0.97b` instead of `1b`. The MAT files and their internal variable names are unchanged. The other five conditions in Table 4 used rated torque as the static bias.

The measured fundamental amplitudes for `sdd_d10hz0.1892a0.97b_1.mat` through `sdd_d10hz0.1892a0.97b_6.mat` are 36.33, 39.32, 39.38, 39.73, 39.51 and 39.84 m/s², respectively. All six repeats enter the statistics: the mean is 39.02 m/s², the relative error against the target is −2.5 %, the sample standard deviation is 1.33 m/s², and the coefficient of variation is 3.41 %. Fig. 22(a) shows repeat 2, whose amplitude is closest to the mean; Table 4 reports the mean of the six repeats.

**Recomputation method.** For each record, retain the final ~70 % of both the simulated and measured channels (MATLAB index `round(0.30*N):N`, where `N` is the number of samples). After subtracting the mean of this segment from each channel, fit a constant term plus sine and cosine terms at harmonics 1–3 of the excitation frequency by least squares. The fundamental amplitude is the square root of the sum of squares of the first-harmonic sine and cosine coefficients. First average the measured and simulated amplitudes across repeats within each condition, then calculate the error. All statistics use unrounded values; values in the table are rounded for display only.

**Record provenance and exclusions.** The original single record `inverse_design_data/sdd_d10hz0.1892a1b.mat` (35.28 m/s²) is retained for historical reference only and is excluded from the repeat tests and from the current Table 4, Fig. 22 and Fig. 23. The six files in `acceleration_1.0Tr/` are identical copies of the six files in the root of `inverse_design_data/` and are not counted twice. The original near-root 13 Hz filename retains 0.3784; the nominal design value listed in Table 4 is 0.3785.

### 1.4 Field in-situ tests (Section 4.6; Table 5; Figs. 24 and 25)

| File | Description |
|---|---|
| `field_experiments/sdd_10_8_1.mat`–`sdd_10_8_3.mat` | Three free-decay calibration records of the field branch |
| `field_experiments/sdd_field_branch7hz0.2a0.7b.mat` | Field excitation at 7 Hz (Amp 0.20, Bias 0.70) |
| `field_experiments/sdd_field_branch10hz0.45a0.85b.mat` | Field excitation at 10 Hz (Amp 0.45, Bias 0.85) |

### 1.5 Poincaré maps and phase portraits (Section 4.2; Fig. 16)

| File | Condition |
|---|---|
| `poincare_map_data/sdd_5H0.3A0.1B.mat` | 5 Hz, insufficient preload (0.1 times rated torque) |
| `poincare_map_data/sdd_13H0.4A0.8B.mat` | 13 Hz, sufficient preload (0.8 times rated torque) |

Fig. 16(a) and (b) correspond to 5 Hz; Fig. 16(c) and (d) correspond to 13 Hz. In each phase portrait, the horizontal axis is velocity $v_{\mathrm t}$ (m/s) and the vertical axis is displacement relative to the equilibrium position, $x_{\mathrm t}-x_{\mathrm{eq}}$ (mm).

A cubic trend is removed from both measured and simulated accelerations, and frequency components from 0.7 to 8 times the excitation frequency are retained. Velocity and displacement are obtained by frequency-domain integration, and after the inverse transform the mean of the last 70 % of each record is subtracted separately. The phase portraits are displayed for the interval from 1 to 2 s.

Following Eq. (35), a return is identified when the relative displacement is positive and the velocity crosses zero from positive to negative. The return displacement is obtained by linear interpolation between adjacent samples. Several crossings may occur within one excitation cycle. At 5 Hz, 10 returns were obtained from the measured response and 12 from the simulation.

### 1.6 Supplementary comparison records at near-root 7 Hz

| File | Description |
|---|---|
| `insufficient_preload_comparison/sdd_d7hz0.25a0.4b.mat` | Near-root, 7 Hz, bias 0.4 (same source record as the typical condition) |
| `insufficient_preload_comparison/sdd_di7HZ0.7137a1.3139b.mat` | Near-root, 7 Hz, high-amplitude/high-bias comparison |

### 1.7 Modal-condensation verification (Section 2.1; Supplementary Material 1)

The nine records were collected at three clamping positions on the same second-order branch of the same tree, with three repeats at each position. Reading them as groups in `supplementary_1_free_decay_records/` (§1.11) is recommended. `modal_condensation_nine_free_decay_cases/` retains another set of filenames; the two sets of records are not counted twice.

### 1.8 Cable tension under three preload-bias levels (Section 4.5; Figs. 19–21)

`cable_tension_three_bias_levels/` contains 18 cable-tension records whose filenames end in `_cable_tension.mat`. In these figures, the left column is 10 Hz and the right column is 13 Hz. The $T_{\mathrm b}/T_{\mathrm{crit}}$ values for panels (a, b), (c, d) and (e, f) are 1.0, 1.5 and 2.0, respectively.

The [figure-by-figure tension and acceleration index](tension_index.csv) lists, by current figure number and panel letter, the clamping position, frequency, bias multiple, both file paths and the number of tension samples. Records are paired by test condition; no synchronization of timestamps between the two record types is assumed.

**Time window.** Minimum tensions are calculated from the pre-interpolation readings in kgf multiplied by 9.80665 N/kgf. The first 5 s correspond to Figs. 19–21. For Fig. 21(c) (near-free-end, 10 Hz, 1.5 times the critical bias), the minimum was 0.02203 N over 0–5 s and 0 N over the full record (about 30 s). The observation of positive minima in all six conditions at this bias applies to the plotted interval. The script reports both intervals.

The table below lists the rated-torque-normalized bias $T_{\mathrm b}/T_{\mathrm r}$ in the filenames, in the order of the three levels.

| Clamping position | Current figure | 10 Hz | 13 Hz |
|---|---|---|---|
| Near-root | Fig. 19 | 0.2531, 0.37965, 0.5062 | 0.0432, 0.0648, 0.0864 |
| Middle position | Fig. 20 | 0.0716, 0.1074, 0.1432 | 0.0621, 0.09315, 0.1242 |
| Near-free-end | Fig. 21 | 0.0081, 0.01215, 0.0162 | 0.0816, 0.1224, 0.1632 |

For example, in the first near-root 10 Hz record, 0.2531 in the filename denotes $T_{\mathrm b}/T_{\mathrm r}$, whereas `BiasMultiplier` is 1.0. The filename of the third near-root 13 Hz record is `sdd_d13hz0.37850.0864b_cable_tension.mat`, in which the `a` between the amplitude and bias values is omitted.

| Field | Content |
|---|---|
| `X.Data` / `Y.Data` | Plotting data for 0–5 s in Figs. 19–21: time (s) and cable tension (N). Shape-preserving piecewise cubic Hermite interpolation (PCHIP) is applied between successive sensor updates for display only. |
| `BeforePchip.X.Data` / `BeforePchip.Y.Data` | Time (s) / cable tension (kgf) before interpolation. |
| `Description` | `FigureNumber`, `Panel`, `ClampingPosition`, `FrequencyHz`, `BiasMultiplier`, `KgfToN = 9.80665` |
| `Inset` | Time (s) / cable tension (N) for the enlarged windows in Fig. 19(c) and Fig. 19(e). |

### 1.9 Acceleration under three preload-bias levels (Section 4.5; Fig. 23)

`acceleration_three_bias_levels/` contains 18 two-channel records, matched to §1.8 by position, frequency and bias. Some filenames use a different frequency spelling; for example, the first near-free-end 13 Hz record is `sdd_g130.409a0.0816b.mat`. The fourth group in Fig. 23 is labeled **0.97–1.00 $T_{\mathrm r}$** (§1.3, 11 records in total). The near-root 10 Hz condition used 0.97 times rated torque; the other five conditions used 1.00 times rated torque.

Each group contains six conditions. Blue box plots use the model-predicted fundamental amplitude as the reference, and red box plots use 40 m/s² as the reference. The absolute relative error is the absolute difference between the measured value and the reference divided by the reference, expressed as a percentage.

In the fourth group, the six near-root 10 Hz repeats are combined into one condition. After equally weighting the six conditions, the mean absolute relative error is **11.7 %** against the model predictions and **10.7 %** against the design target.

### 1.10 Canopy acceleration under trunk and branch clamping (Section 4.3; Fig. 17)

In `trunk_vs_branch_canopy_acceleration/`, `sdd_trunk*` and `sdd_branch*` are the trunk-clamping and branch-clamping records, respectively. Both clamping configurations used $T_{\mathrm{ac}}/T_{\mathrm r}=0.30$ and $T_{\mathrm b}/T_{\mathrm r}=1.00$.

Fig. 17(a) uses the 1–9 s interval; after subtracting the mean over this interval, the root-mean-square (RMS) acceleration is calculated. At 7, 10 and 13 Hz, the ratios of RMS acceleration under branch clamping to that under trunk clamping are 8.18, 4.01 and 5.75, respectively. Fig. 17(b)–(d) show the corresponding time histories at these three frequencies.

### 1.11 Nine free-decay records for Supplementary Material 1

In `supplementary_1_free_decay_records/`, `sdd_d1.mat`–`sdd_d3.mat`, `sdd_z1.mat`–`sdd_z3.mat` and `sdd_g1.mat`–`sdd_g3.mat` correspond to the replicate measurements at the three positions. Section 2.1 of the manuscript uses these nine records to compare the primary and secondary spectral peaks. The bench identification data for Table 2 are given separately in §1.1.

In the directory described in §1.7, the `d` and `g` groups have the same filenames as above, while the `z` group corresponds to `sdd_10_8_1.mat`–`sdd_10_8_3.mat`. The latter files contain the same data as the identically named field free-decay files in §1.4.

### 1.12 Original figure numbers stored in files and current figure numbers

| Identifier in the repository | Current manuscript | Content |
|---|---|---|
| `Fig18_trunk_vs_branch_comparison.png` | Fig. 17 | Canopy acceleration comparison |
| `Description.FigureNumber = 20` | Fig. 19 | Near-root cable tension |
| `Description.FigureNumber = 21` | Fig. 20 | Middle-position cable tension |
| `Description.FigureNumber = 22` | Fig. 21 | Near-free-end cable tension |

`Description.Panel` in the cable-tension files corresponds to the current panel letter.

### 1.13 Cable static-tension calibration (Section 4.1; Fig. 13b)

The [raw tensile-test record for specimen N1](cable_static_tension_calibration/N1.txt) is a tab-delimited text file exported by the testing machine (GB18030-compatible encoding). After blank lines are skipped, line 5 contains the column names, followed by 1883 data points. Column 1, `Load`, is the tensile force (N), and column 4, `Displacement`, is the displacement (mm).

The equivalent axial stiffness of the cable is the secant slope between the origin and the peak-load point. The load reaches its peak of 435.14 N at sample 1661, with a raw displacement of 9.191437 mm.

To reproduce the stiffness value used in the manuscript, first round the displacement at peak load in millimetres to four decimal places, giving **9.1914 mm**, and then convert it to 0.0091914 m. This gives

$$
K_{\mathrm r}=\frac{435.14\thinspace\mathrm{N}}{0.0091914\thinspace\mathrm{m}}\approx 47342.08\thinspace\mathrm{N/m}.
$$

Using the raw displacement of 9.191437 mm directly gives 47 341.89 N/m. The two results differ by about 0.19 N/m because of rounding of the displacement before calculation.

## 2. How to run

Run [verify_records.m](verify_records.m) from the repository root to check the per-record summary for Supplementary Material 1, the pre-interpolation minimum cable tensions for Figs. 19–21, the fundamental amplitudes for Fig. 22 and Table 4, and the mean error of the fourth group in Fig. 23. The script only reads files and was tested in MATLAB R2024b.

```matlab
verify_records
```

**Parameter-identification script**

1. Download the entire repository locally (Code → Download ZIP).
2. Open MATLAB (R2020b or later; the Signal Processing Toolbox function `findpeaks` is required).
3. Run the parameter identification:
```matlab
cd('free_decay_identification')
identify_parameters
```
4. To recompute other bench records, change `dataFile` and `k` in the script to the corresponding filename and stiffness in §1.1. Other data files can be read using the field descriptions in the table below and in §4.

## 3. Manuscript figures, tables and data map

| Manuscript item | Data source | Notes |
|---|---|---|
| Section 2.1; Supplementary Material 1 | §1.7, §1.11 | Spectral analysis at three positions on the same branch |
| Figs. 12 and 13 | §1.13 | Fig. 12 shows the identification workflow; Fig. 13(b) uses the N1 force–displacement record |
| Fig. 14; Table 1 | Manuscript Table 1 | Static calibration of the branch and equivalent stiffness at the three positions |
| Fig. 15; Table 2 | §1.1 | Nine bench free-decay records and `identify_parameters.m` |
| Fig. 16 | §1.5 | Accelerations, phase trajectories and half-section return points defined by Eq. (35) |
| Fig. 17 | §1.10 | Canopy acceleration RMS and time histories |
| Fig. 18; Table 3 | §1.2 | Measured and simulated responses for the nine conditions |
| Figs. 19–21 | §1.8 | Cable tension at the three clamping positions |
| Fig. 22; Table 4 | §1.3 | Six inverse-design conditions with the biases in Table 4; six near-root repeats at 10 Hz |
| Fig. 23 | §1.9, §1.3 | Four bias groups with six equally weighted conditions each |
| Fig. 24; Table 5; Fig. 25 | §1.4; Manuscript Table 5 | Field arrangement, branch calibration and clamping-point acceleration at two frequencies |

## 4. Data format

Load MAT files with MATLAB's `load`. If the returned structure does not have an `X` field, extract the record structure contained within it first. The time vector `X.Data` is in s. The sampling rate can be computed from the difference between adjacent time values.

| Data type | Field and units |
|---|---|
| Free decay, canopy response | Single channel `Y(1).Data`, measured acceleration (m/s²) |
| Two-channel records (typical operating conditions, inverse design, Poincaré maps and field excitation) | `Y(1).Data` is simulated acceleration; `Y(2).Data` is measured acceleration (m/s²) |
| Cable tension (MAT v5) | `Y.Data` is cable tension (N); `BeforePchip.Y.Data` contains pre-interpolation readings (kgf). See §1.8. |
| Cable static tension (TXT) | Force (N) and displacement (mm). See §1.13. |

Section 4.4 of the manuscript estimates the fundamental amplitude and phase by harmonic regression over the same steady-state window. The relative amplitude error uses the simulated amplitude as the denominator, and the phase difference is measured phase minus simulated phase. Fig. 23 uses the two reference values described in §1.9.

## 5. Citation

If you use the code or data in this repository, please cite the paper:

> (Manuscript information to be added: authors, title, journal, year, DOI.)

## 6. License

The code and data are released under the MIT License; see `LICENSE`.
