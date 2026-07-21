clear
clc
% data prepare
load('L1_2021c.mat')
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            lambda = [];
            lambda = Lambda{i,j};
            ind11 = find(any(lambda > 0, 1), 1, 'first');%
            ind21 = find(lambda(:,ind11)>0,1,'first');%
            ind31 = ind21+external_water(i,j,ind11);
            for k = ind11:tt
                BM1(i,j,k) = sum(lambda(ind31:end,k))*0.1;%
            end
        end
    end
end

idx1 = 15:24:size(BM1,3);  
DOY1 = ceil(idx1/24);
BMd1 = BM1(:,:,idx1); 
vBMd_diff1 = diff(BMd1,1,3); 
vBMd_diff1(vBMd_diff1<=0)=nan;
vbm1 = squeeze(mean(vBMd_diff1,[1 2],'omitnan'));
nDays1 = length(air_T_out)/24;
air_T_day1 = reshape(air_T_out, 24, nDays1);
SW_day1 = reshape(SW_down_out, 24, nDays1);
runoff_day1 = reshape(hydro_out, 24, nDays1);
runoffc_day1 = reshape(hydro_out_new, 24, nDays1);
% daily
% air T
air_T_daily1 = mean(air_T_day1,1,'omitnan');
% net SW
SW_daily1 = mean(SW_day1,1,'omitnan');
runoff_daily1 = sum(runoff_day1);
runoffc_daily1 = sum(runoffc_day1);
Lake_albedo(Lake_albedo==0)=nan;
[nx, ny, nt] = size(Lake_albedo);
nt_trim = floor(nt/24)*24;      
ndays   = nt_trim / 24;
Lake_trim = Lake_albedo(:,:,1:nt_trim);
Lake_reshaped = reshape(Lake_trim, nx, ny, 24, ndays);
Lake_daily    = nanmean(Lake_reshaped, 3);                 % (nx, ny, ndays)
Lake_daily_mean = squeeze(nanmean(nanmean(Lake_daily, 1), 2)); % (ndays x 1)
Lake_daily_mean = Lake_daily_mean';
net_sw1 = SW_daily1(1:length(Lake_daily_mean)).*(1-Lake_daily_mean);
% lakedept
LDd1 = Lake_depth_plot(:,:,idx1);
LDd1(LDd1<=0)=nan;
LD_daily1 = squeeze(mean(LDd1,[1 2],'omitnan'));
v_index1 = find(vbm1>0,1,"first");
save('L1_vbmtime.mat','vbm1','air_T_daily1','SW_daily1','LD_daily1','v_index1','DOY1','net_sw1')


load('E:\paper2\4模拟\L2_2020c.mat')
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            lambda = [];
            lambda = Lambda{i,j};
            ind11 = find(any(lambda > 0, 1), 1, 'first');
            ind21 = find(lambda(:,ind11)>0,1,'first');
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
vBMd_diff2 = diff(BMd2,1,3);
vBMd_diff2(vBMd_diff2<=0)=nan;
vbm2 = squeeze(mean(vBMd_diff2,[1 2],'omitnan'));
nDays2 = length(air_T_out)/24;

air_T_day2 = reshape(air_T_out, 24, nDays2);
SW_day2 = reshape(SW_down_out, 24, nDays2);
runoff_day2 = reshape(hydro_out, 24, nDays2);
runoffc_day2 = reshape(hydro_out_new, 24, nDays2);
% daily
% air T
air_T_daily2 = mean(air_T_day2,1,'omitnan');
% net SW
SW_daily2 = mean(SW_day2,1,'omitnan');
runoff_daily2 = sum(runoff_day2);
runoffc_daily2 = sum(runoffc_day2);
Lake_albedo(Lake_albedo==0)=nan;
[nx, ny, nt] = size(Lake_albedo);
nt_trim = floor(nt/24)*24;     
ndays   = nt_trim / 24;
Lake_trim = Lake_albedo(:,:,1:nt_trim);
Lake_reshaped = reshape(Lake_trim, nx, ny, 24, ndays);
Lake_daily    = nanmean(Lake_reshaped, 3);                 % (nx, ny, ndays)
Lake_daily_mean = squeeze(nanmean(nanmean(Lake_daily, 1), 2)); % (ndays x 1)
Lake_daily_mean = Lake_daily_mean';
net_sw2 = SW_daily2(1:length(Lake_daily_mean)).*(1-Lake_daily_mean);
%lake depth
LDd2 = Lake_depth_plot(:,:,idx2);
LDd2(LDd2<=0)=nan;
LD_daily2 = squeeze(mean(LDd2,[1 2],'omitnan'));
v_index2 = find(vbm2>0,1,"first");
save('L2_vbmtime.mat','vbm2','air_T_daily2','SW_daily2','LD_daily2','v_index2','DOY2','net_sw2')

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
vBMd_diff3 = diff(BMd3,1,3); 
vBMd_diff3(vBMd_diff3<=0)=nan;
vbm3 = squeeze(mean(vBMd_diff3,[1 2],'omitnan'));
nDays3 = length(air_T_out)/24;
air_T_day3 = reshape(air_T_out, 24, nDays3);
SW_day3 = reshape(SW_down_out, 24, nDays3);
runoff_day3 = reshape(hydro_out, 24, nDays3);
runoffc_day3 = reshape(hydro_out_new, 24, nDays3);
% daily
% air T
air_T_daily3 = mean(air_T_day3,1,'omitnan');
% net SW
SW_daily3 = mean(SW_day3,1,'omitnan');
runoff_daily3 = sum(runoff_day3);
runoffc_daily3 = sum(runoffc_day3);
Lake_albedo(Lake_albedo==0)=nan;
[nx, ny, nt] = size(Lake_albedo);
nt_trim = floor(nt/24)*24;      
ndays   = nt_trim / 24;
Lake_trim = Lake_albedo(:,:,1:nt_trim);
Lake_reshaped = reshape(Lake_trim, nx, ny, 24, ndays);
Lake_daily    = nanmean(Lake_reshaped, 3);                 % (nx, ny, ndays)
Lake_daily_mean = squeeze(nanmean(nanmean(Lake_daily, 1), 2)); % (ndays x 1)
Lake_daily_mean = Lake_daily_mean';
net_sw3 = SW_daily3(1:length(Lake_daily_mean)).*(1-Lake_daily_mean);
% lake depth
LDd3 = Lake_depth_plot(:,:,idx3);
LDd3(LDd3<=0)=nan;
LD_daily3 = squeeze(mean(LDd3,[1 2],'omitnan'));
v_index3 = find(vbm3>0,1,"first");
save('L3_vbmtime.mat','vbm3','air_T_daily3','SW_daily3','LD_daily3','v_index3','DOY3','net_sw3')