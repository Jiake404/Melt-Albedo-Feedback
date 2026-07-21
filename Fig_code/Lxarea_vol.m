clear
clc
% data perpare
load('L1_2021.mat')
startDate = datetime(2021,1,1,0,0,0);
t_datetime = startDate + hours(0:tt-1);
% ====================
tickDates = [];
for m = 1:12
    for d = [10 20 30]
        if d <= eomday(2021,m)   % 确保日期不超过该月天数
            tickDates(end+1) = datenum(datetime(2021,m,d)); %#ok<SAGROW>
        end
    end
end
for i = 1:size(Lake_depth_plot,3)
    lake_vol1(i) = nansum(nansum(squeeze(Lake_depth_plot(:,:,i))))*100*100;
end
save('L1area&vol.mat','tickDates','lake_area','lake_vol','t_datetime','lake_vol1');

load('L2_2020.mat')
startDate = datetime(2020,1,1,0,0,0);
t_datetime = startDate + hours(0:tt-1);
% ====================
tickDates = [];
for m = 1:12
    for d = [10 20 30]
        if d <= eomday(2020,m)   % 确保日期不超过该月天数
            tickDates(end+1) = datenum(datetime(2021,m,d)); %#ok<SAGROW>
        end
    end
end
save('L2area&vol.mat','tickDates','lake_area','lake_vol','t_datetime');

load('L3_2021.mat')
startDate = datetime(2021,1,1,0,0,0);
t_datetime = startDate + hours(0:tt-1);
% ====================
tickDates = [];
for m = 1:12
    for d = [10 20 30]
        if d <= eomday(2021,m)   % 确保日期不超过该月天数
            tickDates(end+1) = datenum(datetime(2021,m,d)); %#ok<SAGROW>
        end
    end
end
save('L3area&vol.mat','tickDates','lake_area','lake_vol','t_datetime');