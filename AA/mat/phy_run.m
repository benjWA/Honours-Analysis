restartfile = 'phy_restart.mat';
initfile = '/scratch/y99/ba0425/access-esm/archive/S_mis9e_aa/hold/phy_res.nc';

if isfile(restartfile)
    load(restartfile)
else
    fprintf('start from %s\n', initfile)
    load('wet3d.mat');
    phy3d = ncread(initfile, 'phy');
    phy_vec = phy3d(wet3d);
    aa.x = phy_vec;
end

AAparams.mMax = 10;
AAparams.itmax = 40;
histParams.ncheckpointfreq = -1;
[xsol,iter,aa] = AndersonAcceleration(@g_phy, aa.x, AAparams, histParams, restartfile);
