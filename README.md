[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000781-blue)](https://doi.org/10.82901/nemar.nm000781)

# Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study

## Overview and scope of this NEMAR deposit

BIDS-NIRS (`BIDSVersion` `1.10.0`, SNIRF 1.1) conversion of the public functional near-infrared spectroscopy (fNIRS) release **"Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study"** (`10.17632/4cjgvyg5p2.1`, Version `1`, https://data.mendeley.com/datasets/4cjgvyg5p2/1). This release includes all `38` participants (`sub-S1001` through `sub-S1040`, with codes `S1002` and `S1015` absent in the upstream Mendeley archive) and all `38` event-related speech-perception fNIRS SNIRF recordings (`task-speechperception`, `28` channels per recording: `14` source-detector pairs across two wavelengths sampled at `25 Hz`) converted without filtering or rescaling from the upstream Homer `.nirs` files.

## Experimental paradigm (from the associated article)

Conditions and procedure below are summarised from Defenderfer et al. (2021), *NeuroImage*, https://doi.org/10.1016/j.neuroimage.2021.118385.

- **Participants**: right-handed, native English-speaking adults aged 18 to 30 years who passed a hearing screening (25 dB HL or better at 500, 1000, 2000 and 4000 Hz). The article reports 39 participants, one of whom was excluded from the group analyses, and bases its results on 38 adults. The Mendeley archive contains 38 recordings. Age and sex are not given per participant in the archive, so `participants.tsv` holds `participant_id` only.
- **Task**: participants listened to a sentence from the Hearing in Noise Test (HINT), waited for a click, and repeated the sentence aloud.
- **Trial**: 500 ms silence, 3000 ms sentence, jittered silence (500, 1500 or 2000 ms), 250 ms click, 3000 ms repetition period, then jittered silence (1000, 1500 or 2000 ms).
- **Design**: event-related, 170 trials per participant; the trials of one condition were presented together, in randomised block order, with breaks between blocks. Familiarization trials (three or six) preceded each block.

| Condition | Stimulus | Trials |
| --- | --- | --- |
| SQ | speech in quiet | 30 |
| HV | 8-channel vocoded speech (high intelligibility) | 30 |
| HN | speech in noise at +10 dB SNR (high intelligibility) | 30 |
| LN | speech in noise at -4 dB SNR (low intelligibility) | 40 |
| LV | speech in noise at +7 dB SNR, then 8-channel vocoded (low intelligibility) | 40 |

- **Hardware**: TechEn CW7 continuous-wave system with 4 sources and 8 detectors at 690 and 830 nm.
- **Optode placement**: left hemisphere, over T3, F3 and F7 of the 10-20 system (left frontal and temporal cortex). The article describes thirteen 30 mm channels and one 10 mm short-separation channel, which together are the 14 source-detector pairs stored here. `*_optodes.tsv` gives a 2D layout (`x`, `y`; `z` is `n/a`), not individually digitised 3D positions.

## Event markers and known limitations

- `*_events.tsv` lists the pulses on two auxiliary trigger channels, `aux1` (7,379 events in total, 187 to 196 per recording) and `aux2` (7,340 events in total, 186 to 194 per recording).
- The source archive does not state what `aux1` and `aux2` mark, and the files hold no condition code. The markers therefore cannot be assigned to SQ, HV, HN, LN or LV from this deposit alone, and their number per recording is larger than the 170 trials in the article.
- Every event has `value` `1.0`, and onsets are in seconds from the start of the recording.
- Event durations are `n/a` because the source marks onsets only.

## Source and citation

- **Source title**: Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study
- **Source dataset DOI**: https://doi.org/10.17632/4cjgvyg5p2.1
- **Source URL**: https://data.mendeley.com/datasets/4cjgvyg5p2/1
- **Pinned source version**: `1`
- **Creators (repository metadata)**: Defenderfer, Jessica
- **Licence**: `CC-BY-4.0` (full official text in `LICENSE`)
- **How to cite**: Please cite Defenderfer, J. et al. (2021), *NeuroImage*, https://doi.org/10.1016/j.neuroimage.2021.118385, and Defenderfer, Jessica (2019), "Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study" (Mendeley Data Version 1, https://doi.org/10.17632/4cjgvyg5p2.1).

## Dataset summary (measured at HEAD)

- **Modality**: Raw continuous-wave functional near-infrared spectroscopy (`DatasetType: "raw"`, `nirs`, SNIRF 1.1)
- **Participants**: `38` (`sub-S1001`..`sub-S1040`, 0 BIDS session levels; `participants.tsv` column: `participant_id`; see the paradigm section for the participant count in the article)
- **SNIRF recordings**: `38` recordings (`1` run per participant; `23.24` hours total)
- **BIDS task label**: `speechperception` (`task-speechperception`; events in `*_events.tsv` capture rising edges of analog auxiliary trigger channels `aux1` and `aux2` from the Homer `.nirs` files)
- **Channels per recording**: `28` optical `NIRSCWAMPLITUDE` channels per recording (`14` source-detector pairs x `2` wavelengths)
- **Sampling frequency**: `25 Hz` (`25.0 Hz`)
- **Header acquisition dates (`MeasurementDate`)**: `unknown` (scrubbed so no day-level acquisition dates are retained)

## Licence and ethics

- **Licence**: Distributed under `CC-BY-4.0`, matching the open licence of the upstream Mendeley Data release (`LICENSE`).
- **Ethics**: `"The Institutional Review Board of the University of Tennessee Knoxville approved the experimental protocol and plan of research."` (verbatim from Defenderfer et al., 2021, *NeuroImage*, `doi:10.1016/j.neuroimage.2021.118385`). The article also states: "All participants completed a consent form, handedness questionnaire, and demographic inventory prior to the experiment."

## Conversion, derivatives, and files not included

- Continuous-wave optical time-series samples (`d`), time vectors (`t`), optode/probe coordinates (`SD`), and auxiliary pulse event onsets (`aux1`/`aux2`) were converted from Homer `.nirs` to BIDS-NIRS SNIRF 1.1 without filtering, resampling, or rescaling (`code/` holds the sanitized conversion, pipeline, paper-match, processing, and QC scripts).
- `derivatives/neuralreport/` contains the 4-file automated BIDS quality-control summary (`dataset_description.json`, `README.md`, `summary.json`, and `report.html`), and `derivatives/fnirs-montage/` holds optode and channel montage tables.
- The original Homer `.nirs` files are not included in this copy. They are available from the source record (https://data.mendeley.com/datasets/4cjgvyg5p2/1). To re-run `code/conversion/run.sh`, download them first into the input folder named in the header of that script.
- `code/paper_match/MATCH.md` compares the deposit with the article, fact by fact.

Note: Any timestamps in `derivatives/neuralreport/` or `code/` reflect automated QC processing or upstream retrieval times, not participant recording dates.

## Directory layout

```text
nm000781/
├── dataset_description.json
├── README
├── CHANGES
├── LICENSE
├── participants.tsv
├── participants.json
├── task-speechperception_events.json
├── sub-S1001/ .. sub-S1040/      # 38 participant directories (S1002 and S1015 absent upstream)
│   └── nirs/                     # 38 runs: *_nirs.snirf, *_nirs.json, *_channels.tsv, *_events.tsv, *_coordsystem.json, *_optodes.tsv
├── derivatives/
│   ├── fnirs-montage/            # Optode and channel montage coordinate tables
│   └── neuralreport/             # dataset_description.json, README.md, summary.json, report.html
└── code/                         # Sanitized conversion, pipeline, paper_match, processing, and QC scripts
```
