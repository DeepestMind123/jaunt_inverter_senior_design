%% Simulation Commands
simStopTime = 5;
controlMode = false;

% Speed command (RPM)
speedCmd = timeseries([0; 0], ...
                      [0; simStopTime]);

% Torque command (Nm)
torqueCmd = timeseries([0; 100; 100], ...
                       [0; 0.5; simStopTime]);

% true = Speed control
% false = Torque control
mode = timeseries([controlMode; controlMode], ...
                  [0; simStopTime]);