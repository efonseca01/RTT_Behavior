function [Data] = Binned_MotorVariables_TT_EF (Trials, Bins)

for tr = 1:length(Trials)
    Data.PositionX   = Trials(tr).position(:, 2)';
    % Collision
    Data.Collision   = Trials(tr).collision;
    
    % Speed
    Data.VelocityY   = Trials(tr).velocity(:, 1)';
    Data.VelocityX   = Trials(tr).velocity(:, 2)';
    Data.Speed       = sqrt((Data.VelocityX.^2) + (Data.VelocityY.^2));
    
    % ViewAngle
    Data.ViewAngle   = Trials(tr).position(:, 3)';
    Data.ViewAngle   = Data.ViewAngle  * (180/pi); % From radians to degrees
    
    % Rotational velocity
    Data.RotVelocity = atan2(-Data.VelocityY.*sign(Data.VelocityX), abs(Data.VelocityX));
    
    % Binned data and storage
    [Data.Collision_Binned]           = Binned_MazeData_EF(Data.PositionX, Data.Collision, Bins);
    [Data.Speed_Binned]               = Binned_MazeData_EF(Data.PositionX, Data.Speed, Bins);
    [Data.ViewAngle_Binned]           = Binned_MazeData_EF(Data.PositionX, Data.ViewAngle, Bins);
    [Data.RotVelocity_Binned]         = Binned_MazeData_EF(Data.PositionX, Data.RotVelocity, Bins);
    Data.allTrials.Collision(tr, :)   = Data.Collision_Binned;
    Data.allTrials.Speed(tr, :)       = Data.Speed_Binned;
    Data.allTrials.ViewAngle(tr, :)   = Data.ViewAngle_Binned;
    Data.allTrials.RotVelocity(tr, :) = Data.RotVelocity_Binned;
end

%%
% Left and Right trials
IndexLeft   = ([Trials(:).choice]=='L')';
IndexRight  = ([Trials(:).choice]=='R')';

% Left Correct Error
% Left and Right trials

IndexLeftC  = ([Trials(:).choice]=='L' & [Trials(:).performance])';
IndexRightC = ([Trials(:).choice]=='R' & [Trials(:).performance])';
IndexLeftE  = ([Trials(:).choice]=='L' & ~[Trials(:).performance])';
IndexRightE = ([Trials(:).choice]=='R' & ~[Trials(:).performance])';

%% Means
Data.Means.Collision      = nanmean(Data.allTrials.Collision);
Data.Means.Speed          = nanmean(Data.allTrials.Speed);

Data.Means.ViewAngle.Left = nanmean(Data.allTrials.ViewAngle(IndexLeft, :));
if sum(IndexRight)>1
    Data.Means.ViewAngle.Right= nanmean(Data.allTrials.ViewAngle(IndexRight, :));
else
    Data.Means.ViewAngle.Right= Data.allTrials.ViewAngle(IndexRight, :);
end
Data.Means.RotVelocity    = nanmean(Data.allTrials.RotVelocity);

% ======================== CORRECT AND ERRORS ====================================
if sum(IndexRightC)>1
    Data.Means.ViewAngle.RightC= nanmean(Data.allTrials.ViewAngle(IndexRightC, :));
else
    Data.Means.ViewAngle.RightC= Data.allTrials.ViewAngle(IndexRightC, :);
end
if sum(IndexRightE)>1
    Data.Means.ViewAngle.RightE= nanmean(Data.allTrials.ViewAngle(IndexRightE, :));
else
    Data.Means.ViewAngle.RightE= Data.allTrials.ViewAngle(IndexRightE, :);
end
if sum(IndexLeftC)>1
    Data.Means.ViewAngle.LeftC= nanmean(Data.allTrials.ViewAngle(IndexLeftC, :));
else
    Data.Means.ViewAngle.LeftC= Data.allTrials.ViewAngle(IndexLeftC, :);
end
if sum(IndexLeftE)>1
    Data.Means.ViewAngle.LeftE= nanmean(Data.allTrials.ViewAngle(IndexLeftE, :));
else
    Data.Means.ViewAngle.LeftE= Data.allTrials.ViewAngle(IndexLeftE, :);
end

% ======================== CORRECT AND ERRORS ===============================
%% SEM
Data.SEM.Collision          = nanstd(Data.allTrials.Collision, 1)/sqrt(length(Trials));
Data.SEM.Speed              = nanstd(Data.allTrials.Speed, 1)/sqrt(length(Trials));
Data.SEM.ViewAngle.Left     = nanstd(Data.allTrials.ViewAngle(IndexLeft, :), 1)/sqrt(length(Trials));
if sum(IndexRight)>1
    Data.SEM.ViewAngle.Right= nanstd(Data.allTrials.ViewAngle(IndexRight, :), 1)/sqrt(length(Trials));

else
    Data.SEM.ViewAngle.Right= zeros(1, length(Data.allTrials.ViewAngle));
end
Data.SEM.RotVelocity        = nanstd(Data.allTrials.RotVelocity, 1)/sqrt(length(Trials));

% ======================== CORRECT AND ERRORS ====================================
if sum(IndexRightC)>1
    Data.SEM.ViewAngle.RightC= nanstd(Data.allTrials.ViewAngle(IndexRightC, :), 1)/sqrt(length(Trials));
else
    Data.SEM.ViewAngle.RightC= zeros(1, length(Data.allTrials.ViewAngle));
end
if sum(IndexRightE)>1
    Data.SEM.ViewAngle.RightE= nanstd(Data.allTrials.ViewAngle(IndexRightE, :), 1)/sqrt(length(Trials));
else
    Data.SEM.ViewAngle.RightE= zeros(1, length(Data.allTrials.ViewAngle));
end
if sum(IndexLeftC)>1
    Data.SEM.ViewAngle.LeftC= nanstd(Data.allTrials.ViewAngle(IndexLeftC, :), 1)/sqrt(length(Trials));
else
    Data.SEM.ViewAngle.LeftC= zeros(1, length(Data.allTrials.ViewAngle));
end
if sum(IndexLeftE)>1
    Data.SEM.ViewAngle.LeftE= nanstd(Data.allTrials.ViewAngle(IndexLeftE, :), 1)/sqrt(length(Trials));
else
    Data.SEM.ViewAngle.LeftE= zeros(1, length(Data.allTrials.ViewAngle));
end


%% Median
Data.Medians.Collision      = nanmedian(Data.allTrials.Collision);
Data.Medians.Speed          = nanmedian(Data.allTrials.Speed);
Data.Medians.ViewAngle.Left = nanmedian(Data.allTrials.ViewAngle(IndexLeft, :));
Data.Medians.ViewAngle.Right= nanmedian(Data.allTrials.ViewAngle(IndexRight, :));
Data.Medians.RotVelocity    = nanmedian(Data.allTrials.RotVelocity);

% IQR
Data.IQR.Collision          = iqr(Data.allTrials.Collision);
Data.IQR.Speed              = iqr(Data.allTrials.Speed);
Data.IQR.ViewAngle.Left     = iqr(Data.allTrials.ViewAngle(IndexLeft, :));
Data.IQR.ViewAngle.Right    = iqr(Data.allTrials.ViewAngle(IndexRight, :));
Data.IQR.RotVelocity        = iqr(Data.allTrials.RotVelocity);
end