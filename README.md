# EDA-OCBLS: An Error-Distribution Aware One-Class Broad Learning System for Anomaly Detection


Please cite the following paper if you are using this code.

Reference: M. Tanveer, A. Mishra, A. Quadir, M. Sajid, "EDA-OCBLS: An Error-Distribution Aware One-Class Broad Learning System for Anomaly Detection", Neural Networks, Elsevier (Revision).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

The experiments are conducted on a PC configured with an Intel(R) Xeon(R) Gold 6226R processor clocked at 2.90GHz, accompanied by 128GB of RAM, operating under the Windows 11 operating system, and all computations are carried out using MATLAB R2024a.

We have put a demo of the "EDA-OCBLS" model with the "credit_approval" dataset 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Hyperparameter range
--------------------
%C_1 = [10^{-5}, 10^{-4}, 10^{-3} ..., 10^{4}, 10^{5}]
%C_2 = [10^{-5}, 10^{-4}, 10^{-3} ..., 10^{4}, 10^{5}]
%Nh = 1 : 2 : 21
%Nhh = 5 : 5 : 50
%Nhhh = 5 : 10 : 105

The following are the parameters set used for the experiment 
------------------------------------------------------------
C_1=0.0001; %Regularization parameter
C_2=0.00001; %Regularization parameter
Nhh=1; % Number of feature groups
Nh=5; % Number of nodes within each feature group
Nhhh=5; % Total number of enhancement groups

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Description of files:
---------------------
EDA_OCBLS_Main.m: This is the main file to run selected models on datasets. In the path variable specificy the path to the folder containing the codes and datasets on which you wish to run the algorithm. 

EDA_OCBLS_Train.m: This is the training function of the model.

EDA_OCBLS_Validation.m: This is the validation function of the model.

EDA_OCBLS_Evaluate.m: This function computes standard performance metrics for binary classification results.

credit_approval.mat: Dataset

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

The codes are not optimized for efficiency. The codes have been cleaned for better readability and documented and are not exactly the same as used in our paper.
For the detailed experimental setup, please follow the paper. 
We have re-run and checked the codes only in a few datasets, so if you find any bugs/issues, please write to A. Mishra (akshatm430@gmail.com).
