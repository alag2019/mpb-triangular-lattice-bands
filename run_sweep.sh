#!/bin/bash
# Radius and dielectric-constant sweep: one pair of files per case, index in res/cases.csv
set -e
mkdir -p res; ct=1; echo "case,r,eps" > res/cases.csv
for r in $(seq 0.10 0.02 0.48); do for eps in $(seq 2 1 15); do
  echo "$ct,$r,$eps" | tee -a res/cases.csv
  mpb eps=$eps r=$r tri-holes.ctl > res/case-$ct.out
  grep tefreqs res/case-$ct.out > res/case-$ct-te.dat
  grep tmfreqs res/case-$ct.out > res/case-$ct-tm.dat
  ct=$((ct+1))
done; done
