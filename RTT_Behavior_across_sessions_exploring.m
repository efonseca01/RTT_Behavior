%% SessionExplorer_2LSTT_Active  | 02/16/2026 | EF - efonseca@princeton.edu
clear; clc; close all

%% Declare Directories
HomeDir   = '/Users/egcruz/Library/CloudStorage/Dropbox/Code_BRAINCoGS/';

%% Obtain RT sessions to compare
% Evidence accumulation + working memory, level 11, min 100 trials/session, min 10 trils/block;
key_sessions.level = 11;
key_sessions.is_bad_session = 0;
session_protocols = ["poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m", ...
    "poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m_manuel"];
[topSessions, topSessions_weighed] = get_sessions_ToCompare_RTT(session_protocols, key_sessions);

%%
subj = 1;
key_subj.subject_fullname = topSessions_weighed.subject_fullname{subj};
key_subj.is_bad_session = 0;

% Get all subject sessions
key_sessions    = fetch(acquisition.Session & key_subj);

% Declare struct to store one value persession (trials average)
data_per_session = [];

%%
% Select second monitor to plot
mp = get(0,'MonitorPositions');          % [x y width height] for each monitor
fig1 = figure('Units','pixels','Position', mp(2,:));   % full screen on monitor #2
[colors] = get_colors_for_plots();

%%
for sess = 1:length(key_sessions)
    display(['Subject: ' key_subj.subject_fullname ',  Session: ' num2str(sess) ', Date: ' key_sessions(sess).session_date] )

    key_sess = key_sessions(sess);
    key_sess.is_bad_session = 0;

    %% Get and load behavioral file
    data_dir        = fetch(acquisition.SessionStarted & key_sess, 'new_remote_path_behavior_file');
    [~, data_dir]  = lab.utils.get_path_from_official_dir(data_dir.new_remote_path_behavior_file);

    % Get only useful behavioral information for 2LSTT
    % adds columns - performance, evidence, first lick position and
    % choice,
    [session_data, AllTrials] = get_behavioral_session_data_RTT(data_dir, key_sess);
    [data_per_session] = get_behavioral_persession_averaged_data_RTT(AllTrials, session_data, sess, data_per_session);
    % session_data
    clear  data_dir key_sess session_data

end

fig1;
% Performance
subplot(2, 4, 1)
plot(1:sess, smoothdata([data_per_session.performance], 2), '-', 'linewidth', 2, 'color', colors.subjects{subj}); hold on
figure_sets_per_subject_performance(sess)
legend(key_subj.subject_fullname, 'Location', 'northwest', 'interpreter', 'none')


subplot(2, 4, 2)
plot(1:sess, smoothdata([data_per_session.trial_duration], 2), '-', 'linewidth', 2., 'color', colors.subjects{subj}); hold on
figure_sets_per_subject_trial_duration(sess); ylim([0 40])

subplot(2, 4, 3)
plot(1:sess, smoothdata([data_per_session.bias], 2), '-', 'linewidth', 2, 'color', colors.subjects{subj}); hold on
figure_sets_per_subject_bias(sess)

subplot(2, 4, 4)
levels = data_per_session.mainMazeID_unique;
x = [];
y = [];

for l = 1:length(levels)
    vals = levels{l};   % get values (could be scalar or vector)

    x = [x repmat(l, 1, numel(vals))]; % repeat session index
    y = [y vals];                     % append all values
end
scatter(x, y, 'filled', 'MarkerEdgeColor', 'w', 'MarkerFaceColor', colors.subjects{subj},  'LineWidth', 1.5, 'SizeData', 100); hold on
figure_sets_per_subject_level(sess); ylim([0 12]); ylabel('MainMaze'); yticks([1:1:11]);
