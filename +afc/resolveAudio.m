function f = resolveAudio(name)

root = fileparts(fileparts(mfilename('fullpath')));
cand = fullfile(root, 'data', 'audio', name);
if isfile(cand)
    f = cand;
    return
end
if isfile(name)
    f = name;
    return
end
error('afc:missingAudio', 'Audio file not found: %s (expected in %s)', ...
    name, fullfile(root, 'data', 'audio'));
end
