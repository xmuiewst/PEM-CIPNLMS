function benchmark_one()

projRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(projRoot);

cfg.source = 'speech.wav';
cfg.rir    = 'rir_case_a.wav';
res = afc.runSim(cfg);
fprintf('elapsed = %.1f s | MIS = %.3f dB | ASG = %.3f dB\n', ...
    res.elapsedSec, res.misDb(end), res.asgDb(end));
end
