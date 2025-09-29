#!/bin/bash
#PBS -P y99
#PBS -q express
#PBS -l walltime=0:30:00
#PBS -l ncpus=1
#PBS -l mem=32GB
#PBS -l storage=gdata/xp65+gdata/y99+scratch/y99+gdata/vk83
#PBS -l wd
#PBS -j oe
#PBS -l software=matlab_unsw


#This script is a modification of work by David Hutchinson.
#This script is designed to be called as a post script from config.yaml 
#NB many of the paths in this code are absolute not relative. If intergrating into another simulation check that the right paths are being used in the right places.
#This version is desgined to work after restart500. You must modify this script if using a different restart point (e.g 100 or 000)
set -e #set e is important as otherwise this script can blast your data
scratchdir=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa #where our restart files are
payudir=/home/561/ba0425/ACCESS/S_mis9e_aa #where we payu ect.
itmax=40
cd ${scratchdir}
lastdir=`ls -d restart* | tail -1`
cd aa_output/adic_output
lastiter=`ls adic.res_* | tail -1`
cd ${scratchdir} 
it=${lastiter: -5:2}
#If itmax has been reached, exit process.
if [ ${it} = ${itmax} ]; then
    echo It Max Reached, Exiting
    exit 10
fi
# IF model has not completed 10 years, then do nothing.
# IF model has completed 10 years, Engage acceleration Algorith
if [ ${lastdir} = restart510 ]; then
    
    #prep
    first=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/restart500/ocean/csiro_bgc.res.nc
    adic_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/adic_res.nc
    alk_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/alk_res.nc
    caco3_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/caco3_res.nc
    det_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/det_res.nc
    dic_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/dic_res.nc  #These ones are best if they are absolute paths rather than relative paths
    fe_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/fe_res.nc     
    no3_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/no3_res.nc #these files are used to initiate AA under case 0 (or missing restart.mat)
    o2_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/o2_res.nc   #Under normal AA they are just overwritten by the g_functions and are then used to overwrite the bgc_restart file  
    phy_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/phy_res.nc
    zoo_res=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/zoo_res.nc
    #repeat for last
    last=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/restart510/ocean/csiro_bgc.res.nc
    adic_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/adic_out.nc
    alk_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/alk_out.nc
    caco3_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/caco3_out.nc
    det_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/det_out.nc
    dic_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/dic_out.nc
    fe_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/fe_out.nc
    no3_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/no3_out.nc
    o2_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/o2_out.nc
    phy_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/phy_out.nc
    zoo_out=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/zoo_out.nc
    # #bgc_restart needs to be any restart file other than restart 500, It cannot be restart500 as this will result in a checksum failure (see checksum_rename.m) 
    bgc_restart=/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/restart510/ocean/csiro_bgc.res.nc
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
    # #Extract tracers
    ncks -v adic $last $adic_out
    ncks -v alk $last $alk_out
    ncks -v caco3 $last $caco3_out
    ncks -v det $last $det_out
    ncks -v dic $last $dic_out
    ncks -v fe $last $fe_out
    ncks -v no3 $last $no3_out
    ncks -v o2 $last $o2_out
    ncks -v phy $last $phy_out
    ncks -v zoo $last $zoo_out 
    cd ${scratchdir}/anderson
    # #Begin acceleration proccess
    module load matlab #only needs to be done once
    module load matlab_licence #only needs to be done once
    #module load conda/analysis3 #this only needs to be done once
    matlab -nosplash -nojvm -singleCompThread < adic_run.m >> $PBS_JOBID.log #these are what actually get anderson acceleration to run
    sleep 3 
    cd ${scratchdir}/aa_output/adic_output
    #alk
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < alk_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/alk_output
    #caco3
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < caco3_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/caco3_output
    #det
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < det_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/det_output
    #dic
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < dic_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/dic_output
    #fe
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < fe_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/fe_output
    #no3
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < no3_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/no3_output
    #o2
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < o2_run.m >> $PBS_JOBID.log
    sleep 3
    cd ${scratchdir}/aa_output/o2_output
    #phy
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < phy_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/phy_output
    #zoo
    cd ${scratchdir}/anderson
    sleep 1
    matlab -nosplash -nojvm -singleCompThread < zoo_run.m >> $PBS_JOBID.log 
    sleep 3
    cd ${scratchdir}/aa_output/zoo_output
    #checksums
    # ##Overwrite bgc
    ncks -A -v adic $adic_res $bgc_restart #this takes the accelerated bgc and puts it into the restart file
    ncks -A -v alk $alk_res $bgc_restart
    ncks -A -v caco3 $caco3_res $bgc_restart #note that this happens *after* bgc_restart has had its variables extracted
    ncks -A -v det $det_res $bgc_restart
    ncks -A -v dic $dic_res $bgc_restart
    ncks -A -v fe $fe_res $bgc_restart
    ncks -A -v no3 $no3_res $bgc_restart
    ncks -A -v o2 $o2_res $bgc_restart
    ncks -A -v phy $phy_res $bgc_restart
    ncks -A -v zoo $zoo_res $bgc_restart
    #trick the model into running
    cd ${scratchdir}/anderson
    matlab -nosplash -nojvm -singleCompThread < checksum_rename.m >> $PBS_JOBID.log 
    
    cd ${scratchdir}
    cp ${bgc_restart} ${first} #take accelerated and put into restart 500. 
    
    #clean out the 10 year cycle
    rm -r restart50[123456789] output50[123456789] output510 restart510 #clean 
    cd hold
    #clean out the hold files (could also rename them if you want to keep them for diagnostic purposes)
    rm *.nc #a little bit scary calling rm, this is why I have set -e, so the code doesnt blast my data if it misruns
    #Now Run the model for another 10 years. ''
    cd ${payudir}
    payu run -n 10 #The Zoo g function is the control g function. 

fi
