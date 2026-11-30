classdef SupervisorStates < Simulink.IntEnumType
    enumeration
        startup     (0)
        idle        (1)
        precharge   (2)
        alignment   (3)
        active      (4)
        limp        (5)
        shutdown    (6)
        warn        (7)
        fault       (8)
    end
end