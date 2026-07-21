clear;
clc;
% lake1
% data prepare
load('L1_2021.mat')
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            lambda = [];
            lambda = Lambda{i,j};
            ind11 = find(any(lambda > 0, 1), 1, 'first');
            ind21 = find(lambda(:,ind11)>0,1,'first');%
            ind31 = ind21+external_water(i,j,ind11);
            for k = ind11:tt
                BM1(i,j,k) = sum(lambda(ind31:end,k))*0.1;
            end
        end
    end
end

idx1 = 15:24:size(BM1,3);   
DOY1 = ceil(idx1/24);
BMd1 = BM1(:,:,idx1); 
area_l1 = lake_area(idx1,:);%m2
vBMd_diff1 = diff(BMd1,1,3); 
vBMd_diff1(vBMd_diff1<=0)=nan;
vbm1 = squeeze(mean(vBMd_diff1,[1 2],'omitnan'));
nDays1 = length(air_T_out)/24;
v_index1 = find(vbm1>0,1,"first");
area_c1 = length(find(~isnan(dem)))*10000;%m2
runoff_daily1 = nansum(reshape(hydro_out,24,nDays1));

save('L1_fb.mat','vbm1','v_index1','DOY1','runoff_daily1','area_c1','area_l1')

% lake2
load('L2_2020.mat')
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            lambda = [];
            lambda = Lambda{i,j};
            ind11 = find(any(lambda > 0, 1), 1, 'first');
            ind21 = find(lambda(:,ind11)>0,1,'first');%
            ind31 = ind21+external_water(i,j,ind11);
            for k = ind11:tt
                BM2(i,j,k) = sum(lambda(ind31:end,k))*0.1;
            end
        end
    end
end

idx2 = 15:24:size(BM2,3);   
DOY2 = ceil(idx2/24);
BMd2 = BM2(:,:,idx2); 
area_l2 = lake_area(idx2,:);
vBMd_diff2 = diff(BMd2,1,3); 
vBMd_diff2(vBMd_diff2<=0)=nan;
vbm2 = squeeze(mean(vBMd_diff2,[1 2],'omitnan'));
nDays2 = length(air_T_out)/24;
v_index2 = find(vbm2>0,1,"first");
area_c2 = length(find(~isnan(dem)))*10000;
runoff_daily2 = nansum(reshape(hydro_out,24,nDays2));
save('L2_fb.mat','vbm2','v_index2','DOY2','runoff_daily2','area_c2','area_l2')

% lake3
load('L3_2021.mat')
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            lambda = [];
            lambda = Lambda{i,j};
            ind11 = find(any(lambda > 0, 1), 1, 'first');
            ind21 = find(lambda(:,ind11)>0,1,'first');%
            ind31 = ind21+external_water(i,j,ind11);
            for k = ind11:tt
                BM3(i,j,k) = sum(lambda(ind31:end,k))*0.1;
            end
        end
    end
end
idx3 = 15:24:size(BM3,3);   
DOY3 = ceil(idx3/24);
BMd3 = BM3(:,:,idx3); 
area_l3 = lake_area(idx3,:);
vBMd_diff3 = diff(BMd3,1,3); 
vBMd_diff3(vBMd_diff3<=0)=nan;
vbm3 = squeeze(mean(vBMd_diff3,[1 2],'omitnan'));
nDays3 = length(air_T_out)/24;
v_index3 = find(vbm3>0,1,"first");
area_c3 = length(find(~isnan(dem)))*10000;
runoff_daily3 = nansum(reshape(hydro_out,24,nDays3));
save('L3_fb.mat','vbm3','v_index3','DOY3','runoff_daily3','area_c3','area_l3')