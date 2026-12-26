% Plot the TE and TM bands computed by run_bands.sh and list the gaps.
clear; close all; figure('Color','w'); hold on; f = {'res/tri-holes-te.dat','res/tri-holes-tm.dat'}; col = 'rb'; nm = {'TE','TM'};
for i = 1:2
    assert(isfile(f{i}),'run ./run_bands.sh first (needs MPB)'); w = read_mpb(f{i}); h(i,:) = plot(0:size(w,2)-1,w,[col(i) '-o'],'LineWidth',1.3,'MarkerSize',3); %#ok<SAGROW>
    for b = 1:size(w,1)-1, lo = max(w(b,:)); hi = min(w(b+1,:)); if hi > lo+1e-3, fprintf('%s gap above band %d: %.4f - %.4f\n',nm{i},b,lo,hi); end, end
end
n = (size(w,2)-1)/3; set(gca,'XTick',n*(0:3),'XTickLabel',{'\Gamma','M','K','\Gamma'},'Box','on'); xlim([0 3*n]); grid on; ylabel('\omega a / 2\pic'); legend(h(:,1),nm); saveas(gcf,'bands.png');
