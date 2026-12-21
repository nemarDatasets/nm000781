VERDICT: FIX

# QA review: mendeley_4cjgvyg5p2 (mendeley:4cjgvyg5p2, Homer .nirs -> SNIRF), snapshot 4efc8a880f, config none

## Summary
The signal path and subject structure are correct: 38 files `S10xx_run01.nirs` -> 38 subjects, one run each, with
exact data, time and channel round trips (28 ch = 14 pairs x 690/830 nm, 25 Hz, raw CW intensity). The release is an
event-related study ("event-related vocoding/background noise"), yet it is deposited with 0 events. Homer `s` is
empty, but the stimulus markers are present as analog TTL pulses in `aux` columns 1 and 2: 195 and 194 pulses per
file, about 9 s apart. The README says the files "carry no event markers", which is wrong. The current
`stim_from_aux` path accepts only binary 0/1 aux, so recovering the events needs a small converter change.

## Findings

### P1
1. **Event markers in aux are dropped, and the README says there are none** (readers.py:121-133; dataset_text.py:424)
   - Evidence: in 4 sampled source files (first two and last two), `s` is all zeros (shape 1 x n_times) and `aux` has
     8 columns. Columns 1 and 2 are pulse channels at about 0.04 V baseline and 2.9 V peak. Thresholded at 1.5 V they
     give 195 and 194 rising edges per file, pulse width 0.08-0.12 s, median inter-onset about 9 s, never
     overlapping. The first column-1 pulse comes about 3.5-5 s before the first column-2 pulse, and the pattern is the
     same in all 4 files. Columns 3-8 are low-level noise (0.03-0.05 V). The gate reports `expected 0 / tsv 0`, with
     38 EVENTS_TSV_MISSING warnings. The README states: "The fNIRS files of this release carry no event markers."
     An event-related fNIRS release without its events is not usable for its stated purpose, and the statement is
     untrue.
   - Fix: NEEDS_CODE 1 (analog aux thresholding), then config `stim_from_aux: true` with `events_note`. Until then,
     at minimum replace the README statement through `events_note`/`known_gaps`: "stimulus markers are stored as
     analog pulses in aux columns 1-2 and are not converted".

### P2
2. **Task label `unknown`** (gate warning). The source title and description name the paradigm (perception of
   noise-vocoded speech and speech in background noise). Fix: `task` from the dataset title, e.g. `speechperception`
   (authors/coordinator to decide the label). It is not a file-name entity, so record the evidence in the config.
3. **Optode unit dropped although the source states it** (dataset_text.py coordsystem(), 2-D branch)
   - Evidence: SD.SpatialUnit `mm` in all sampled files, and the S1-D1 layout distance is 30 (mm). coordsystem.json
     says `NIRSCoordinateUnits: n/a`. Fix: NEEDS_CODE 2 (same as osf_ka4w3 / mendeley_ybk48nnr9z).
4. **38 vs 39 participants not stated as a gap.** The paper quoted in the README reports 39 adults. The release
   numbering skips two codes (1002, 1015) and has 38 files. Fix: `known_gaps` line ("the release has 38 recordings;
   the paper reports 39 participants").

### P3
5. Source subject codes `S1001`... are plain study codes (they match SAFE_LABEL). The `folder` rule took the whole
   stem `S1001_run01`, which is not SAFE, so the subjects were renamed to p001..p038 (order preserved). Keeping the
   source codes (`subject_regex`) would let users match subjects to the source and paper; not a correctness bug.
6. README "Original description" is cut mid-sentence ("... Defenderfer et"), and the description's article title
   differs from the confirmed paper title (the paper was presumably renamed before publication). Optional: let the
   README quote end at a sentence boundary.
7. Source `systemInfo` (timeStart/timeStop/recInfo/SDfilepath) is not carried into the SNIRF (MeasurementDate
   `unknown`). That is correct for privacy and stated generically in the README.

## Checks performed
- Packet, gate_report, conversion_report (38 recs: data_exact, time_equal, channels_equal, fs 25 Hz), participant_table.tsv
  (38 distinct source stems -> p001..p038, order preserved), forbidden_tokens (empty), census row, measure3 record.
- loadmat of 4 source files: fields SD/ml/d/t/dStd/aux/s/tdml/systemInfo; `s` empty; aux pulse statistics as above;
  SpatialUnit mm.
- Read stim_from_aux code (readers.py:121-133): it skips any aux column whose values are not exactly {0,1}, so
  setting the flag alone would still give 0 events here.
- Regex below tested on the 38 census paths (0 misses, 38 distinct).

## Not covered
- What aux columns 1 and 2 mean (stimulus onset vs response/offset). The paper methods were not read beyond the
  README quotes, so the trial_type labels proposed below are neutral (`aux1`, `aux2`) and the condition of each trial
  (vocoded/noise level) cannot be recovered from the pulses alone.
- MNE load check (coordinator). Aux columns 3-8 (not markers; presumably auxiliary analog inputs).

## NEEDS_CODE
1. readers.read_homer_nirs stim_from_aux: accept analog pulse columns. Add a config `aux_threshold` (or a midpoint
   threshold when max/min > 10), plus `aux_columns` (e.g. [1, 2]) so noise columns are not turned into events. Onset =
   rising edge, duration = pulse width or n/a. The gate's independent source count must use the same rule.
2. coordsystem(): for 2-D layouts with a stated LengthUnit, report it instead of n/a.

## PROPOSED_CONFIG
`aux_columns` and `aux_threshold` take effect only after NEEDS_CODE 1; the remaining keys work now.
```json
{
  "formats": ["nirs"],
  "subject_regex": "/?(S\\d{4})_run\\d+\\.nirs$",
  "subjects_expected": 38,
  "subjects_evidence": "38 files S1001_run01.nirs ... S1040_run01.nirs (codes 1002 and 1015 absent); paper reports 39 participants",
  "task": "speechperception",
  "stim_from_aux": true,
  "aux_columns": [1, 2],
  "aux_threshold": 1.5,
  "events_note": "Homer s is empty in these files; events are the rising edges of the analog pulse channels aux 1 and aux 2 (about 195 and 194 pulses per recording, threshold 1.5 V). The source does not label the two channels; trial_type aux1/aux2 is the column, not the stimulus condition.",
  "known_gaps": [
    "The release has 38 recordings; the paper reports 39 participants.",
    "The condition of each trial (vocoded speech / speech in noise levels) is not stored in the fNIRS files."
  ]
}
```
