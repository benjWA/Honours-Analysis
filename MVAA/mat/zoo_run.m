restartfile = 'zoo_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/zoo_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    zoo3d = ncread(initfile, 'zoo');
    zoo_vec = zoo3d(wet3d);
    aa.x = zoo_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_zoo, aa.x, AAparams, histParams, restartfile);
