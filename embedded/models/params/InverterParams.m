%% Timing
fs = 2e4; % switching frequency
outerTs = 5e-4; % outer-loop timestep
innerTs = 1/fs; % inner-loop timestep
wc = fs*2*pi/10; % cutoff frequency

%% Limits
vdcMax = makeParam(450, 'single', 'Auto'); % dc voltage bus maximum
vdcMin = makeParam(325, 'single', 'Auto'); % dc voltage bus minimum
vdcNom = makeParam(396, 'single', 'Auto'); % dc voltage bus nominal
vdcUsable_pu = makeParam(0.9, 'single', 'Auto');
vPhaseMax = makeParam(vdcNom.Value/sqrt(3), 'single', 'Auto');
dqSat = makeParam(vPhaseMax.Value*vdcUsable_pu.Value, 'single', 'Auto');
dqSat_pu = makeParam(dqSat.Value/vPhaseMax.Value, 'single', 'Auto');
idcMax = makeParam(600, 'single', 'Auto');
iPhaseMax = makeParam(300, 'single', 'Auto'); % phase current limit

%% Other
phiM = makeParam(60, 'single', 'Auto'); % phase offset
sensorlessEnable = makeParam(false, 'boolean', 'Auto');