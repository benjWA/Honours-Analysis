restartfile = 'dic_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/dic_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    dic3d = ncread(initfile, 'dic');
    dic_vec = dic3d(wet3d);
    aa.x = dic_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_dic, aa.x, AAparams, histParams, restartfile);
