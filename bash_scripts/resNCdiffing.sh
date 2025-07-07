#!/bin/bash
#PBS -P y99
#PBS -q normal
#PBS -l walltime=0:40:00
#PBS -l ncpus=2
#PBS -l mem=12GB
#PBS -l storage=gdata/hh5+gdata/y99+scratch/y99+gdata/vk83
#PBS -l wd
#PBS -j oe

#This script takes csiro_bgc.res.nc files that are arranged in a series tagged with a 4 digit number and takes the difference between one resart file and the next. 
#wall time needs to be approximately 2 min for ever 10 iterations, plus a little wiggle room when run on gadi.

N=100 #set for as many as recquired
set -e
outputdir=/scratch/y99/ba0425/AA_b21_c2check/DI_dir #Change these appropiately
inputdir=/scratch/y99/ba0425/AA_b21_c2check/DI_diffs 
cd ${outputdir}

 for i in $(seq 1 ${N}); #got confused by the $usage for a bit there lol
        do
            M=$(($i-1)) #I tried my usual i-1 method before but it kept producing blank nc files... anyway this works (or appears to)
            ncdiff csiro_bgc.res_$(printf "%04d" $i).nc csiro_bgc.res_$(printf "%04d" $M).nc ${inputdir}/res_diff$(printf "%04d" $i).nc
        done 

#inputdir should now be filled with year on year changes of the form res0000
