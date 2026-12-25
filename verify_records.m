function verify_records
% Recalculate summaries from the archived per-record results and signals.
% Run verify_records from the repository root. No files are modified.
base = fileparts(mfilename('fullpath'));
folder = fullfile(base,'supplementary_1_free_decay_records');
S = readtable(fullfile(folder,'spectral_results.csv'),'TextType','string');
assert(height(S)==9 && numel(unique(S.file))==9)
for i=1:height(S)
    r = record(fullfile(folder,S.file(i)));
    t = r.X.Data(:);
    y = r.Y.Data(:);
    assert(numel(t)==numel(y) && all(diff(t)>0) && all(isfinite(y)))
end
% Historical peak estimates, not a fresh FFT or peak selection.
f = S.primary_Hz;
a = S.secondary_to_primary_amplitude_pct;
e = S.secondary_to_primary_energy_pct;
fprintf('Supplementary Material 1 (n=9), archived estimates\n')
fprintf('Primary %.2f to %.2f Hz, amplitude ratio %.1f to %.1f %%\n',min(f),max(f),min(a),max(a))
fprintf('Energy ratio %.2f to %.2f %%, mean %.2f %%, sample SD %.2f pp\n',min(e),max(e),mean(e),std(e,0))

I = readtable(fullfile(base,'tension_index.csv'),'TextType','string','Encoding','UTF-8');
assert(height(I)==18 && numel(unique(I.tension_file))==18 && numel(unique(I.acceleration_file))==18)
fprintf('Panel   minimum N (0-5 s)   minimum N (full record)\n')
for i=1:height(I)
    r = record(fullfile(base,I.tension_file(i)));
    d = r.Description;
    assert(d.FigureNumber-1==I.figure(i) && strcmp(d.Panel,I.panel(i)))
    assert(d.FrequencyHz==I.frequency_Hz(i) && d.BiasMultiplier==I.bias_multiple(i))
    assert(isfile(fullfile(base,I.acceleration_file(i))))
    t = r.BeforePchip.X.Data(:);
    force = r.BeforePchip.Y.Data(:)*d.KgfToN;
    assert(numel(force)==numel(t) && all(isfinite(force)) && d.KgfToN==9.80665)
    fprintf('%d(%s)   %12.5f             %12.5f\n',I.figure(i),I.panel(i),min(force(t>=0 & t<=5)),min(force))
end

% The six near-root 10 Hz repeats used 0.97 Tr (0.97b in filenames).
% The other five settings used 1.00 Tr.
% Table 4 and the fourth group in Fig. 23. One vote per condition.
folder = fullfile(base,'inverse_design_data');
files = {'sdd_d10hz0.1892a0.97b','sdd_d13hz0.3784a1b','sdd_z10hz0.3a1b',...
         'sdd_z13hz0.3936a1b','sdd_g10hz0.3584a1b','sdd_g13hz0.4090a1b'};
amp = zeros(6,2);
for i=1:6
    hz = 10 + 3*(mod(i,2)==0);
    n = 1 + 5*(i==1);
    A = zeros(n,2);
    for j=1:n
        if i==1
            path = fullfile(folder,'near_root_10Hz_repeat_tests',sprintf('%s_%d.mat',files{i},j));
        else
            path = fullfile(folder,[files{i} '.mat']);
        end
        r = record(path);
        t = r.X.Data(:);
        ix = round(0.30*numel(t)):numel(t);
        phase = 2*pi*hz*t(ix)*(1:3);
        H = [ones(numel(ix),1),sin(phase),cos(phase)];
        for ch=1:2
            y = double(r.Y(ch).Data(:));
            y = y(ix);
            b = H\(y-mean(y));
            A(j,ch) = hypot(b(2),b(5));
        end
    end
    amp(i,:) = mean(A,1);
    if i==1
        fprintf('Near root 10 Hz, measured repeats (m/s^2) %s\n',sprintf(' %.2f',A(:,2)))
        fprintf('Mean %.2f, sample SD %.2f, CV %.2f %%\n',mean(A(:,2)),std(A(:,2)),100*std(A(:,2))/mean(A(:,2)))
    end
end
fprintf('Fig. 22(a-f), measured (m/s^2) %s\n',sprintf(' %.2f',amp(:,2)))
fprintf('Mean absolute relative error vs target %.1f %%, vs model %.1f %%\n',...
    100*mean(abs(amp(:,2)/40-1)),100*mean(abs(amp(:,2)./amp(:,1)-1)))
end

function r = record(path)
data = load(path);
keys = fieldnames(data);
assert(isscalar(keys))
r = data.(keys{1});
end
