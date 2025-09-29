% make a logical mask for all ocean grid cells that are not NaN.
infile='pottempfile'; %replace this with a path to a potential temperature output file (Or some other ocean variable on the T-cells)
temp = ncread(infile, 'pot_temp');
t1 = squeeze(temp(:,:,:,1));
wet3d = ~isnan(t1);

surf2d = squeeze(wet3d(:,:,1));

save('wet3d.mat', 'wet3d', 'surf2d');
