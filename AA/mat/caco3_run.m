restartfile = 'caco3_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/caco3_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    caco33d = ncread(initfile, 'caco3');
    caco3_vec = caco33d(wet3d);
    aa.x = caco3_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_caco3, aa.x, AAparams, histParams, restartfile);

