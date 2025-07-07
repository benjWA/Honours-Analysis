#!/bin/bash
#PBS -P y99
#PBS -q express
#PBS -l walltime=0:30:00
#PBS -l ncpus=1
#PBS -l mem=32GB
#PBS -l storage=gdata/hh5+gdata/y99+scratch/y99+gdata/vk83
#PBS -l wd
#PBS -j oe
#PBS -l software=matlab_unsw
#This script gets the restart files ready for AA to happen. It (should) only need to be run once before running the AA normally.
set -e #I am scared of errors
scratchdir=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa
payudir=/home/561/ba0425/ACCESS/S_mis9e_aa
cd ${scratchdir}
lastdir=`ls -d restart* | tail -1`
#identical to Do_anderson but remoived the if statement and removed the last tracer extraction step. 
#prep
first=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/restart500/ocean/csiro_bgc.res.nc
adic_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/adic_res.nc
alk_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/alk_res.nc
caco3_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/caco3_res.nc
det_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/det_res.nc
dic_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/dic_res.nc
fe_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/fe_res.nc
no3_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/no3_res.nc
o2_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/o2_res.nc
phy_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/phy_res.nc
zoo_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/zoo_res.nc
#Extract tracers
ncks -v adic $first $adic_res
ncks -v alk $first $alk_res
ncks -v caco3 $first $caco3_res
ncks -v det $first $det_res
ncks -v dic $first $dic_res
ncks -v fe $first $fe_res
ncks -v no3 $first $no3_res
ncks -v o2 $first $o2_res
ncks -v phy $first $phy_res
ncks -v zoo $first $zoo_res
# we dont need to extract the last tracers for begin anderson since they don't exist yet and we dont need to overwrite any bgc yet

cd ${scratchdir}/anderson
#Begin acceleration proccess
module load matlab #only needs to be done once
module load matlab_licence #only needs to be done once
module load conda/analysis3 #this only needs to be done once
matlab -nosplash -nojvm -singleCompThread < adic_run.m >> $PBS_JOBID.log #This will convert adic_res into accelerated biogeochemistry, after which it will be placed back into restart file
#
cd ${scratchdir}/aa_output/adic_output
# nccompress -o *nc
#alk
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < alk_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/alk_output
# nccompress -o *nc
#caco3
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < caco3_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/caco3_output
# nccompress -o *nc
#det
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < det_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/det_output
# nccompress -o *nc
#dic
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < dic_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/dic_output
# nccompress -o *nc
#fe
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < fe_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/fe_output
# nccompress -o *nc
#no3
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < no3_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/no3_output
# nccompress -o *nc
#o2
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < o2_run.m >> $PBS_JOBID.log
cd ${scratchdir}/aa_output/o2_output
# nccompress -o *nc
#phy
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < phy_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/phy_output
# nccompress -o *nc
#zoo
cd ${scratchdir}/anderson
#
matlab -nosplash -nojvm -singleCompThread < zoo_run.m >> $PBS_JOBID.log 
#
cd ${scratchdir}/aa_output/zoo_output
# nccompress -o *nc
#since we aren't changing anything in the restart file we don't mneed to use the checksum obliterator
##Now we clean up 
cd ${scratchdir}
cd hold
rm *.nc #a little bit scary calling rm, this is why I have set -e, so the code doesnt blast my data if it misruns
#Now Run the model for another 10 years. 
cd ${payudir}
