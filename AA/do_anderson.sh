#!/bin/bash
#PBS -P YOURGROUP
#PBS -q express
#PBS -l walltime=0:10:00
#PBS -l ncpus=1
#PBS -l mem=24GB
#PBS -l storage=gdata/hh5+gdata/YOURGROUP+scratch/YOURGROUP+gdata/vk83
#PBS -l wd
#PBS -j oe
#PBS -l software=matlab_unsw #you may need to find another way to get access to matlab

scratchdir=/scratch/YOURGROUP/<userID>/access-esm/archive/experiment #this will need to be changed for your experiment
cd ${scratchdir}
lastdir=`ls -d restart* | tail -1`

# IF model has not completed 10 years, then do nothing.
# IF model has completed 10 years, submit matlab job.
if [ ${lastdir} = restart510 ]; then #This will need to be changed for your experiement depending on the year that you are engaging AA from. 
    cd ${scratchdir}/anderson

    module load matlab
    module load matlab_licence 
    matlab -nosplash -nojvm -singleCompThread < wombat_run.m >> $PBS_JOBID.log

    module load conda/analysis3
    cd ${scratchdir}/aa_output
    nccompress -o *nc #this line of code may break due to hh5 decommissioning however It is left here to accuratley describe the code used in this project.
fi
