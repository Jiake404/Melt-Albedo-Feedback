clear
clc
load("L1_vbmtime.mat")
load('L2_vbmtime.mat')
load('L3_vbmtime.mat')
load("L1_fb.mat")
load('L2_fb.mat')
load('L3_fb.mat')
load('runoffL.mat')
vice1 = runoff_daily1(v_index1+1:length(vbm1));
vice2 = runoff_daily2(v_index2+1:length(vbm2));
vice3 = runoff_daily3(v_index3+1:length(vbm3));
airT = [air_T_daily1(v_index1+1:length(vbm1)),air_T_daily2(v_index2+1:length(vbm2)),air_T_daily3(v_index3+1:length(vbm3))]-273.15;
runoff = [runoff_daily1(v_index1+1:length(vbm1)),runoff_daily2(v_index2+1:length(vbm2)),runoff_daily3(v_index3+1:length(vbm3))]*1000;
vbm = [vbm1(v_index1+1:length(vbm1));vbm2(v_index2+1:length(vbm2));vbm3(v_index3+1:length(vbm3))].*1000;
bm1 = vbm1(v_index1+1:length(vbm1));
bm2 = vbm2(v_index2+1:length(vbm2));
bm3 = vbm3(v_index3+1:length(vbm3));
sw1 = SW_daily1(v_index1+1:length(vbm1));
sw2 = SW_daily2(v_index2+1:length(vbm2));
sw3 = SW_daily3(v_index3+1:length(vbm3));
sw = [sw1,sw2,sw3];
% mdl1 = fitlm(sw1, bm1);
% mdl2 = fitlm(sw2, bm2);
% mdl3 = fitlm(sw3, bm3);
[mdl1,p1] = corrcoef(sw1, bm1);
[mdl2,p2] = corrcoef(sw2, bm2);
[mdl3,p3] = corrcoef(sw3, bm3);
[mdl,p] = corrcoef(sw, vbm);
ld1 = LD_daily1(v_index1+1:length(vbm1));
ld2 = LD_daily2(v_index2+1:length(vbm2));
ld3 = LD_daily3(v_index3+1:length(vbm3));
ld = [ld1',ld2',ld3'];
[mdl4,p4] = corrcoef(ld1, bm1);
[mdl5,p5] = corrcoef(ld2, bm2);
[mdl6,p6] = corrcoef(ld3, bm3);
[mdlld,pld] = corrcoef(ld, vbm);
vbm = vbm';
% fitting
vbmf = 35.45.*exp(0.1861.*(-6:0.1:10));
vbmm = 35.45.*exp(0.1861.*airT);
runofff = 12.64.*exp(0.1267.*(-6:0.1:10));
runoffm = 12.64.*exp(0.1267.*airT);
% ---- RMSE ----
RMSE = sqrt(mean((vbmm - vbm).^2));
R2=1-(sum((vbmm-vbm).^2)/sum((vbm-mean(vbm)).^2));
%%
figure
set (gcf,'Unit','centimeters','position',[10,5,14.8,23])
% plot1
ax = subplot(3,2,[1,2]);
set(ax,'position',[0.132 0.75 0.80 0.215])
hold on
h1=scatter(DOY1(v_index1+1:length(vbm1)),vbm1(v_index1+1:length(vbm1))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.902, 0.624, 0.000], 'DisplayName', ...
    sprintf('Lake 1'),'LineWidth',0.8);
h2=scatter(DOY2(v_index2+1:length(vbm2)),vbm2(v_index2+1:length(vbm2))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.337, 0.706, 0.914], 'DisplayName', ...
    sprintf('Lake 2'),'LineWidth',0.9);
h3=scatter(DOY3(v_index3+1:length(vbm3)),vbm3(v_index3+1:length(vbm3))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.000, 0.620, 0.451], 'DisplayName', ...
    sprintf('Lake 3'),'LineWidth',0.8);
h4=plot(DOY1(v_index1+1:length(vbm1)),vbm1(v_index1+1:length(vbm1))*1000,'-',"Color",[0.902, 0.624, 0.000]);
h5=plot(DOY2(v_index2+1:length(vbm2)),vbm2(v_index2+1:length(vbm2))*1000,'-',"Color",[0.337, 0.706, 0.914]);
h6=plot(DOY3(v_index3+1:length(vbm3)),vbm3(v_index3+1:length(vbm3))*1000,'-',"Color",[0.000, 0.620, 0.451]);
xlabel('DOY')
ylabel('Bottom ablation rate (mm/day)')
legend([h1,h2,h3],'Location','northeast');
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  a', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
ylim([0,200])
grid on
box on

%plot2
ax=subplot(3,2,3);
set(ax,'position',[0.132 0.4451 0.35 0.23])
hold on
h1=scatter(LD_daily1(v_index1+1:length(vbm1)),vbm1(v_index1+1:length(vbm1))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.902, 0.624, 0.000],...
    'LineWidth',0.8);
h2=scatter(LD_daily2(v_index2+1:length(vbm2)),vbm2(v_index2+1:length(vbm2))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.337, 0.706, 0.914],...
    'LineWidth',0.9);
h3=scatter(LD_daily3(v_index3+1:length(vbm3)),vbm3(v_index3+1:length(vbm3))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.000, 0.620, 0.451],...
    'LineWidth',0.8);
h4=plot(LD_daily1(v_index1+1:length(vbm1)),vbm1(v_index1+1:length(vbm1))*1000,'-',"Color",[0.902, 0.624, 0.000]);
h5=plot(LD_daily2(v_index2+1:length(vbm2)),vbm2(v_index2+1:length(vbm2))*1000,'-',"Color",[0.337, 0.706, 0.914]);
h6=plot(LD_daily3(v_index3+1:length(vbm3)),vbm3(v_index3+1:length(vbm3))*1000,'-',"Color",[0.000, 0.620, 0.451]);
text(4, 232.3, 'Lake 1: r=-0.51 p<0.001','FontSize',10,'FontName','Arial','Color',[0.902, 0.624, 0.000],'FontWeight','bold');
text(4, 210.3, 'Lake 2: r=-0.79 p<0.001','FontSize',10,'FontName','Arial','Color',[0.337, 0.706, 0.914],'FontWeight','bold');
text(4, 188.3, 'Lake 3: r=-0.51 p<0.001','FontSize',10,'FontName','Arial','Color',[0.000, 0.620, 0.451],'FontWeight','bold');
xlabel('Lake depth (m)')
ylabel('Bottom ablation rate (mm/day)')
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  b', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
ylim([0,250])
xlim([2,12])
grid on
box on

%plot4
ax=subplot(3,2,4);
set(ax,'position',[0.57 0.4451 0.35 0.23])
hold on
h1=scatter(SW_daily1(v_index1+1:length(vbm1)),vbm1(v_index1+1:length(vbm1))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.902, 0.624, 0.000],...
    'LineWidth',0.8);
h2=scatter(SW_daily2(v_index2+1:length(vbm2)),vbm2(v_index2+1:length(vbm2))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.337, 0.706, 0.914],...
    'LineWidth',0.9);
h3=scatter(SW_daily3(v_index3+1:length(vbm3)),vbm3(v_index3+1:length(vbm3))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.000, 0.620, 0.451],...
    'LineWidth',0.8);
vbmsw1 = 0.0753.*(0:1:400)+25.12;
vbmsw2 = 0.3074.*(0:1:400)+21.24;
vbmsw3 = 0.2425.*(0:1:400)-13.35;
text(70, 233.25, 'Total: r=0.37 p<0.001','FontSize',10,'FontName','Arial','Color','k','FontWeight','bold');
text(70, 212.84, 'Lake 1: r=0.44 p<0.005','FontSize',10,'FontName','Arial','Color',[0.902, 0.624, 0.000],'FontWeight','bold');
text(70, 192.43, 'Lake 2: r=0.61 p<0.001','FontSize',10,'FontName','Arial','Color',[0.337, 0.706, 0.914],'FontWeight','bold');
text(70, 172.02, 'Lake 3: r=0.61 p<0.001','FontSize',10,'FontName','Arial','Color',[0.000, 0.620, 0.451],'FontWeight','bold');
xlabel('Net shortwave radiation (W/m^{2})')
set(gca,'FontName','Arial','FontSize',12,'xtick',[0 100 200 300 400],'XTickLabel',{'0','100','200','300','400'})
%ntitle('  c', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
ylim([0,250])
% xlim([2,12])
grid on
box on

%plot3
ax=subplot(3,2,[5,6]);
set(ax,'position',[0.132 0.07 0.80 0.30])
hold on
h1=scatter(air_T_daily1(v_index1+1:length(vbm1))-273.15,vbm1(v_index1+1:length(vbm1))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.902, 0.624, 0.000],...
   'LineWidth',0.8);
h2=scatter(air_T_daily2(v_index2+1:length(vbm2))-273.15,vbm2(v_index2+1:length(vbm2))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.337, 0.706, 0.914], ...
    'LineWidth',0.9);
h3=scatter(air_T_daily3(v_index3+1:length(vbm3))-273.15,vbm3(v_index3+1:length(vbm3))*1000, 20, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.000, 0.620, 0.451],...
    'LineWidth',0.8);
h4=plot((-6:0.1:10),vbmf,'-','Color','k','LineWidth',0.8);
h5=scatter(air_T_daily1(v_index1+1:length(vbm1))-273.15,runoff_daily1(v_index1+1:length(vbm1))*1000, 10, 'o', 'MarkerFaceColor', [0.902, 0.624, 0.000], 'MarkerEdgeColor', [0.902, 0.624, 0.000],...
   'LineWidth',0.8);
h6=scatter(air_T_daily2(v_index2+1:length(vbm2))-273.15,runoff_daily2(v_index2+1:length(vbm2))*1000, 10, 'o', 'MarkerFaceColor', [0.337, 0.706, 0.914], 'MarkerEdgeColor', [0.337, 0.706, 0.914], ...
    'LineWidth',0.9);
h7=scatter(air_T_daily3(v_index3+1:length(vbm3))-273.15,runoff_daily3(v_index3+1:length(vbm3))*1000, 10, 'o', 'MarkerFaceColor', [0.000, 0.620, 0.451], 'MarkerEdgeColor', [0.000, 0.620, 0.451],...
    'LineWidth',0.8);
h8=plot((-6:0.1:10),runofff,'-.','Color','k','LineWidth',1);
xlabel('Temperature (°C)')
ylabel('Bottom ablation rate (mm/day)')
str = sprintf('Lake: y = 35.45*exp(0.1861x)\nR^{2} = 0.91');
text(-4.71, 132.98, str,'FontSize',12,'FontName','Arial');
str = sprintf('Firn/ice: y = 12.64*exp(0.1267x)\nR^{2} = 0.62');
text(-4.7371, 84.1019, str,'FontSize',12,'FontName','Arial');
% legend([h1,h2,h3],'Location','northeast');
set(gca,'FontName','Arial','FontSize',12,'ytick',[-50,0,50,100,150,200],'YTickLabel',{'','0','50','100','150','200'})
% 创建 textbox
annotation('textbox',...
    [0.5957 0.3229 0.2057 0.033],...
    'String',{'○ Lake   ● Firn/ice'},...
    'FontName','Arial',...
    'FitBoxToText','off',...
    'fontsize',12,...
    'BackgroundColor',[1 1 1]);
%ntitle('  d', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
ylim([-20,200])
xlim([-6,10])
grid on
box on


