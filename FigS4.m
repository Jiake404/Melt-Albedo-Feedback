clear
clc
load("L1_vbmtime.mat")
load('L2_vbmtime.mat')
load('L3_vbmtime.mat')
load("L1_fb.mat")
load('L2_fb.mat')
load('L3_fb.mat')
%%
figure
set (gcf,'Unit','centimeters','position',[10,5,15,12])
subplot(2,1,1)
hold on
plot(178:253,air_T_daily1(178:253)-273.15,'.-','Color',[0.902, 0.624, 0.000],'LineWidth',1,'MarkerSize',8)
plot(178:253,air_T_daily2(178:253)-273.15,'.-','Color',[0.337, 0.706, 0.914],'LineWidth',1,'MarkerSize',8)
plot(178:253,air_T_daily3(178:253)-273.15,'.-','Color',[0.000, 0.620, 0.451],'LineWidth',1,'MarkerSize',8)
xlim([175,255])
ylabel('Air temperature (°C)')
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  a', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
box on
legend('Lake 1','Lake 2','Lake 3')

subplot(2,1,2)
hold on
plot(178:253,SW_daily1(178:253),'.-','Color',[0.902, 0.624, 0.000],'LineWidth',1,'MarkerSize',8)
plot(178:253,SW_daily2(178:253),'.-','Color',[0.337, 0.706, 0.914],'LineWidth',1,'MarkerSize',8)
plot(178:253,SW_daily3(178:253),'.-','Color',[0.000, 0.620, 0.451],'LineWidth',1,'MarkerSize',8)
xlim([175,255])
ylabel('Net shortwave radiation (W/m^2)')
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  b', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
box on
xlabel('DOY')