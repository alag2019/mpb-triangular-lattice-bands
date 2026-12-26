#!/bin/bash
filename="tri-holes"
res_folder='res'
mpb ${filename}.ctl > ${res_folder}/${filename}.out
grep tmfreqs ${res_folder}/${filename}.out > ${res_folder}/${filename}-te.dat
grep tefreqs ${res_folder}/${filename}.out > ${res_folder}/${filename}-tm.dat