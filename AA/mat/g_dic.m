function [gx, gv, vnorms, externalconv] = g_dic(x, fetchOutput, iter)

%based on g_age. This is not the "control" g function. In this method that will be left to the subscript of zoo 

payudir = '/home/561/ba0425/ACCESS/S_mis9e_aa';
scratchdir = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa';

outfile = fullfile(scratchdir, 'hold', 'dic_out.nc');
infile = fullfile(scratchdir, 'hold', 'dic_res.nc'); %based off how it worked in g_age, only it is done with files ripped from the restart file and then out back into the restart file.
dic_outdir = fullfile(scratchdir, 'aa_output', 'dic_output');

load('wet3d.mat');

if fetchOutput
    fprintf('getting data from %s \n', outfile)
    dic3d = ncread(outfile,'dic');
    gx = dic3d(wet3d);
else
    fprintf('submit model run for iter = %d\n', iter)
    backup = fullfile(dic_outdir, sprintf('dic.res_%04d.nc', iter));
    dic_out = x;
    dic_out3d = zeros(size(wet3d));
    dic_out3d(wet3d) = dic_out;
    if iter == 0
        copyfile(infile, backup);
    else 
        copyfile(outfile, backup);
        copyfile(outfile, infile);  %now out file doesnt get copied to the restart file and is instead copied to the dic_in file which is added to the restart in sub sub_anderson

        %we leave all the checksumming work to checksum_rename
        %ncwrite(infile, 'dic', dic_out3d);
    end
          
end

vnorms = [];
externalconv = [];
gv = [];

end
