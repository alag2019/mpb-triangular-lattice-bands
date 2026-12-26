f = [tempname '.dat']; h = fopen(f,'w');
fprintf(h,'tefreqs:, k index, k1, k2, k3, kmag/2pi, te band 1, te band 2\ntefreqs:, 1, 0, 0, 0, 0, 0, 0.31\ntefreqs:, 2, 0, 0.5, 0, 0.57735, 0.2, 0.42\n'); fclose(h);
[w,k,m] = read_mpb(f); delete(f); assert(isequal(w,[0 0.2; 0.31 0.42]) && isequal(k(2,:),[0 0.5 0]) && abs(m(2)-0.57735) < 1e-12,'reader');
t = regexprep(fileread('tri-holes.ctl'),';[^\n]*',''); assert(sum(t == '(') == sum(t == ')'),'parentheses'); disp('PASS mpb-triangular-lattice-bands');
