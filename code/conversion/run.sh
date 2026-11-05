#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_4cjgvyg5p2 from sourcedata/mendeley_4cjgvyg5p2/ (converter commit fc1fc6c232).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/mendeley_4cjgvyg5p2/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/mendeley/4cjgvyg5p2). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_4cjgvyg5p2 --source "$ROOT/sourcedata/mendeley_4cjgvyg5p2" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_4cjgvyg5p2.json" --commit fc1fc6c232
