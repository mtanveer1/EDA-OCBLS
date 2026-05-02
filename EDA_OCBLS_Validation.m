function [label_predicted] = EDA_OCBLS_Validation(test_x,testY,Model,option)

tic

Nsample = size(test_x,1);

N2=option.n2;
N4=1;

C=option.c;
C2 = option.c_2;


%%%%%%%%%%%%% TEST DATA %%%%%%%%%%%%%%

beta=Model.beta;
Wh=Model.Wh;
We=Model.We;
theta=Model.theta;

Z_test=[];

tic
T1 = [test_x .1 * ones(size(test_x,1),1)];

for i=1:N2
    T2 = T1 * We{i};
    T2 = mapminmax(T2);
    Z_test=[Z_test,T2];
end

for i=1:N4 %This loop is not taken in the original code, they just took only one group in the enhancement layer
I2 = [Z_test .1 * ones(size(testY,1),1)];
H_test=[];
    S2 = I2 * Wh{i};
    S2=tansig(S2);
    H_test=[H_test,S2];
    clear S2;
end




B_temp=[Z_test,H_test];

N = size(B_temp,1);
M = size(B_temp,2);
zero_matrix = zeros(N, M);

B_temp_1 = [B_temp;zero_matrix];

row_1 = 1/sqrt(C2) * ones(1, Nsample);

row_2 = -1/sqrt(C) * ones(1, Nsample);

last_row = [row_1,row_2];

B = [B_temp_1,last_row'];

% A = A';


Target_1 = zeros(Nsample,1);  %%%% creatign zeros for concatenating in target matrix 



testY = [testY;Target_1];

d_RVFL_test=abs(B*beta-testY);

%% decision function

label_predicted=[];

for ii=1:Nsample
    if theta-d_RVFL_test(ii)<0
        h=-1;
    else
        h=1;
    end
    label_predicted=[label_predicted h];
end
label_predicted=label_predicted';

valid_time=toc;

% %softmax to generate probabilites
% rawScore_temp1 = bsxfun(@minus,rawScore,max(rawScore,[],2));
% num = exp(rawScore_temp1);
% dem = sum(num,2);
% prob_scores = bsxfun(@rdivide,num,dem);
% [~,indx] = max(prob_scores,[],2);
% [~, ind_corrClass] = max(dataY_test_temp,[],2);
% test_accuracy = mean(indx == ind_corrClass)*100;

end
%EOF
