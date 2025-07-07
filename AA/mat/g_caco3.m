function [gx, gv, vnorms, externalconv] = g_caco3(x, fetchOutput, iter)

%based on g_age. This is not the "control" g function. In this method that will be left to the subscript of zoo 

payudir = '/home/561/ba0425/ACCESS/S_mis9e_aa';
scratchdir = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa';

outfile = fullfile(scratchdir, 'hold', 'caco3_out.nc');
infile = fullfile(scratchdir, 'hold', 'caco3_res.nc'); %based off how it worked in g_age, only it is done with files ripped from the restart file and then out back into the restart file.
caco3_outdir = fullfile(scratchdir, 'aa_output', 'caco3_output');

load('wet3d.mat');

if fetchOutput
    fprintf('getting data from %s \n', outfile)
    caco33d = ncread(outfile,'caco3');
    gx = caco33d(wet3d);
else
    fprintf('submit model run for iter = %d\n', iter)
    backup = fullfile(caco3_outdir, sprintf('caco3.res_%04d.nc', iter));
    caco3_out = x;
    caco3_out3d = zeros(size(wet3d));
    caco3_out3d(wet3d) = caco3_out;
    if iter == 0
        copyfile(infile, backup);
    else 
        copyfile(outfile, backup);
        copyfile(outfile, infile);  %now out file doesnt get copied to the restart file and is instead copied to the caco3_in file which is added to the restart in sub sub_anderson

        %we leave all the checksumming work to checksum_rename                            
        ncwrite(infile, 'caco3', caco3_out3d);
    end
            
end

vnorms = [];
externalconv = [];
gv = [];

end
