function p = params()

p.fs        = 16000;
p.order     = 512;
p.arOrder   = 20;
p.arPeriod  = 512;
p.loop      = 1;

p.delaySec  = 1e-3;
p.forwardGainDB = 10;

p.rirStart  = 58;

p.alpha     = 0.05;
p.beta      = 1e-4;

p.p         = 0.01;
p.gamma     = 1e-3;

p.alpha0    = 1e-3;
p.alpha1    = 1e-1;
p.Delta     = 1e-2;
end
