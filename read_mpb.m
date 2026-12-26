function [w,k,kmag] = read_mpb(file)
%READ_MPB  Read the "freqs:", "tefreqs:" or "tmfreqs:" lines of an MPB output file.
%   w bands x k points (units 2*pi*c/a), k n x 3 (reciprocal-lattice basis), kmag
t = regexp(fileread(file),'(?m)^\s*\w*freqs:,\s*(\d[^\r\n]*)','tokens'); assert(~isempty(t),'no frequency lines in %s',file);
d = cell2mat(cellfun(@(c) sscanf(strrep(c{1},',',' '),'%f').',t(:),'UniformOutput',false)); k = d(:,2:4); kmag = d(:,5); w = d(:,6:end).';
end
