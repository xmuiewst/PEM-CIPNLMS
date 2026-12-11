# PEM-CIPNLMS

MATLAB implementation of the PEM-CIPNLMS adaptive filtering algorithm.

This project is the open-source code for the paper: https://doi.org/10.11684/j.issn.1000-310X.2026.01.028

Sentong Wang, Zhi Quan, Zhengzhou University.

## Requirements

- MATLAB R2019b or later
- Signal Processing Toolbox (requires `levinson` and `xcorr`)

## Project Layout

```
PEM-CIPNLMS/
├── +afc/
│   ├── params.m          parameter configuration
│   ├── metrics.m         MIS / ASG computation
│   ├── loadSignal.m      signal loading and closed-loop setup
│   ├── resolveAudio.m    audio file resolution
│   ├── runSim.m          simulation main loop
│   ├── plotMisAsg.m      result plotting
│   └── +alg/
│       ├── PemState.m    pre-whitening state
│       └── pemCipnlms.m  algorithm implementation
├── scripts/
│   ├── run_cases.m       run all four cases
│   └── benchmark_one.m   timing test for a single case
├── data/audio/           audio data
└── results/              output directory (created automatically)
```

## Running

### Run All Cases

From the project root:

```matlab
addpath(fullfile(pwd, 'scripts'));
run_cases
```

From the command line:

```bash
matlab -batch "addpath(fullfile(pwd,'scripts')); run_cases"
```

Four cases run in sequence. Each one produces:

- `results/result_<case name>.mat` — full result data
- `results/mis_asg_<case name>.png` — MIS and ASG curves
- `results/audio/PEMCIPNLMS_<case name>.wav` — residual error audio

Each case combines an input signal with a feedback path:

| Case | Input signal | Feedback path |
|---|---|---|
| `case_a_speech` | speech.wav | rir_case_a.wav |
| `case_a_music` | music.wav | rir_case_a.wav |
| `case_b_speech` | speech.wav | rir_case_b.wav |
| `case_b_music` | music.wav | rir_case_b.wav |

### Select a Subset

```matlab
run_cases('speech')   % runs case_a_speech and case_b_speech
run_cases('music')    % runs case_a_music and case_b_music
```

### Single Case

```matlab
addpath(pwd);

cfg.source  = 'speech.wav';
cfg.rir     = 'rir_case_a.wav';
cfg.saveWav = false;

res = afc.runSim(cfg);

plot(res.misDb);
plot(res.asgDb);
```

`cfg` fields:

| Field | Description | Default |
|---|---|---|
| `source` | input signal file name, under `data/audio/` | required |
| `rir` | feedback path file name, under `data/audio/` | required |
| `saveWav` | export residual error audio | `false` |
| `outDir` | audio output directory | `results/audio/` |

Returned `res` fields:

| Field | Description |
|---|---|
| `misDb` | misalignment curve in dB, same length as the signal |
| `asgDb` | additional state gain curve in dB |
| `error` | residual error signal |
| `elapsedSec` | simulation time in seconds |
| `fs` | sampling rate |
| `order` | filter order |

### Timing Test

```matlab
addpath(fullfile(pwd, 'scripts'));
benchmark_one
```

### Plotting

```matlab
afc.plotMisAsg(res, 'output.png', 'my run');
```

The second argument is the output path; pass an empty value to skip saving.
The third argument is the title prefix and may be omitted.

## Parameters

All parameters live in `+afc/params.m`:

| Parameter | Description | Value |
|---|---|---|
| `p.fs` | sampling rate | 16000 |
| `p.order` | adaptive filter order | 512 |
| `p.arOrder` | AR model order for pre-whitening | 20 |
| `p.arPeriod` | AR coefficient update interval in iterations | 512 |
| `p.delaySec` | forward path delay in seconds | 0.001 |
| `p.forwardGainDB` | forward path gain in dB | 10 |
| `p.rirStart` | starting sample for feedback path extraction | 58 |
| `p.alpha` | step size parameter | 0.05 |
| `p.beta` | small positive constant to avoid division by zero | 1e-4 |
| `p.p` | proportionality control parameter | 0.01 |
| `p.gamma` | small positive constant in the proportional term | 1e-3 |
| `p.alpha0` | small step size | 1e-3 |
| `p.alpha1` | large step size | 1e-1 |
| `p.Delta` | convex combination mixing parameter | 1e-2 |

## Using Your Own Audio

Place your files in `data/audio/` and set the file names in `cfg.source` and `cfg.rir`.
Files whose sampling rate differs from `p.fs` are resampled automatically.
The feedback path is truncated to `p.order` samples.

## Reference Timing

A single case (122000 samples, order 512) takes roughly 5–10 seconds on MATLAB R2025b.

## License

This project is released under the MIT License. See [LICENSE](LICENSE) for the full text.

The MIT License covers the source code only. The audio files in `data/audio/` are
third-party material and are **not** covered by this license; each remains subject to
its own terms. See [data/audio/NOTICE.md](data/audio/NOTICE.md) for details.
