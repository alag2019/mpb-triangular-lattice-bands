#!/bin/bash
filename="tri-holes"



res_folder='res'
ct=1
for rv in $(seq 0.1 0.02 0.48)
do
for ev in $(seq 2.0 1.0 15.0)
do
	echo "${ct} ${rv} ${ev}"
	mpb eps=${ev} r=${rv} ${filename}.ctl > ${res_folder}/${filename}-${ct}.out
	grep tmfreqs ${res_folder}/${filename}-${ct}.out > ${res_folder}/${filename}-${ct}-te.dat
	grep tefreqs ${res_folder}/${filename}-${ct}.out > ${res_folder}/${filename}-${ct}-tm.dat
	ct=$((ct+1))
done
done


res_folder='reskz'
ct=1
for kv in $(seq 0 0.1 1.0)
do
for rv in $(seq 0.2 0.04 0.48)
do
for ev in $(seq 2.0 1.0 15.0)
do
	echo "${ct} ${kv} ${rv} ${ev}"
	mpb kz=${kv} eps=${ev} r=${rv} ${filename}.ctl > ${res_folder}/${filename}-${ct}.out
	grep freqs ${res_folder}/${filename}-${ct}.out > ${res_folder}/${filename}-${ct}.dat
	ct=$((ct+1))
done
done
done