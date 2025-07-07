restartfile = 'alk_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/alk_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    alk3d = ncread(initfile, 'alk');
    alk_vec = alk3d(wet3d);
    aa.x = alk_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_alk, aa.x, AAparams, histParams, restartfile);
