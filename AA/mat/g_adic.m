function [gx, gv, vnorms, externalconv] = g_adic(x, fetchOutput, iter)

%based on g_age. This is not the "control" g function. In this method that will be left to the subscript of zoo 

payudir = '/home/561/ba0425/ACCESS/S_mis9e_aa';
scratchdir = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa';

outfile = fullfile(scratchdir, 'hold', 'adic_out.nc');
infile = fullfile(scratchdir, 'hold', 'adic_res.nc'); %based off how it worked in g_age, only it is done with files ripped from the restart file and then out back into the restart file.
adic_outdir = fullfile(scratchdir, 'aa_output', 'adic_output');

load('wet3d.mat');

if fetchOutput
    fprintf('getting data from %s \n', outfile)
    adic3d = ncread(outfile,'adic');
    gx = adic3d(wet3d);
else
    fprintf('submit model run for iter = %d\n', iter)
    backup = fullfile(adic_outdir, sprintf('adic.res_%04d.nc', iter));
    adic_out = x;
    adic_out3d = zeros(size(wet3d));
    adic_out3d(wet3d) = adic_out;
    if iter == 0
        copyfile(infile, backup);
    else 
        copyfile(outfile, backup);
        copyfile(outfile, infile);  %now out file doesnt get copied to the restart file and is instead copied to the alk_in file which is added to the restart in sub sub_anderson

        %we leave all the checksumming work to checksum_rename
        ncwrite(infile, 'adic', adic_out3d);
    end
    
end

vnorms = [];
externalconv = [];
gv = [];

end
