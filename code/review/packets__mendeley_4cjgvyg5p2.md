# Review packet: mendeley_4cjgvyg5p2

- cid: mendeley:4cjgvyg5p2 | family: homer_nirs | census format: nirs | device: unknown | licence: CC-BY-4.0 | census hours 23.24 | census participants 38
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_4cjgvyg5p2/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/fc1fc6c232/scripts/fnirs_bids (commit fc1fc6c232)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/fc1fc6c232/scripts/fnirs_bids/configs/mendeley_4cjgvyg5p2.json

## Gate report
```json
{
 "id": "mendeley_4cjgvyg5p2",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 1142,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 798,
   "warning:JSON_KEY_RECOMMENDED": 343,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 38,
  "ok": 38,
  "data_exact": 38,
  "n_times_ok": 38,
  "time_equal": 38,
  "mne_ok": 38
 },
 "events": {
  "expected": 14719,
  "tsv": 14719,
  "src_stim_rows": 14719,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 234,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 234,
 "bytes": 489343185,
 "subjects": 38,
 "hours": 23.241,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format nirs; formats seen {'nirs': 38, 'duplicates_by_fingerprint': 0, 'added_from_listing': 0, 'listing_copies': 0}; selected 38; ok 38; fail 0; subjects 38 (census measured 38); hours 23.241; subject rules {'regex': 38}
- errors: 0
- first and last recordings (of 38):
  - {"bids": "sub-S1001/nirs/sub-S1001_task-speechperception_nirs.snirf", "n_times_src": 54675, "n_times_out": 54675, "n_ch_src": 28, "data_exact": true, "time_equal": true, "events_src": 389, "events_tsv": 389, "events_from": "reader_stim", "fs": 25.0, "duration_s": 2187.0, "pos_dim": 2, "mne_ok": true, "notes": ["events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k", "Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted"], "types": {"NIRSCWAMPLITUDE": 28}}
  - {"bids": "sub-S1003/nirs/sub-S1003_task-speechperception_nirs.snirf", "n_times_src": 55025, "n_times_out": 55025, "n_ch_src": 28, "data_exact": true, "time_equal": true, "events_src": 389, "events_tsv": 389, "events_from": "reader_stim", "fs": 25.0, "duration_s": 2201.0, "pos_dim": 2, "mne_ok": true, "notes": ["events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k", "Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted"], "types": {"NIRSCWAMPLITUDE": 28}}
  - {"bids": "sub-S1004/nirs/sub-S1004_task-speechperception_nirs.snirf", "n_times_src": 55250, "n_times_out": 55250, "n_ch_src": 28, "data_exact": true, "time_equal": true, "events_src": 389, "events_tsv": 389, "events_from": "reader_stim", "fs": 25.0, "duration_s": 2210.0, "pos_dim": 2, "mne_ok": true, "notes": ["events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k", "Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted"], "types": {"NIRSCWAMPLITUDE": 28}}
  - {"bids": "sub-S1039/nirs/sub-S1039_task-speechperception_nirs.snirf", "n_times_src": 54225, "n_times_out": 54225, "n_ch_src": 28, "data_exact": true, "time_equal": true, "events_src": 389, "events_tsv": 389, "events_from": "reader_stim", "fs": 25.0, "duration_s": 2169.0, "pos_dim": 2, "mne_ok": true, "notes": ["events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k", "Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted"], "types": {"NIRSCWAMPLITUDE": 28}}
  - {"bids": "sub-S1040/nirs/sub-S1040_task-speechperception_nirs.snirf", "n_times_src": 54000, "n_times_out": 54000, "n_ch_src": 28, "data_exact": true, "time_equal": true, "events_src": 389, "events_tsv": 389, "events_from": "reader_stim", "fs": 25.0, "duration_s": 2160.0, "pos_dim": 2, "mne_ok": true, "notes": ["events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k", "Homer .nirs MATLAB v5", "aux channels in the source (.nirs aux) are not converted"], "types": {"NIRSCWAMPLITUDE": 28}}
- aggregates over recordings: {'data_exact': 38, 'time_equal': 38, 'mne_ok': 38, 'optodes_differ_from_first_run': 0, 'pos_dim_2': 38, 'events_from_reader_stim': 38}

## Tree (top level + first subject; tree total 234 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-S1001
- sub-S1003
- sub-S1004
- sub-S1005
- sub-S1006
- sub-S1007
- sub-S1008
- sub-S1009
- sub-S1010
- sub-S1011
- sub-S1012
- sub-S1013
- sub-S1014
- sub-S1016
- sub-S1017
- sub-S1018
- sub-S1019
- sub-S1020
- sub-S1021
- sub-S1022

## dataset_description.json
```
{
  "Name": "Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Defenderfer, Jessica"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/4cjgvyg5p2",
    "https://data.mendeley.com/datasets/4cjgvyg5p2",
    "https://doi.org/10.1016/j.neuroimage.2021.118385"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "fc1fc6c232",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/4cjgvyg5p2",
      "URL": "https://data.mendeley.com/datasets/4cjgvyg5p2"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1016/j.neuroimage.2021.118385)."
}

```
## participants.tsv
```
participant_id
sub-S1001
sub-S1003
sub-S1004
sub-S1005
sub-S1006
sub-S1007
sub-S1008
sub-S1009
sub-S1010
sub-S1011
sub-S1012
sub-S1013
sub-S1014
sub-S1016
sub-S1017
sub-S1018
sub-S1019
sub-S1020
sub-S1021
sub-S1022
sub-S1023
sub-S1024
sub-S1025
sub-S1026
sub-S1027
sub-S1028
sub-S1029
sub-S1030
sub-S1031
sub-S1032
sub-S1033
sub-S1034
sub-S1035
sub-S1036
sub-S1037
sub-S1038
sub-S1039
sub-S1040

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Defenderfer 2019; fNIRS data files for event-related vocoding/background noise study

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Data collected for article "Examining the hemodynamic response during perception of noise-vocoded speech and speech in background noise: An image-based fNIRS study" Defenderfer et

## Source

- Repository: mendeley (mendeley:4cjgvyg5p2)
- Dataset DOI: https://doi.org/10.17632/4cjgvyg5p2
- URL: https://data.mendeley.com/datasets/4cjgvyg5p2
- Creators (repository metadata): Defenderfer, Jessica
- Publication year: 2019
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1016/j.neuroimage.2021.118385 (Frontotemporal activation differs between perception of simulated cochlear implant speech and speech in background noise: An image-based fNIRS study) [paper link (confirmed, reverse;title)]

## Contents of this copy

- Recordings converted: 38 of 38 selected (nirs files in the release); subjects: 38; total duration: 23.241 h.
- fNIRS recording files found by the census, by format: {'nirs': 38}. Only the nirs files were converted.
- Tasks (BIDS task labels): speechperception.
- Wavelengths (census, nm): 690; 830.
- Signal type (census): raw CW intensity (Homer .nirs d).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 1064}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 38 converted subjects. No per-subject demographic table was found in the release, so only participant_id is given.
- Paper text on participants (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Thirty-nine adults (mean age 24.76 years, 21 females) participated in the study."
- Paper text on age range (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Participants were between the ages of 18 to 30 years old, right-handed, native English-speakers, and passed a hearing screening with auditory thresholds better "
- Paper text on mean age (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Thirty-nine adults (mean age 24.76 years, 21 females) participated in the study."
- Paper text on sex split (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Thirty-nine adults (mean age 24.76 years, 21 females) participated in the study."

## Conversion

- Homer .nirs files (MATLAB) were written to SNIRF 1.1: raw intensity `d` -> dataTimeSeries (dataType 1), `t` -> time, SD.MeasList -> measurementList, SD.Lambda -> wavelengths, SD.SrcPos/DetPos -> probe positions when non-zero, `s` onsets -> stim groups (CondNames when present). Durations are not stored in Homer `s`, so events.tsv duration is n/a.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 38 of 38 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: Homer .nirs MATLAB v5; aux channels in the source (.nirs aux) are not converted; events from rising edges of analog aux trigger rows (s is empty in the source): onset = first sample above 1.5 (source aux units); trial_type aux<k> = aux row k.

## Optode positions

- The source files store a flat 2-D probe layout (z = 0 or 2-D arrays only). optodes.tsv gives x, y of that layout with z n/a; these are layout coordinates, not anatomical positions.
- Census position class: (c) 2D layout only.

## Events

- 14719 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- Homer s is empty in these files; events are the rising edges of the analog pulse channels aux 1 and aux 2 (about 195 and 194 pulses per recording, threshold 1.5 V). The source does not label the two channels; trial_type aux1/aux2 is the column, not the stimulus condition.

## Known gaps

- The release has 38 recordings; the paper reports 39 participants..
- The condition of each trial (vocoded speech / speech in noise levels) is not stored in the fNIRS files..


```
## sample sub-S1001/nirs/sub-S1001_task-speechperception_nirs.json
```
{
  "TaskName": "speechperception",
  "SamplingFrequency": 25.0,
  "NIRSChannelCount": 28,
  "NIRSSourceOptodeCount": 4,
  "NIRSDetectorOptodeCount": 8,
  "RecordingDuration": 2187.0,
  "RecordingType": "continuous"
}

```
## sample sub-S1001/nirs/sub-S1001_task-speechperception_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 690	NIRSCWAMPLITUDE	S1	D1	690.0	n/a	good
S1_D2 690	NIRSCWAMPLITUDE	S1	D2	690.0	n/a	good
S2_D1 690	NIRSCWAMPLITUDE	S2	D1	690.0	n/a	good
S2_D2 690	NIRSCWAMPLITUDE	S2	D2	690.0	n/a	good
S2_D3 690	NIRSCWAMPLITUDE	S2	D3	690.0	n/a	good
S2_D5 690	NIRSCWAMPLITUDE	S2	D5	690.0	n/a	good
S3_D2 690	NIRSCWAMPLITUDE	S3	D2	690.0	n/a	good
S3_D4 690	NIRSCWAMPLITUDE	S3	D4	690.0	n/a	good
S3_D5 690	NIRSCWAMPLITUDE	S3	D5	690.0	n/a	good
S3_D6 690	NIRSCWAMPLITUDE	S3	D6	690.0	n/a	good
S4_D5 690	NIRSCWAMPLITUDE	S4	D5	690.0	n/a	good
S4_D6 690	NIRSCWAMPLITUDE	S4	D6	690.0	n/a	good
S4_D7 690	NIRSCWAMPLITUDE	S4	D7	690.0	n/a	good
S4_D8 690	NIRSCWAMPLITUDE	S4	D8	690.0	n/a	good
S1_D1 830	NIRSCWAMPLITUDE	S1	D1	830.0	n/a	good
S1_D2 830	NIRSCWAMPLITUDE	S1	D2	830.0	n/a	good
S2_D1 830	NIRSCWAMPLITUDE	S2	D1	830.0	n/a	good
S2_D2 830	NIRSCWAMPLITUDE	S2	D2	830.0	n/a	good
S2_D3 830	NIRSCWAMPLITUDE	S2	D3	830.0	n/a	good
S2_D5 830	NIRSCWAMPLITUDE	S2	D5	830.0	n/a	good
S3_D2 830	NIRSCWAMPLITUDE	S3	D2	830.0	n/a	good
S3_D4 830	NIRSCWAMPLITUDE	S3	D4	830.0	n/a	good
S3_D5 830	NIRSCWAMPLITUDE	S3	D5	830.0	n/a	good
S3_D6 830	NIRSCWAMPLITUDE	S3	D6	830.0	n/a	good
S4_D5 830	NIRSCWAMPLITUDE	S4	D5	830.0	n/a	good
S4_D6 830	NIRSCWAMPLITUDE	S4	D6	830.0	n/a	good
S4_D7 830	NIRSCWAMPLITUDE	S4	D7	830.0	n/a	good
S4_D8 830	NIRSCWAMPLITUDE	S4	D8	830.0	n/a	good

```
## sample sub-S1001/nirs/sub-S1001_task-speechperception_events.tsv
```
onset	duration	trial_type	value
40.16	n/a	aux1	1.0
357.2	n/a	aux1	1.0
361.04	n/a	aux2	1.0
366.76	n/a	aux1	1.0
370.4	n/a	aux2	1.0
375.6	n/a	aux1	1.0
379.24	n/a	aux2	1.0
383.88	n/a	aux1	1.0
388.08	n/a	aux2	1.0
393.72	n/a	aux1	1.0
397.4	n/a	aux2	1.0
402.04	n/a	aux1	1.0
405.68	n/a	aux2	1.0
411.4	n/a	aux1	1.0
415.04	n/a	aux2	1.0
420.8	n/a	aux1	1.0
424.44	n/a	aux2	1.0
429.6	n/a	aux1	1.0
433.24	n/a	aux2	1.0
437.96	n/a	aux1	1.0
441.6	n/a	aux2	1.0
446.32	n/a	aux1	1.0
449.96	n/a	aux2	1.0
455.6	n/a	aux1	1.0
459.76	n/a	aux2	1.0
464.92	n/a	aux1	1.0
468.56	n/a	aux2	1.0
473.72	n/a	aux1	1.0
477.84	n/a	aux2	1.0
483.12	n/a	aux1	1.0
488.24	n/a	aux2	1.0
493.96	n/a	aux1	1.0
497.6	n/a	aux2	1.0
502.28	n/a	aux1	1.0
506.44	n/a	aux2	1.0
511.68	n/a	aux1	1.0
515.8	n/a	aux2	1.0
520.96	n/a	aux1	1.0
524.56	n/a	aux2	1.0
529.76	n/a	aux1	1.0
534.92	n/a	aux2	1.0
540.04	n/a	aux1	1.0
543.68	n/a	aux2	1.0
548.36	n/a	aux1	1.0
553.48	n/a	aux2	1.0
558.12	n/a	aux1	1.0
561.76	n/a	aux2	1.0
566.92	n/a	aux1	1.0
570.56	n/a	aux2	1.0
575.32	n/a	aux1	1.0
578.96	n/a	aux2	1.0
583.6	n/a	aux1	1.0
587.72	n/a	aux2	1.0
592.4	n/a	aux1	1.0
596.56	n/a	aux2	1.0
601.68	n/a	aux1	1.0
605.32	n/a	aux2	1.0
611.0	n/a	aux1	1.0
616.12	n/a	aux2	1.0
620.8	n/a	aux1	1.0
625.96	n/a	aux2	1.0
631.6	n/a	aux1	1.0
636.8	n/a	aux2	1.0
642.0	n/a	aux1	1.0
645.64	n/a	aux2	1.0
651.28	n/a	aux1	1.0
654.92	n/a	aux2	1.0
660.56	n/a	aux1	1.0
664.28	n/a	aux2	1.0
669.96	n/a	aux1	1.0
673.6	n/a	aux2	1.0
678.24	n/a	aux1	1.0
682.4	n/a	aux2	1.0
701.16	n/a	aux1	1.0
705.32	n/
```
## sample sub-S1001/nirs/sub-S1001_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	0.0	0.0	n/a	n/a	n/a	n/a
S2	source	45.0	-26.0	n/a	n/a	n/a	n/a
S3	source	60.0	0.0	n/a	n/a	n/a	n/a
S4	source	90.0	0.0	n/a	n/a	n/a	n/a
D1	detector	15.0	-26.0	n/a	n/a	n/a	n/a
D2	detector	30.0	0.0	n/a	n/a	n/a	n/a
D3	detector	45.0	-16.0	n/a	n/a	n/a	n/a
D4	detector	45.0	26.0	n/a	n/a	n/a	n/a
D5	detector	75.0	-26.0	n/a	n/a	n/a	n/a
D6	detector	75.0	26.0	n/a	n/a	n/a	n/a
D7	detector	105.0	26.0	n/a	n/a	n/a	n/a
D8	detector	120.0	0.0	n/a	n/a	n/a	n/a

```
## sample sub-S1001/nirs/sub-S1001_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "Only a flat 2-D probe layout (x, y; z absent or 0) is stored in the source file; z is n/a. These are layout coordinates, not anatomical positions, so no unit is given."
}

```
