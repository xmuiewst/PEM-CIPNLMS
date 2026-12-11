# Audio Data Notice

The audio files in this directory are **third-party material**. They are not
covered by the MIT License that applies to the source code of this project.
Each file remains subject to the terms set by its original provider.

The table below records the origin of each file so that users can verify the
terms that apply to them. File names were changed when the files were added to
this repository; the original names are listed for traceability.

| File in this repo | Original name | Source | Notes |
|---|---|---|---|
| `speech.wav` | `D8_752.wav` | THCHS-30 speech corpus | resampled / used as 16 kHz input signal |
| `music.wav` | `music1.wav` | MUSAN corpus | used as 16 kHz input signal |
| `rir_case_a.wav` | `RWCP_type4_rir_p90r.wav` | RWCP real acoustic room database | real room impulse response |
| `rir_case_b.wav` | `RWCP_type4_rir_p90l.wav` | RWCP real acoustic room database | real room impulse response |

## What this means for you

- You may read, run and evaluate this repository for research and study.
- If you intend to redistribute these audio files, or to use them commercially,
  check the license of the original dataset and obtain permission if required.
- If you only want the algorithm, the MATLAB code under `+afc/` and
  `scripts/` is fully usable under the MIT License without the audio data.
  Supply your own signals by placing them in this directory and setting
  `cfg.source` and `cfg.rir` accordingly.

## Replacing the bundled audio

Nothing in the code depends on these specific files. Drop your own recordings
into this directory and point `cfg.source` / `cfg.rir` at them; any sampling
rate is accepted and will be resampled to `p.fs` automatically.
