function sig = loadSignal(source, rirName, p)

srcPath = afc.resolveAudio(source);
rirPath = afc.resolveAudio(rirName);

[v, fsV] = audioread(srcPath);
v = v(:,1);
if fsV ~= p.fs
    v = resample(v, p.fs, fsV);
end

[h, fsH] = audioread(rirPath);
h = h(:,1);
if fsH ~= p.fs
    h = resample(h, p.fs, fsH);
end
h = h(p.rirStart : p.rirStart + p.order - 1);

delaySamples = round(p.fs * p.delaySec);
g = 10^(p.forwardGainDB / 20);
y = zeros(size(v));
y(delaySamples+1:end) = v(1:end-delaySamples) * g;

sig.y = y;
sig.v = v;
sig.h = h;
sig.fs = p.fs;
sig.sourceName = source;
sig.rirName = rirName;
end
