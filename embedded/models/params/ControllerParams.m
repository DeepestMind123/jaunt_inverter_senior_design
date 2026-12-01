%% Includes
MotorParams;
InverterParams;

%% Voltage Gains
voltKp = makeParam(rotorInertia.Value*4*pi*sind(phiM.Value)*wMax.Value/tMax.Value, 'single', 'Auto');
voltKi = makeParam(rotorInertia.Value*((4*pi)^2)*cosd(phiM.Value)*wMax.Value/tMax.Value, 'single', 'Auto');

%% Current Gains
dKp = makeParam(ld.Value*wc*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');
dKi = makeParam(rs.Value*wc*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');
qKp = makeParam(lq.Value*wc*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');
qKi = makeParam(rs.Value*wc*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');

%% Low-Speed Open Loop Controller
speedOpenLoop_pu = makeParam(0.1, 'single', 'Auto');

%% DQ FF Controller
dK_ff = makeParam(wMax.Value*lq.Value*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');
qK_ff = makeParam(wMax.Value*ld.Value*iPhaseMax.Value/vPhaseMax.Value, 'single', 'Auto');
emfK_ff = makeParam(wMax.Value*pm.Value, 'single', 'Auto');