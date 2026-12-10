function run_cases(which)

if nargin < 1 || isempty(which), which = 'all'; end

projRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(projRoot);

scen = struct( ...
    'tag',    {'case_a_speech', 'case_a_music', 'case_b_speech', 'case_b_music'}, ...
    'source', {'speech.wav',    'music.wav',     'speech.wav',    'music.wav'}, ...
    'rir',    {'rir_case_a.wav','rir_case_a.wav', 'rir_case_b.wav','rir_case_b.wav'}, ...
    'title',  {'case A', 'case A', 'case B', 'case B'});

switch lower(which)
    case 'speech', keep = [1 3];
    case 'music',  keep = [2 4];
    otherwise,     keep = 1 : numel(scen);
end

outDir = fullfile(projRoot, 'results');
if ~isfolder(outDir), mkdir(outDir); end

for s = keep
    fprintf('\n===== %s : %s / %s =====\n', scen(s).tag, scen(s).source, scen(s).rir);

    cfg.source  = scen(s).source;
    cfg.rir     = scen(s).rir;
    cfg.saveWav = true;
    cfg.outDir  = fullfile(outDir, 'audio');

    res = afc.runSim(cfg);

    fprintf('elapsed %.1f s | MIS = %.2f dB | ASG = %.2f dB\n', ...
        res.elapsedSec, res.misDb(end), res.asgDb(end));

    matFile = fullfile(outDir, ['result_' scen(s).tag '.mat']);
    save(matFile, 'res', '-v7.3');
    fprintf('Data saved: %s\n', matFile);

    afc.plotMisAsg(res, fullfile(outDir, ['mis_asg_' scen(s).tag '.png']), scen(s).title);
end
end
