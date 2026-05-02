clear
clc
warning off;
Directory=dir('.\Dataset\*.mat');
l=length(Directory);

for z=1:l
    t=strcat('.\Dataset\',Directory(z).name)
    file{z}=importdata(t);

    file1=file{1,z};
    X_file=file1(:,1:end-1);
    %     X_file=zscore(X_file')';
    Y_file=file1(:,end);
    file1=[X_file,Y_file];
    [m,n] = size(file1);

    %define the class level +1 or -1
    for i=1:m
        if file1(i,n)==0
            file1(i,n)=-1;
        end
    end

    data_only = file1(:,1:end-1);
    data_labels = file1(:,end);
    data_label = data_labels;
    classes_all = unique(data_label);


    post_label = file1(file1(:,end)==1,:, 1:end);
    negt_label = file1(file1(:,end)==-1,:, 1:end);

    [m1, n1] = size(post_label);
    [m2, n2] = size(negt_label);
    if m1 < m2
        pos_class = -1;
    else
        pos_class = 1;
    end

    data_label(data_labels==pos_class) = 1; % Target as 1 and all remaining class as -1
    data_label(data_labels~=pos_class) = -1; % Target as 1 and all remaining class as -1
    target_data = data_only(data_label==1,:);
    target_data = cat(2, target_data, ones(size(target_data,1),1));
    outlier_data = data_only(data_label==-1,:);
    outlier_data = cat(2, outlier_data, ones(size(outlier_data,1),1).*(-1));
    tot_run = 5;  tot_fold=5;

    n_samples=size(target_data,1);
    n2_samples=size(outlier_data,1);
    Toatal_Training_time = 0;
    for run=1:tot_run
        M=randperm(n_samples);
        target_data=target_data(M',:);
        outlier_data=outlier_data(randperm(n2_samples)',:);
        p=round(0.8*n_samples);
        q=round(0.4*n2_samples);

        Train_data=[target_data(1:p,:); outlier_data(1:q,:)];
        Train_data(Train_data(:,end)~=1,end)=1;

        train_samples=size(Train_data,1);
        Train_data=Train_data(randperm(train_samples)',:);

        pp=round(0.2*n_samples); qq=round(0.45*n2_samples);
        Validation_data=[target_data(1+p:p+pp,:); outlier_data(1+q:q+qq,:)];
        Validation_data=Validation_data(randperm(size(Validation_data,1))',:);

        Test_data=[target_data(p+1:end,:); outlier_data(q+1:end,:)];
        Test_data=Test_data(randperm(size(Test_data,1))',:);
        mu=(q/(q+p))*100;

        
        C1=0.0001;
        C2 = 0.00001;
        Nh=5;
        Nhh=1;
        Nhhh=5;


        Funpara.c=C1;
        Funpara.c_2 = C2;
        Funpara.n1=Nh;
        Funpara.n2=Nhh;
        Funpara.n3=Nhhh;

        max_gm=0;max_sens=0;max_spec=0;max_prec=0;max_rec=0;max_f11=0;max_accu=0; max_f11_optimal=0;
   
        traindata=[Train_data(:,1:end-1); Validation_data(:,1:end-1)];
        trainlabel=[Train_data(:,end);  Validation_data(:,end)];
        testdata=Test_data(:,1:end-1);
        testlabel=Test_data(:,end);
        %% LSSVM with mean and var(robust model)
        model=EDA_OCBLS_Train(traindata,trainlabel,Funpara,mu);
        label_OCLSSVM = EDA_OCBLS_Validation(testdata,testlabel,model, Funpara);
        [accuracy, sensitivity, specificity, precision, recall, f1, gmean] = EDA_OCBLS_Evaluate(testlabel,label_OCLSSVM,1);

        %%% For Testing
        maccuracy(run) = accuracy;
        
    end
    Avgaccuracy = mean(maccuracy);
   
end







