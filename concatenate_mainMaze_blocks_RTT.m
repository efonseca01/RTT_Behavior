% Concatenated selected trials from a Maze (e.g., Main Maze)

function [concatenated_trials] = concatenate_mainMaze_blocks_RTT(Data, session_data)

%%
block_mazes = [Data.log.block.mazeID];
idx_mainMaze_blocks = find( block_mazes == [session_data.mainMazeID] );
concatenated_trials = [];

for mb = 1:length(idx_mainMaze_blocks)

    mainblock = idx_mainMaze_blocks(mb);
    concatenated_trials = [concatenated_trials Data.log.block(mainblock).trial];

end

% %% Remove any aborted trials
% % if any([selectedTrials(:).choice] == 'nil')
% if any(strcmp([concatenated_trials(:).choice], 'ni l'))
%     index = strcmp([concatenated_trials(:).choice], 'nil');
%     concatenated_trials(index) = [];
% end

end
