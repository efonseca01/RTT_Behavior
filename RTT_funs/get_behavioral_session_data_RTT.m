%% EF - 02/16/2026
% Collect only the behavioral session data that will be used.

function [session_data, Trials] = get_behavioral_session_data_RTT(data_dir, key_session)

Data              = load(data_dir,'log');

%% Get grosso session info
% session_data.num_trials      = Data.log.numTrials;
session_data.mainMazeID               = Data.log.block.mainMazeID;
% session_data.session_duration = [Data.log.block.duration]/60; % minutes
% session_data.trial_params    = Data.log.block.trialParams; % length cue, memory, difficulty

%% Collect mainMaze trials, remove violations, add info columns
[Trials] = concatenate_mainMaze_blocks_RTT(Data, session_data);

[Trials, idx_nil_trials]     =  remove_nilchoice_trials(Trials);
session_data.num_trials      = length(Trials);

% Add columns with number of left, Right, evidence, absolute
% evidence, and performance
[Trials] = get_evidence_performance(Trials);

% Add field Bias
[Bias, signedBias] = get_bias(Trials);
session_data.Bias = Bias;
session_data.signedBias = signedBias;

% % Add First lick position and first lick choice
% [Trials] = get_firstlick_numlicks(Trials, session_data);
% 
% % Level and sublevel Info per trial
% [Trials] = get_level_sublevel_params_pertrial(Trials, key_session, idx_nil_trials);

end
