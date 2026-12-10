function res = runSim(cfg)

if nargin < 1, cfg = struct(); end
if ~isfield(cfg, 'saveWav') || isempty(cfg.saveWav), cfg.saveWav = false; end

p   = afc.params();
sig = afc.loadSignal(cfg.source, cfg.rir, p);
N   = numel(sig.v);
h   = sig.h;
v   = sig.v;
y   = sig.y;

algo = afc.alg.pemCipnlms(p, N);

mis  = zeros(N, 1);
msg  = zeros(N, 1);
kmsg = zeros(N, 1);
e    = zeros(N, 1);
dseq = zeros(N, 1);

tStart = tic;
for i = p.order : N
    c.i    = i;
    c.x    = y(i : -1 : i - p.order + 1);
    c.ywin = y(i : -1 : i - 20);
    c.f    = h' * c.x;
    c.d    = c.f + v(i);
    dseq(i) = c.d;
    c.dwin = dseq(i : -1 : i - 20);

    [~, e(i)] = algo.advance(c);

    w = algo.weights();
    mis(i)  = norm(w - h, 2) / norm(h, 2);
    msg(i)  = max(abs(w - h));
    kmsg(i) = max(abs(h));
end
res.elapsedSec = toc(tStart);

m = afc.metrics();
res.mis   = mis;
res.msg   = msg;
res.kmsg  = kmsg;
res.error = e;
res.misDb = m.cleanMis(m.misDb(mis));
res.asgDb = m.cleanAsg(m.asgDb(msg, kmsg));

res.source = cfg.source;
res.rir    = cfg.rir;
res.fs     = p.fs;
res.order  = p.order;

if cfg.saveWav
    if ~isfield(cfg, 'outDir') || isempty(cfg.outDir)
        root = fileparts(fileparts(mfilename('fullpath')));
        cfg.outDir = fullfile(root, 'results', 'audio');
    end
    if ~isfolder(cfg.outDir), mkdir(cfg.outDir); end
    tag = sprintf('%s_%s', erase(cfg.source, '.wav'), erase(cfg.rir, '.wav'));
    res.wavPath = fullfile(cfg.outDir, ['PEMCIPNLMS_' tag '.wav']);
    audiowrite(res.wavPath, e, p.fs, 'BitsPerSample', 32);
end
end
