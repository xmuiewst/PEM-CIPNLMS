function plotMisAsg(res, outPng, titlePrefix)

if nargin < 3, titlePrefix = ''; end

color = [231 98 84]./255;
idx   = 1 : 5000 : numel(res.misDb);

fig = figure('Position', [100 100 900 620], 'Color', 'w');

subplot(2,1,1); hold on; box on; grid on;
plot(res.misDb, '-+', 'Color', color, 'LineWidth', 1, ...
    'MarkerIndices', idx, 'MarkerSize', 7);
ylabel('MIS/dB'); xlabel('Iterations');
title([titlePrefix ' Misalignment']);
axis tight;

subplot(2,1,2); hold on; box on; grid on;
plot(res.asgDb, '-+', 'Color', color, 'LineWidth', 1, ...
    'MarkerIndices', idx, 'MarkerSize', 7);
ylabel('ASG/dB'); xlabel('Iterations');
title([titlePrefix ' Additional State Gain']);
axis tight;

if nargin >= 2 && ~isempty(outPng)
    exportgraphics(fig, outPng, 'Resolution', 200);
    fprintf('Figure saved: %s\n', outPng);
end
end
