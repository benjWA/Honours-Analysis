This is meant to be the 'research ready' version of Anderson Acceleration for WOMBAT in ACCESS-ESM1.5. 
It is not the code that was used in my honours 2025 project but instead an implementation of Single Vector Anderson Acceleration based on 
the lessons learnt from this year. It has been adjusted to have less dependancy, work with xp65 rather than hh5, save outputs from the model that I believe are insightful and to be easier to use. 
It is not attempting to do acceleration any differently (e.g using weighting or damping) compared to AA in my 2025 Honours project, only to be the better implementation. 
This version does not automatically compress restart files the way that the original version does


This Directory contained two bash scripts. One is qsubbed to start the AA proccess (begin_anderson) and the other is intended to be called as a post script from the config.yaml file.

Some tips and tricks:
  Anderson Acceleration works best when the Physical system is well equilibrated, engaging AA too early causes problems. 

  Make sure to change the config.yaml file to have do_anderson.sh as the post script. This means that it will run every year however the script is written such that other than the 10th year this will not cause anything to happen

  This implementation relies on a Matlab license. If you do not have access to a Matlab liscense then it will not work. you will need to modify scripts to use and load yor matlab license. 

  When setting itmax at the start the acceleration procedure make sure that you do not underset it. it max can be changed manually but it is frustrating to do so and recquires opening a Matlab terminal and going into the
  restart files by hand. If it max is set too high then AA may autonomoulsy run for more cycles than intended however AA can be stopped manually at any time. 
  This is done by stopping the simulation and removing the post script that calls do anderso from the config.yaml file.  

This implementation recquires creation of two new drectories in the archive directory on scratch. One called 'Anderson' and another called 'aa_output'. Anderson is where all Matlab scripts and AA_restarts are stored. 
aa_output is where outputs that the implementation saves are stored. 

aa_output should received 2 sets of restart files, one that are the restart files that are passed to the accelerator once every 10 years and the other being the restart files that are passed back to the first year of the 10 year cycle that is being used by AA. In the 2025 honours project only the restart files that were passes *to* the algorithm were saved.   

These scripts can be easily modified to save other variables depending on what you are interested in howver since all variables other than biogeochemistry are reset back ther values as the start of the AA intergration there isnt much reasin to be looking at things that arent biogeochemistry. 
