function [gx, gv, vnorms, externalconv] = g_zoo(x, fetchOutput, iter)

%based on g_age. This is the "control" g function that submits the model at the end of the tracer sequence.  

payudir = '/home/561/ba0425/ACCESS/S_mis9e_aa';
scratchdir = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa';

outfile = fullfile(scratchdir, 'hold', 'zoo_out.nc');
infile = fullfile(scratchdir, 'hold', 'zoo_res.nc'); %based off how it worked in g_age, only it is done with files ripped from the restart file and then out back into the restart file.
zoo_outdir = fullfile(scratchdir, 'aa_output', 'zoo_output');

load('wet3d.mat');

if fetchOutput
    fprintf('getting data from %s \n', outfile)
    zoo3d = ncread(outfile,'zoo');
    gx = zoo3d(wet3d);
else
    fprintf('submit model run for iter = %d\n', iter)
    backup = fullfile(zoo_outdir, sprintf('zoo.res_%04d.nc', iter));
    zoo_out = x;
    zoo_out3d = zeros(size(wet3d));
    zoo_out3d(wet3d) = zoo_out;
    if iter == 0
        copyfile(infile, backup);
    else 
        copyfile(outfile, backup);
        copyfile(outfile, infile);  %now out file doesnt get copied to the restart file and is instead copied to the zoo_in file which is added to the restart in sub sub_anderson

        %we leave all the checksumming work to checksum_rename
        ncwrite(infile, 'zoo', zoo_out3d);
    end
           
end

vnorms = [];
externalconv = [];
gv = [];

end
