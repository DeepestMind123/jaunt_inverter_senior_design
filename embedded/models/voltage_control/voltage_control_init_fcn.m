%% Includes
ControllerParams;

%% RateLimiter
speedOlPos_pu = makeParam(1.0, 'single', 'Auto'); % tbd
speedOlNeg_pu = makeParam(-speedOlPos_pu.Value, 'single', 'Auto'); % tbd
torquePosRate = makeParam(1.0, 'single', 'Auto'); % tbd
torqueNegRate = makeParam(-torquePosRate.Value, 'single', 'Auto'); % tbd
accelPosRate = makeParam(1.0, 'single', 'Auto'); % tbd
accelNegRate = makeParam(-accelPosRate.Value, 'single', 'Auto'); % tbd

%% Controller
speedOpenLoop_pu = makeParam(0.1, 'single', 'Auto'); % tbd