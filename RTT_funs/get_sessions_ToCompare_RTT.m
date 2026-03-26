%% Selecting best sessions RTT  | 03/17/2026 | EF - efonseca@princeton.edu

function [sortedTable, sortedTable_w] = get_sessions_ToCompare_RTT(session_protocols, key_sessions)

session_protocol_key = join(session_protocols, '", "');
session_protocol_key = ['session_protocol in ("' char(session_protocol_key) ,'")'];

sessions_eval_byProtocol   = fetch(acquisition.Session & key_sessions & session_protocol_key & "num_trials > 100", 'subject_fullname', 'session_date', 'session_protocol' );
sessions_eval_byProtocolPerformance   = fetch(behavior.TowersBlock & sessions_eval_byProtocol & key_sessions & "n_trials > 20", '*');

%% Group by session_date and subject_fullname
% Extract fields from struct
dates   = {sessions_eval_byProtocolPerformance.session_date}';
names  = {sessions_eval_byProtocolPerformance.subject_fullname}';
perf    = [sessions_eval_byProtocolPerformance.block_performance]';
ntrials = [sessions_eval_byProtocolPerformance.n_trials]';
perf_by_ntrials = [perf .* ntrials];

% (Optional) convert dates to datetime
dates = datetime(dates);

% Group by both date and subject
[G, unique_dates, unique_names] = findgroups(dates, names);

% Compute average block_performance per group
avg_perf = splitapply(@(x) mean(x,'omitnan'), perf, G);

% Compute sum of n_trials per group
sum_trials = splitapply(@sum, ntrials, G);

% Compute average weighed block_performance per group
% avg_perf_by_ntrials = splitapply(@(x) mean(x,'omitnan'), perf_by_ntrials, G);
avg_perf_by_ntrials = splitapply(@sum, perf_by_ntrials, G);

perf_weighed = [avg_perf_by_ntrials./sum_trials];
% Build table
resultTable = table(unique_dates, unique_names, avg_perf, sum_trials, perf_weighed, ...
    'VariableNames', {'session_date','subject_fullname','avg_block_performance','total_n_trials', ...
    'avg_block_performance_weighed'});

resultTable.avg_block_performance = [resultTable.avg_block_performance].*100;
resultTable.avg_block_performance_weighed = [resultTable.avg_block_performance_weighed].*100;

%% Sort tables based on performance
% Raw
sortedTable = sortrows(resultTable, 'avg_block_performance', 'descend');
sortedTable = sortedTable(2:end, :);

top10Sessions = sortedTable(1:min(10,height(sortedTable)), :);

% First subject is removed since its a simulation session - database
% doesn't have a field yet that can help identofy and exclude this sessions
% without having to open each behavioral file
disp(top10Sessions);

% Weighed
sortedTable_w = sortrows(resultTable, 'avg_block_performance_weighed', 'descend');
sortedTable_w = sortedTable_w(2:end, :);

top10Sessions_w = sortedTable_w(1:min(10,height(sortedTable_w)), :);
disp(top10Sessions_w);

end


% Select sessions protocol PoissonBlocksCondensed3m, level 11 (Evidence accumulation, working memory, maze 3m)
% session_protocols = ["poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m", ...
%     "poisson_blocks_PuffAndTower.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m", ...
%     "poisson_blocks.m poisson_blocks_reboot_3m.mat PoissonBlocksCondensed3m_manuel"];


% %% Histogram sessions - numTrials
% fig1
% subplot(2, 2, 1)
% histogram([resultTable.avg_block_performance], 'FaceColor', 'k');hold on
% histogram([resultTable.avg_block_performance_weighed], 'FaceColor', 'b');hold on
% xlabel('% Correct Responses'); ylabel('# Sessions' );
% xticks([0 25 50 75 100]); % yticks([0 0.05 0.1 0.15 0.2]);
% ax = axis; ylim([0 ax(4)+100])
% set(gcf, 'color', 'w'); box off; set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');
% line([50 50], [0 ax(4)+100], 'color', 'r', 'linewidth', 2); line([60 60], [0 ax(4)+100], 'color', 'r', 'linewidth', 2); line([75 75], [0 ax(4)+100], 'color', 'r', 'linewidth', 2)
% legend('mainMaze_blocks_performance', 'mainMaze_blocks_performance_weighed', ...
%     'interpreter', 'none', 'Location','northwest')
%
% subplot(2, 2, 2)
% histogram([resultTable.avg_block_performance], 'FaceColor', 'k', 'Normalization','probability');hold on
% histogram([resultTable.avg_block_performance_weighed], 'FaceColor', 'b', 'Normalization','probability');hold on
%
% xlabel('% Correct Responses'); ylabel('# Sessions' );
% xticks([0 25 50 75 100]); % yticks([0 0.05 0.1 0.15 0.2]);
% ylim([0 0.1])
% set(gcf, 'color', 'w'); box off; set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');
% line([50 50], [0 0.1], 'color', 'r', 'linewidth', 2); line([60 60], [0 0.1], 'color', 'r', 'linewidth', 2); line([75 75], [0 0.1], 'color', 'r', 'linewidth', 2)
% % legend('mainMaze_blocks_performance', 'mainMaze_blocks_performance_weighed', ...
% %     'interpreter', 'none', 'Location','northwest')
%
% % %% Histogram sessions - numtrials
% subplot(2, 2, 3)
% histogram([resultTable.total_n_trials], 'FaceColor', 'k');hold on
% xlabel('# Trials'); ylabel('# Sessions' );
% xticks([100 200 300]); % yticks([0 0.05 0.1 0.15 0.2]);
% ylim([0 550]); xlim([0 350])
% set(gcf, 'color', 'w'); box off; set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');
% line([100 100], [0 550], 'color', 'r', 'linewidth', 2);  line([200 200], [0 550], 'color', 'r', 'linewidth', 2)
%
%
% subplot(2, 2, 4)
% histogram([resultTable.total_n_trials], 'FaceColor', 'k',  'Normalization','probability');hold on
% xlabel('# Trials'); ylabel('# Sessions' );
% xticks([100 200 300]); % yticks([0 0.05 0.1 0.15 0.2]);
% set(gcf, 'color', 'w'); box off; set(gca, 'fontsize', 16, 'linewidth', 2, 'color', 'none');
% line([100 100], [0 0.1], 'color', 'r', 'linewidth', 2);  line([200 200], [0 0.1], 'color', 'r', 'linewidth', 2)
%
%
% figure
% plot([sortedTable.session_date], [sortedTable.avg_block_performance_weighed], 'ok'); hold on
% ylim([0 100])
%
% figure
% plot([sortedTable.avg_block_performance_weighed], [sortedTable.session_date], 'ok'); hold on
% xlim([0 100]); line([65 65], [2016 2026], 'color', 'r', 'linewidth', 2)
% xlabel('Performance'); ylabel('Sessions Date')
%
% %% Sigmoid top 10
% sess = 800
% eval = sortedTable.session_date(sess);
% % eval = char(datetime(eval, 'Format','MM-dd-uuuu'))
% eval = char(datetime(eval, 'Format','uuuu-MM-dd'))
%
% key_sess.subject_fullname = sortedTable.subject_fullname{sess};
% key_sess.session_date = eval;
% %
% %  sessions_key    = fetch(acquisition.Session & key_sess);
% %
% % session_key  = sessions_key(sess);
%
% %% Get and load behavioral file
% data_dir        = fetch(acquisition.SessionStarted & key_sess, 'new_remote_path_behavior_file');
% [~, data_dir]  = lab.utils.get_path_from_official_dir(data_dir.new_remote_path_behavior_file);
%
% % Get only useful behavioral information for 2LSTT
% % adds columns - performance, evidence, first lick position and
% % choice,
% [session_data, AllTrials] = get_behavioral_session_data_RTT(data_dir, key_sess);
%
% clear  data_dir key_sess
%
% evidence_raw = [AllTrials(:).evidence];
% evi_min = min(evidence_raw);
% evi_max = max(evidence_raw);
% evi_step = 3;
% evi_bins = [evi_min:evi_step:evi_max]';
% idx_nodist = ([AllTrials(:).distractor_towers]==0)';
%
% AllTrials_nodistractors = AllTrials(idx_nodist);
% AllTrials_distractors = AllTrials(~idx_nodist);
%
% choice_raw_nodist = [AllTrials_nodistractors(:).choice];
% choice_raw_dist = [AllTrials_distractors(:).choice];
%
% fit_results_nodist = behavior.utils.psychFit(evi_bins, [AllTrials_nodistractors(:).towersR], [AllTrials_nodistractors(:).towersL], choice_raw_nodist)
% fit_results_dist = behavior.utils.psychFit(evi_bins, [AllTrials_distractors(:).towersR], [AllTrials_distractors(:).towersL], choice_raw_dist)
%
% figure
% plot(fit_results_nodist.delta_data, [fit_results_nodist.pright_data]./100, 'o', 'linewidth', 2, 'color', 'k'); hold on
% plot(fit_results_nodist.delta_fit, [fit_results_nodist.pright_fit]./100, '-', 'linewidth', 2, 'color', 'k'); hold on
%
%
% plot(fit_results_dist.delta_data, [fit_results_dist.pright_data]./100, 'o', 'linewidth', 2, 'color', 'r'); hold on
% plot(fit_results_dist.delta_fit, [fit_results_dist.pright_fit]./100, '-', 'linewidth', 2, 'color', 'r'); hold on
%
% legend('No Distractors', 'Distractors', 'Location', 'northwest')
% ylim([0 1])