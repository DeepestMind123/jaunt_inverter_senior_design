%% Includes
MotorParams;
InverterParams;

%% Voltage Gains
voltKp = makeParam(rotorInertia.Value*4*pi*sind(phiM.Value), 'single', 'Auto');
voltKi = makeParam(rotorInertia.Value*((4*pi)^2)*cosd(phiM.Value), 'single', 'Auto');

%% Current Gains
dKp = makeParam(ld.Value*wc.Value, 'single', 'Auto');
dKi = makeParam(rs.Value*wc.Value, 'single', 'Auto');
qKp = makeParam(lq.Value*wc.Value, 'single', 'Auto');
qKi = makeParam(rs.Value*wc.Value, 'single', 'Auto');

%% Low-Speed Open Loop Controller
speedOpenLoop_pu = makeParam(0.1, 'single', 'Auto');