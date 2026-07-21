clear
clc
load('L1_2021.mat')
startDate = datetime(2021,1,1,0,0,0);
%
for i = s_tnum:tt
    ld = squeeze(Lake_depth_plot(:,:,i));
    if i == s_tnum
        vol(i) = nansum(ld(:));%km2
    else
        vol(i) =  nansum(ld(:))-vol(s_tnum);
    end
    if i == s_tnum
        ew = 0;
    else
    ew = sum(external_water(:,:,s_tnum+1:i),3);
    end
    vol_ew(i) = nansum(ew(:))*0.1;
    vol_bm(i) = vol(i)-vol_ew(i);
end
tindex = find(vol>0,1,"first");
t_datetime = startDate + hours(0:tt-1);

% =============
tickDates = [];
for m = 1:12
    for d = [10 20 30]
        if d <= eomday(2021,m)   
            tickDates(end+1) = datenum(datetime(2021,m,d)); 
        end
    end
end
c = 100.*vol_bm(tindex+2:tt)./vol(tindex+2:tt);
c(c==100)=0;
save('L1.mat','t_datetime','vol_bm','vol_ew','vol','tindex','c','tt','s_tnum','tickDates',...
    'Lambda','external_water','Lake_depth_plot')

load('L2_2020.mat')
startDate = datetime(2020,1,1,0,0,0);

for i = s_tnum:tt
    ld = squeeze(Lake_depth_plot(:,:,i));
    if i == s_tnum
        vol(i) = nansum(ld(:));%km2
    else
        vol(i) =  nansum(ld(:))-vol(s_tnum);
    end
    if i == s_tnum
        ew = 0;
    else
    ew = sum(external_water(:,:,s_tnum+1:i),3);
    end
    vol_ew(i) = nansum(ew(:))*0.1;
    vol_bm(i) = vol(i)-vol_ew(i);
end
tindex = find(vol>0,1,"first");
t_datetime = startDate + hours(0:tt-1);

% =============
tickDates = [];
for m = 1:12
    for d = [1 16]
        if d <= eomday(2020,m)   
            tickDates(end+1) = datenum(datetime(2020,m,d)); 
        end
    end
end
c = 100.*vol_bm(tindex+2:tt)./vol(tindex+2:tt);
c(c==100)=0;
save('L2.mat','t_datetime','vol_bm','vol_ew','vol','tindex','c','tt','s_tnum','tickDates',...
    'Lambda','external_water','Lake_depth_plot')


load('L3_2021.mat')
startDate = datetime(2021,1,1,0,0,0);
% 方法1
for i = s_tnum:tt
    ld = squeeze(Lake_depth_plot(:,:,i));
    if i == s_tnum
        vol(i) = nansum(ld(:));%km2
    else
        vol(i) =  nansum(ld(:))-vol(s_tnum);
    end
    if i == s_tnum
        ew = 0;
    else
    ew = sum(external_water(:,:,s_tnum+1:i),3);
    end
    vol_ew(i) = nansum(ew(:))*0.1;
    vol_bm(i) = vol(i)-vol_ew(i);
end
tindex = find(vol>0,1,"first");
t_datetime = startDate + hours(0:tt-1);

% =============
tickDates = [];
for m = 1:12
    for d = [10 20 30]
        if d <= eomday(2021,m)   
            tickDates(end+1) = datenum(datetime(2021,m,d)); 
        end
    end
end
c = 100.*vol_bm(tindex+2:tt)./vol(tindex+2:tt);
c(c==100)=0;
save('L3.mat','t_datetime','vol_bm','vol_ew','vol','tindex','c','tt','s_tnum','tickDates',...
   'Lambda','external_water','Lake_depth_plot')
