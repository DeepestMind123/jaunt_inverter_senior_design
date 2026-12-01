function PlotFocSim(simOut, options)
% PlotFocSim  Seven FOC diagnostic plots for the embedded simulation.
% Usage: PlotFocSim(simOut)
% Optional: options.PhaseCurrentIsPU = false if iPhase now logs amperes.
% Optional: options.CurrentBase = 300; use the actual normalization base.
% Optional: options.SpeedCommandIsPU = true if speedCmd is in per-unit.
% Optional: options.SpeedBase = 5500; use the actual speed base.
% Missing signals do not prevent the remaining plots from being drawn.
if nargin < 2, options = struct; end
if ~isfield(options,'PhaseCurrentIsPU'), options.PhaseCurrentIsPU = true; end
if ~isfield(options,'SpeedCommandIsPU'), options.SpeedCommandIsPU = false; end
if ~isfield(options,'CurrentBase')
    options.CurrentBase = getBase('iPhaseMax');
end
if ~isfield(options,'SpeedBase')
    options.SpeedBase = getBase('rpmMax');
end
% Commands may be in the caller workspace rather than simulation output.
cmdSpeed = []; cmdTorque = [];
try, cmdSpeed = evalin('caller','speedCmd'); catch, end
try, cmdTorque = evalin('caller','torqueCmd'); catch, end

fig = figure('Name','FOC simulation','Color','w');
layout = tiledlayout(fig,4,2,'TileSpacing','compact','Padding','compact');
ax = gobjects(7,1);
for k = 1:7
    ax(k) = nexttile(layout,k); hold(ax(k),'on'); grid(ax(k),'on');
    xlabel(ax(k),'Time (s)');
end
% 1. Speed: command, rate-limited command, actual, estimated.
if ~draw(ax(1),simOut,{'speed_ref','speedCommandRPM'},1,{'Command'},'--',[])
    scale = 1;
    if options.SpeedCommandIsPU, scale = options.SpeedBase; end
    drawRaw(ax(1),cmdSpeed,scale,{'Command'},'--',[]);
end
draw(ax(1),simOut,{'speed_ref_limited','speedRefLimitedRPM'},1,{'Limited reference'},':',[]);
draw(ax(1),simOut,{'speedActual','speed'},1,{'Actual'},'-',[]);
draw(ax(1),simOut,{'speedEstimated','speedActual1'},1,{'Estimated'},'-.',[]);
title(ax(1),'Motor speed'); ylabel(ax(1),'Speed (RPM)');
% 2. Torque: command, rate-limited command, actual.
if ~draw(ax(2),simOut,{'torque_ref','torqueCommandNm'},1,{'Command'},'--',[])
    drawRaw(ax(2),cmdTorque,1,{'Command'},'--',[]);
end
draw(ax(2),simOut,{'torque_ref_limited','torqueRefLimitedNm'},1,{'Limited reference'},':',[]);
draw(ax(2),simOut,{'torqueActual','torque'},1,{'Actual'},'-',[]);
title(ax(2),'Motor torque'); ylabel(ax(2),'Torque (Nm)');
% 3. Phase currents. Last uploaded harness logs iPhase after 1/iPhaseMax.
if ~draw(ax(3),simOut,{'iPhase_A','iabc'},1,{'Ia'},'-',1)
    scale = 1; unit = 'A';
    if options.PhaseCurrentIsPU
        if isfinite(options.CurrentBase) && options.CurrentBase > 0
            scale = options.CurrentBase;
        else
            unit = 'pu';
        end
    end
    draw(ax(3),simOut,{'iPhase'},scale,{'Ia'},'-',1);
else
    unit = 'A';
end
title(ax(3),'Phase A current'); ylabel(ax(3),['Current (' unit ')']);
% 4. Phase voltage.
draw(ax(4),simOut,{'vPhase','vabc'},1,{'Va'},'-',1);
title(ax(4),'Phase A voltage'); ylabel(ax(4),'Voltage (V)');
% 5. Modulation.
draw(ax(5),simOut,{'modWave','mod_wave'},1,{'A','B','C'},'-',[]);
title(ax(5),'Modulation waveform'); ylabel(ax(5),'Modulation');
% 6-7. DQ debug ordering verified in current_controller: Id ref, Id meas,
% Iq ref, Iq meas. Older two-column idq logs use separate idq_ref.
raw = getLog(simOut,{'idq'});
[~, y] = unpack(raw);
if size(y,2) == 4
    drawRaw(ax(6),raw,1,{'Reference'},'--',1);
    drawRaw(ax(6),raw,1,{'Measured'},'-',2);
    drawRaw(ax(7),raw,1,{'Reference'},'--',3);
    drawRaw(ax(7),raw,1,{'Measured'},'-',4);
elseif size(y,2) == 2
    drawRaw(ax(6),raw,1,{'Measured'},'-',1);
    drawRaw(ax(7),raw,1,{'Measured'},'-',2);
    draw(ax(6),simOut,{'idqRef','idq_ref'},1,{'Reference'},'--',1);
    draw(ax(7),simOut,{'idqRef','idq_ref'},1,{'Reference'},'--',2);
else
    draw(ax(6),simOut,{'idqRef','idq_ref'},1,{'Outer reference'},'--',1);
    draw(ax(7),simOut,{'idqRef','idq_ref'},1,{'Outer reference'},'--',2);
end
title(ax(6),'D-axis current'); ylabel(ax(6),'Id (A)');
title(ax(7),'Q-axis current'); ylabel(ax(7),'Iq (A)');
% Optional closed-loop status in unused tile, only if actually logged.
status = getLog(simOut,{'closedLoopEnable','clEnable'});
if ~isempty(status)
    a = nexttile(layout,8); hold(a,'on'); grid(a,'on');
    [t,y] = unpack(status);
    if ~isempty(t), stairs(a,t,y(:,1)); end
    title(a,'Closed-loop status'); ylabel(a,'Enabled'); xlabel(a,'Time (s)');
    ylim(a,[-0.1 1.1]);
    ax(end+1) = a;
end
for k = 1:7
    if isempty(findobj(ax(k),'Type','line'))
        text(ax(k),0.5,0.5,'Signal not logged','Units','normalized', ...
            'HorizontalAlignment','center');
    else
        legend(ax(k),'show','Location','best');
    end
end
linkaxes(ax,'x');
end

function v = getBase(name)
v = NaN;
try
    x = evalin('base',name);
    if isa(x,'Simulink.Parameter'), x = x.Value; end
    if isnumeric(x) && isscalar(x), v = double(x); end
catch
end
end

function raw = getLog(out,names)
raw = [];
for k = 1:numel(names)
    try
        candidate = out.get(names{k});
        if ~isempty(candidate), raw = candidate; return; end
    catch
    end
end
end

function ok = draw(a,out,names,scale,labels,style,cols)
ok = drawRaw(a,getLog(out,names),scale,labels,style,cols);
end

function ok = drawRaw(a,raw,scale,labels,style,cols)
ok = false;
[t,y] = unpack(raw);
if isempty(t) || isempty(y) || ~isfinite(scale), return; end
if ~isempty(cols)
    if max(cols) > size(y,2), return; end
    y = y(:,cols);
end
h = plot(a,t,y*scale,'LineStyle',style);
for k = 1:numel(h)
    if k <= numel(labels), h(k).DisplayName = labels{k}; end
end
ok = ~isempty(h);
end

function [t,y] = unpack(raw)
t = []; y = [];
if isempty(raw), return; end
try
    if isa(raw,'Simulink.SimulationData.Signal'), raw = raw.Values; end
    if ~isa(raw,'timeseries'), return; end
    t = double(raw.Time(:));
    d = double(raw.Data);
    if raw.IsTimeFirst
        y = reshape(d,numel(t),[]);
    else
        y = reshape(d,[],numel(t)).';
    end
catch
    t = []; y = [];
end
end
