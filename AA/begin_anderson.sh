#!/bin/bash
#PBS -P YOUR
#PBS -q express
#PBS -l walltime=0:10:00
#PBS -l ncpus=1
#PBS -l mem=16GB
#PBS -l storage=gdata/hh5+gdata/YOURGROUP+scratch/YOURGROUP+gdata/vk83
#PBS -l wd
#PBS -j oe
#PBS -l software=matlab_unsw

module load matlab
module load matlab_licence

scratchdir=/scratch/YOURGROUP/<userID>/access-esm/archive/experiment #You will need to change this accordingly for your experiment
cd ${scratchdir}

# This will start the first iteration of Wombat run (which will intern start g_wombat which will payu run -n 10)

cd ${scratchdir}/anderson
matlab -nosplash -nojvm -singleCompThread < wombat_run.m >> $PBS_JOBID.log
# The model's config file will then call do anderson  which will be an inert file unless the iteration is a multiple of 10. 

module load conda/analysis3  
cd ${scratchdir}/aa_output
nccompress -o *nc #This section of the code may be broken now due to hh5 decomissioning, but is left in this version to accurately represent the code that was used for this project. 
