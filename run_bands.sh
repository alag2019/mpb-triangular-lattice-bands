#!/bin/bash
# One structure. Usage: ./run_bands.sh [eps] [r]
set -e
eps=${1:-12}; r=${2:-0.45}; mkdir -p res
mpb eps=$eps r=$r tri-holes.ctl > res/tri-holes.out
grep tefreqs res/tri-holes.out > res/tri-holes-te.dat
grep tmfreqs res/tri-holes.out > res/tri-holes-tm.dat
grep Gap res/tri-holes.out || true
