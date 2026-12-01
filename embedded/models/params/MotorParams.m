%% Physical Characteristics
rs = makeParam(.00225, 'single', 'Auto');
ld = makeParam(20.8e-6, 'single', 'Auto');
lq = makeParam(21.4e-6, 'single', 'Auto');
l0 = makeParam(20.3e-6, 'single', 'Auto');
n = makeParam(10, 'single', 'Auto');
pm = makeParam(.02211, 'single', 'Auto');
rotorInertia = makeParam(.0398, 'single', 'Auto');
vicousDamping = makeParam(1e-12, 'single', 'Auto');
staticFriction = makeParam(0, 'single', 'Auto');

%% Limits
iPhaseMotorMax = makeParam(650*sqrt(2), 'single', 'Auto');
iPhaseMotorSus = makeParam(330*sqrt(2), 'single', 'Auto');
tMax = makeParam(1.5*n.Value*pm.Value*iPhaseMax.Value, 'single', 'Auto');
pMax = makeParam(124000, 'single', 'Auto');
pSus = makeParam(68000, 'single', 'Auto');
rpmMax = makeParam(5500, 'single', 'Auto');
rpmDerate = makeParam(5000, 'single', 'Auto');
wMax = makeParam(rpmMax.Value*2*pi/60, 'single', 'Auto');

%% Simulation
tqLoad = makeParam(0, 'single', 'Auto');