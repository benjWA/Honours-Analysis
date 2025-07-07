#!/bin/bash
#PBS -P YOURGROUPGOESHERE
#PBS -q copyq
#PBS -l ncpus=1
#PBS -l mem=2GB
#PBS -l jobfs=1GB
#PBS -l walltime=00:10:00
#PBS -l storage=gdata/YOURGROUPGOESHERE
#PBS -l wd
#PBS -j oe
set -e 


#this script takes an ACCESS-ESM1.5 control directory and adds the relavant dirs s.t AA can be run out of it
#It does NOT add any files it only creates directories.

payudir=/home/control/dir/goes/here #The directory which contains your config.yaml file.
#please put Begin_anderson and Do_anderson into the payu dir
cd ${payudir}
cd archive 
mkdir hold
mkdir anderson
mkdir aa_output

cd aa_output
mkdir adic_outout
mkdir alk_outout
mkdir caco3_outout
mkdir det_outout
mkdir dic_outout
mkdir fe_outout
mkdir no3_outout
mkdir o2_outout
mkdir phy_outout
mkdir zoo_outout

#This script is more a way of showing people what the dir structure looks like, less a tool that will actually be useful.
