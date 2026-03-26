%% ef - 03/25/2026
% Compute and store average behavioral measurements of one subject across trials, one value per session

function   [data_per_session] = get_behavioral_persession_averaged_data_RTT(AllTrials, session_data, sess, data_per_session)

data_per_session.mainMazeID{sess}               = [session_data.mainMazeID];
data_per_session.mainMazeID_unique{sess}   = unique([session_data.mainMazeID]);

data_per_session.num_trials(sess)        = session_data.num_trials;
data_per_session.bias(sess)                  = session_data.Bias;
data_per_session.signedbias(sess)        = session_data.signedBias;

data_per_session.trial_duration(sess)        = mean([AllTrials(:).duration]);
data_per_session.performance(sess)       = (sum([AllTrials(:).performance])/length(AllTrials)) * 100;

% data_per_session.lCue{sess}               = [session_data.trial_params.lCue];
% data_per_session.lMemory{sess}         = [session_data.trial_params.lMemory];
% data_per_session.lMaze{sess}               = [session_data.trial_params.lCue] + [session_data.trial_params.lMemory];

end