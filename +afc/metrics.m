function m = metrics()

m.misDb = @(mis) 10*log10(mis);
m.asgDb = @(msg, kmax) 20*log10(kmax ./ msg);

m.cleanMis = @(v) maskInvalid(v, 'mis');
m.cleanAsg = @(v) maskInvalid(v, 'asg');
end

function v = maskInvalid(v, kind)
switch kind
    case 'mis'
        v(v > 0 | isinf(v) | isnan(v)) = 0;
    case 'asg'
        v(v < 0 | isinf(v) | isnan(v)) = 0;
end
end
