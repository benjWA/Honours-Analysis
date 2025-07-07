restartfile = 'adic_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/adic_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    adic3d = ncread(initfile, 'adic');
    adic_vec = adic3d(wet3d);
    aa.x = adic_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40; 
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_adic, aa.x, AAparams, histParams, restartfile);
