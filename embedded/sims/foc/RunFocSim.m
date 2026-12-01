projectFolder = fileparts(mfilename('fullpath'));
addpath(projectFolder,'-begin');
cd(projectFolder);
for modelName = {'foc_sim','current_controller','voltage_controller'}
    mdl = modelName{1};
    if bdIsLoaded(mdl)
        actualFile = get_param(mdl,'FileName');
        expectedFile = which([mdl '.slx']);
        if ~strcmpi(actualFile,expectedFile)
            error('Close the other loaded copy of %s first: %s',mdl,actualFile);
        end
    end
end
foc_sim_init_fcn;
open_system('foc_sim');
set_param('foc_sim','FastRestart','off');
set_param('foc_sim','SimulationCommand','update');
simOut = sim('foc_sim','ReturnWorkspaceOutputs','on');
PlotFocSim(simOut);
