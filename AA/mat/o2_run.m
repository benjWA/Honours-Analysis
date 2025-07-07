restartfile = 'o2_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/o2_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    o23d = ncread(initfile, 'o2');
    o2_vec = o23d(wet3d);
    aa.x = o2_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_o2, aa.x, AAparams, histParams, restartfile);
