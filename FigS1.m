clear
clc
%% 
L1 = xlsread("lake_depth_L1.xlsx",'2021');
L2 = xlsread("lake_depth_L2.xlsx",'2020');
L3 = xlsread("lake_depth_L3.xlsx",'2021');
aiL1 = L1(1,2)./1000000;
viL1 = L1(1,3)./1000000000;
arL1 = L1(2:end,2)./1000000;
vrL1 = L1(2:end,3)./1000000000;
tL1 = datetime(num2str(L1(2:end,1)),'InputFormat','yyyyMMdd') + hours(14);
aiL2 = L2(1,2)./1000000;
viL2 = L2(1,3)./1000000000;
arL2 = L2(2:end,2)./1000000;
vrL2 = L2(2:end,3)./1000000000;
tL2 = datetime(num2str(L2(2:end,1)),'InputFormat','yyyyMMdd') + hours(14);
aiL3 = L3(1,2)./1000000;
viL3 = L3(1,3)./1000000000;
arL3 = L3(2:end,2)./1000000;
vrL3 = L3(2:end,3)./1000000000;
tL3 = datetime(num2str(L3(2:end,1)),'InputFormat','yyyyMMdd') + hours(14);
load("L1area&vol.mat")
amL1 = lake_area;
vmL1 = lake_vol;
tindex1 = find(amL1>0,1,'first');
t_datetime1 = t_datetime;
load("L2area&vol.mat")
amL2 = lake_area;
vmL2 = lake_vol;
tindex2 = find(amL2>0,1,'first');
t_datetime2 = t_datetime + calyears(1);
load("L3area&vol.mat")
amL3 = lake_area;
vmL3 = lake_vol;
tindex3 = find(amL3>0,1,'first');
t_datetime3 = t_datetime;
%% plot
set (gcf,'Unit','centimeters','position',[10,10,21,10])
ax=subplot(1,2,1);
set(ax,'position',[0.10,0.18,0.36,0.75])
hold on
plot(datenum(tL1),arL1, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.902, 0.624, 0.000],'LineWidth',1);
h1=plot(datenum(t_datetime1(tindex1:length(amL1)-1)),amL1(tindex1:end-1)./1000000,'-','Color',[0.902, 0.624, 0.000],'linewidth',1.5,'DisplayName', ...
    sprintf('Lake 1'));
plot(datenum(tL2),arL2, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.337, 0.706, 0.914],'LineWidth',1);
h2=plot(datenum(t_datetime2(tindex2:length(amL2)-1)),amL2(tindex2:end-1)./1000000,'-','Color',[0.337, 0.706, 0.914],'linewidth',1.5,'DisplayName', ...
    sprintf('Lake 2'));
plot(datenum(tL3),arL3, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.000, 0.620, 0.451],'LineWidth',1);
h3=plot(datenum(t_datetime3(tindex3:length(amL3)-1)),amL3(tindex3:end-1)./1000000,'-','Color',[0.000, 0.620, 0.451],'linewidth',1.5,'DisplayName', ...
    sprintf('Lake 3'));
set(gca,'XTick',tickDates);                   
datetick('x','mm/dd','keeplimits','keepticks'); 
ylabel('Lake area (km^{2})')
ylim([0.4,2.2])
set(gca,'Layer','top');  
grid on
box on
set(gca,'FontName','Arial','FontSize',12)
lgd = legend([h1,h2,h3],'Location','southeast'); 
% set(lgd,'Box','on','Position',[0.63,0.79,0.19,0.11] ...
%    ,'NumColumns',2 ,'ItemTokenSize',[15,3]); 
% ntitle('  a', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')

ax=subplot(1,2,2);
set(ax,'position',[0.59,0.18,0.36,0.75])
hold on
plot(datenum(tL1),vrL1, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.902, 0.624, 0.000],'LineWidth',1);
plot(datenum(t_datetime1(tindex1:length(amL1)-1)),vmL1(tindex1:end-1)./1000000000,'-','Color',[0.902, 0.624, 0.000],'linewidth',1.5)
plot(datenum(tL2),vrL2, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.337, 0.706, 0.914],'LineWidth',1);
plot(datenum(t_datetime2(tindex2:length(amL2)-1)),vmL2(tindex2:end-1)./1000000000,'-','Color',[0.337, 0.706, 0.914],'linewidth',1.5)
plot(datenum(tL3),vrL3, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.000, 0.620, 0.451],'LineWidth',1);
plot(datenum(t_datetime3(tindex3:length(amL3)-1)),vmL3(tindex3:end-1)./1000000000,'-','Color',[0.000, 0.620, 0.451],'linewidth',1.5)
set(gca,'XTick',tickDates);                   
datetick('x','mm/dd','keeplimits','keepticks'); 
ylabel('Lake volume (km^{3})')
ylim([0,0.016])
set(gca,'Layer','top');  
grid on
box on
set(gca,'FontName','Arial','FontSize',12)
% ntitle('  b', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')

% yyaxis("right")
% hold on
% plot(datenum(tL1),vrL1, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.902, 0.624, 0.000]);
% % plot(datenum(t_datetime(tindex)),aiL1, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor',[0.902, 0.624, 0.000]);
% plot(datenum(t_datetime(tindex1:length(amL1)-1)),vmL1(tindex1:end-1)./1000000000,'-','Color',[0.902, 0.624, 0.000],'linewidth',2)
