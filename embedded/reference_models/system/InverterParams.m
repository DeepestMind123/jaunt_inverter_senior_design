%% Timing
fs = makeParam(2e4, 'single', 'Auto'); % switching frequency
outerTs = makeParam(2e-3, 'single', 'Auto'); % outer-loop timestep
innerTs = makeParam(1/fs.Value, 'single', 'Auto'); % inner-loop timestep
wc = makeParam(fs.Value*2*pi/10, 'single', 'Auto'); % cutoff frequency

%% Limits
vdcMax = makeParam(450, 'single', 'Auto'); % dc voltage bus maximum
vdcMin = makeParam(325, 'single', 'Auto'); % dc voltage bus minimum
vdcNom = makeParam(396, 'single', 'Auto'); % dc voltage bus nominal
vdcUsable_pu = makeParam(0.9, 'single', 'Auto');
vPhaseMax = makeParam(396, 'single', 'Auto');
dqSat = makeParam(vdcMax.Value/sqrt(3)*vdcUsable_pu.Value, 'single', 'Auto');
idcMax = makeParam(600, 'single', 'Auto');
iPhaseMax = makeParam(300, 'single', 'Auto'); % phase current limit



%% Other
phiM = makeParam(60, 'single', 'Auto'); % phase offset