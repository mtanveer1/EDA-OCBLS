function [Model] = EDA_OCBLS_Train(train_x,trainY,option,mu)

N1=option.n1;
N2=option.n2;
N3=option.n3;
N4=1;
C=option.c;
C2 = option.c_2;

[Nsample,~]=size(train_x);


H1 = [train_x .1 * ones(size(train_x,1),1)];
Z=[];
for i=1:N2
    we=2*rand(size(train_x,2)+1,N1)-1;
    We{i}=we;
    A1 = H1 * we;
    A1 = mapminmax(A1);
    Z=[Z,A1];
    clear we;
    clear A1;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%Enhancement Layer%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i=1:N4 %This loop is not taken in the original code, they just took only one group in the enhancement layer
H2 = [Z .1 * ones(size(trainY,1),1)];
if N1*N2>=N3
     wh=orth(2*rand(N2*N1+1,N3)-1);
else
    wh=orth(2*rand(N2*N1+1,N3)'-1)'; 
end
Wh{i}=wh;
H=[];
   
    A2 = H2 * wh;
    A2=tansig(A2);
    H=[H,A2];
    clear wh;
end

A_temp=[Z,H];

N = size(A_temp,1);
M = size(A_temp,2);
zero_matrix = zeros(N, M);

A_temp_1 = [A_temp;zero_matrix];


row_1 = 1/sqrt(C2) * ones(1, Nsample);

row_2 = -1/sqrt(C) * ones(1, Nsample);

last_row = [row_1,row_2];

A = [A_temp_1,last_row'];   %%% final concatenated matrix %%%%

Target_1 = zeros(Nsample,1);  %%%% creatign zeros for concatenating in target matrix 



trainY = [trainY;Target_1];

No_OF_SAMPLE = size(A,2);
I_N = eye(No_OF_SAMPLE);

beta = inv ((Nsample/C)*I_N + A'*A )*A'*trainY;





%%%%%%%%%%%%%%%% IFBLS SOLUTION %%%%%%%%%%%%%%
% if size(A,2)<Nsample %i.e. No of columns of X is less than Nsample
%     beta = (eye(size(A,2))/C+(A)'*(A)) \ (A)'*trainY; 
% else
%     lambda=0.0001;
%      beta = A'*((inv((lambda*(eye(size(A,1)))))*inv((lambda*(eye(size(A,1)))))/C+A*A') \ trainY);
% end


%%%%%%%%%%%%%%%%%%%%  SOLUTION   %%%%%%%%%%%%%%%%%%%

% Inputs
% N = size(A, 1);  % Number of data points
% 
% % Identity and ones matrices
% I_N = eye(N);
% one_vec = ones(N, 1);
% 
% % Compute P
% P = I_N - (C / (C + 2 * C2)) * (1 / N) * (one_vec * one_vec');
% 
% % Compute w
% At = A';                  % Transpose of H
% temp = (C / N) * At * P;
% beta = inv(eye(size(A, 2)) + temp * A) * (temp * trainY);




Model.beta=beta;
Model.Wh=Wh;
Model.We=We;


d_RVFL= abs(A*beta-trainY);
d_RVFL_sorted = sort(d_RVFL,'descend');

% temp=mu*Nsample;
tmp=floor(mu*0.01*Nsample);
theta= d_RVFL_sorted(tmp);


Model.theta=theta;
end




