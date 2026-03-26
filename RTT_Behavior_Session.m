%% SessionExplorer_2LSTT_Active  | 02/16/2026 | EF - efonseca@princeton.edu
clear; clc; close all

%% Declare Directories
HomeDir   = '/Users/egcruz/Library/CloudStorage/Dropbox/Code_BRAINCoGS/';
fig1 = figure;   % full screen on monitor #2

%% Obtain RT sessions to compare
% Evidence accumulation + working memory, level 11, min 100 trials/session, min 10 trils/block;
key_sessions.level = 11;
key_sessions.is_bad_session = 0;
session_protocols = ["poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m", ...
    "poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m_manuel"];
[sortedTable, sortedTable_w] = get_sessions_ToCompare_RTT(session_protocols, key_sessions);

%%

data_per_session = []; % Declare struct to store one value persession (trials average)
display(['Subject: ' subject_fullname ',  Session: ' session_date])

%% Get and load behavioral file
data_dir        = fetch(acquisition.SessionStarted & session_key, 'new_remote_path_behavior_file');
[~, data_dir]  = lab.utils.get_path_from_official_dir(data_dir.new_remote_path_behavior_file);

% Get only useful behavioral information for 2LSTT
% adds columns - performance, evidence, first lick position and
% choice,
[session_data, AllTrials] = get_behavioral_session_data_RTT(data_dir, session_key);
% [session_data, AllTrials] = get_behavioral_session_data_LSTT(data_dir, session_key);

clear  data_dir session_key

%% Trials difficulty distribution
evidence_raw = [AllTrials(:).evidence];
evidence_logRatio_raw =  log10([AllTrials(:).towersR]./[AllTrials(:).towersL]); % No distractors should be on the extremes


fig1;
subplot(2, 2, 1)
histogram(evidence_logRatio_raw, 'Normalization', 'probability', 'facecolor', 'k');hold on
ylim([0 0.2])

xlabel('Evidence (LogRatio)')
ylabel('Trial difficulty probability' );

yticks([0 0.05 0.1 0.15 0.2]);
set(gcf, 'color', 'w'); box off;
set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');

%% %% %% ==============================================================================

Experimenter = 'efonseca';
subject_fullname = 'efonseca_ef932_act131';
session_date = '2026-03-11';
session_key.subject_fullname = subject_fullname;
session_key.session_date = session_date;
% session_key    = fetch(acquisition.Session & subject_key);
data_per_session = []; % Declare struct to store one value persession (trials average)
display(['Subject: ' subject_fullname ',  Session: ' session_date])

%% Get and load behavioral file
data_dir        = fetch(acquisition.SessionStarted & session_key, 'new_remote_path_behavior_file');
[~, data_dir]  = lab.utils.get_path_from_official_dir(data_dir.new_remote_path_behavior_file);

% Get only useful behavioral information for 2LSTT
% adds columns - performance, evidence, first lick position and
% choice,
[session_data, AllTrials] = get_behavioral_session_data_LSTT(data_dir, session_key);

clear  data_dir session_key

% Compute and averaged per session data (across trials)
[data_per_session] = get_behavioral_persession_averaged_data_LSTT(AllTrials, session_data, sess, data_per_session);

%% Trials difficulty distribution
evidence_raw = [AllTrials(:).evidence];
evidence_logRatio_raw =  log10([AllTrials(:).towersR]./[AllTrials(:).towersL]); % No distractors should be on the extremes


fig1;
subplot(2, 2, 1)
histogram(evidence_logRatio_raw, 'Normalization', 'probability', 'facecolor', 'r');hold on
ylim([0 0.2])

xlabel('Evidence (LogRatio)')
ylabel('Trial difficulty probability' );

yticks([0 0.05 0.1 0.15 0.2]);
set(gcf, 'color', 'w'); box off;
set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');

