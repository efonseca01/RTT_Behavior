% Concatenated selected trials from a Maze (e.g., Main Maze)

function [selectedTrials] = ConcatenateTrialsperMazeType(indexmainMaze, AllTrials)

selectedTrials = [];

%% Concatenate all mainMaze trials
if length(indexmainMaze) > 1
    
    % Concatenate blocks of mainMaze
    for bl = 1:length(indexmainMaze)
        % Get only "complete" trials (sometimes behavioral file has a lot of empty ones)
        BlockTrials     = AllTrials(indexmainMaze(bl)).trial;
%         trilkl..alstruct     = BlockTrials;
        nTrials         = length([trialstruct.choice]);
        trialstruct     = trialstruct(1:nTrials);        
        selectedTrials  = [selectedTrials [trialstruct]]; %#ok<*AGROW>
    end
    
else
    trialstruct         = AllTrials(indexmainMaze).trial;
    selectedTrials      = [selectedTrials [trialstruct]];
end % 

%% Remove any aborted trials
% if any([selectedTrials(:).choice] == 'nil')
if any(strcmp([selectedTrials(:).choice], 'nil'))
    index = strcmp([selectedTrials(:).choice], 'nil');
    selectedTrials(index) = [];
end

end
