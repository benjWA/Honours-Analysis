restartfile = 'det_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/det_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    det3d = ncread(initfile, 'det');
    det_vec = det3d(wet3d);
    aa.x = det_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_det, aa.x, AAparams, histParams, restartfile);
