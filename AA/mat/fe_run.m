restartfile = 'fe_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/fe_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    fe3d = ncread(initfile, 'fe');
    fe_vec = fe3d(wet3d);
    aa.x = fe_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_fe, aa.x, AAparams, histParams, restartfile);
