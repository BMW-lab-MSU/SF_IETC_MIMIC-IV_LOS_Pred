%% Initialize

close all; clear all; clc;

%% Set random seed

rng(0,'twister');

%% Read and process file

filename = 'all_race_dataset.csv';

% Read the CSV file as a table
mytable = readtable(filename);
N = size(mytable,1);

% Delete some columns:
%   Column 1 = stay_id -- not needed for regression learner
%   Column 6 = icd_version -- not needed for regression learner
cols_to_keep = [2:5, 7:34];
mytable = mytable(:,cols_to_keep);

% Convert First Care Unit from text to number
FCU = zeros(N,1);
FCU_text = mytable.(2);
for i = 1:N
    FCU(i) = firstcareunit2num(FCU_text{i});
end

% Convert Admission Type from text to number
AdmType = zeros(N,1);
AdmType_text = mytable.(3);
for i = 1:N
    AdmType(i) = admissiontype2num(AdmType_text{i});
end

% Convert Admission Location from text to number
AdmLoc = zeros(N,1);
AdmLoc_text = mytable.(4);
for i = 1:N
    AdmLoc(i) = admissionloc2num(AdmLoc_text{i});
end

% Convert Gender from text to number
Gender = zeros(N,1);
Gender_text = mytable.(5);
for i = 1:N
    Gender(i) = gender2num(Gender_text{i});
end

% Convert the numerical table columns to a matrix
numtable = table2array(mytable(:,6:31));

% Format Feature Matrix
x = [FCU, AdmType, AdmLoc, Gender, numtable];

% Format Length of Stay
y = table2array(mytable(:,1));

% Format remaining values for Classification Learner
data_for_regression_learner = [x,y];

% Convert Race from text to number
race = zeros(N,1);
race_text = mytable.(32);
for i = 1:N
    race(i) = race2num(race_text{i});
end

%% Split data into training and testing

N = length(race); % Should be 42850

N_train = round(0.8*N);

idx = randperm(N);
idx(1:10)

x_train = x(1:N_train,:);
y_train = y(1:N_train);
race_train = race(1:N_train);

x_test = x(N_train+1:end,:);
y_test = y(N_train+1:end);
race_test = race(N_train+1:end);

%% Save data to .mat file

save('all_race_dataset.mat','x_train','y_train','race_train','x_test','y_test','race_test');