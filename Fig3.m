clear;clc
figure
set (gcf,'Unit','centimeters','position',[10,5,25,18])
ax=subplot(2,3,1);
set(ax,'position',[0.055,0.6122,0.25,0.34])
load('E:\paper2\5analysis\L1.mat')
EW1 = vol_ew(tt);
BM1 = vol_bm(tt);
Time1 = length(tindex:tt)/24;
% 绘图
yyaxis left
hold on
h = area((tindex:tt)./24, ...
    [vol_bm(tindex:tt)'*10000/1000000000 vol_ew(tindex:tt)'*10000/1000000000], ...
    'LineStyle','none');

% 指定颜色 (保持和 Python 图一致)
h(1).FaceColor = [95,152,198]/255;  % 蓝色，底部融化
h(2).FaceColor = [113 191 110]/255;   % 绿色，外部融水
% h(2).EdgeColor = 'none';
xx1 = (tindex:tt)./24;
h1=plot((tindex:tt)./24,vol(tindex:tt)*10000/1000000000,'-','LineWidth',1,'Color','k');

% X 轴格式化
set(gca,'XTick',[205 215 225 235])
% datetick('x','mm/dd','keeplimits','keepticks'); % 显示 月-日
set(gca,'Layer','top');  % 保证刻度显示在最上层
ylim([0,8e-3])
xlabel('DOY');
ylabel('Volume (km^{3})');
% legend({'Bottom ablation','External meltwater','Increased lake volumn'}, 'Location','northwest');
xlim([(tindex+1)/24 tt/24]);
grid on
box on
ax = gca;
ax.YColor = 'k';
ax.YAxis(1).Exponent = -3;
% 绘制堆叠面积图
% h=area(t_n(tindex+1:tt), [vol_bm(tindex+1:tt)' vol_ew(tindex+1:tt)'], 'LineStyle','none');

yyaxis right
hold on
plot((tindex+2:tt)./24,c,':','Color',[243,156,18]/255,'linewidth',2,'HandleVisibility','off')
%ylabel('Bottom ablation contribution (%)');
ylim([20,36])
set(gca,'fontname','Arial','fontsize',12,'YTick',[20,24,28,32,36])
ax = gca;
ax.YColor = [243,156,18]/255;
%ntitle('  a  Lake 1', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')


ax=subplot(2,3,2);
set(ax,'position',[0.37,0.6122,0.25,0.34])
load('E:\paper2\5analysis\L2.mat')
EW2 = vol_ew(tt);
BM2 = vol_bm(tt);
Time2 = length(tindex:tt)/24;
% 绘图
yyaxis left
hold on
xx2 = (tindex:tt)./24;
h = area((tindex:tt)./24, ...
    [vol_bm(tindex:tt)'*10000/1000000000 vol_ew(tindex:tt)'*10000/1000000000], ...
    'LineStyle','none');

% 指定颜色 (保持和 Python 图一致)
h(1).FaceColor = [95,152,198]/255;  % 蓝色，底部融化
h(2).FaceColor = [113 191 110]/255;   % 绿色，外部融水
% h(2).EdgeColor = 'none';
h1=plot((tindex:tt)./24,vol(tindex:tt)*10000/1000000000,'-','LineWidth',1,'Color','k');

% X 轴格式化
set(gca,'XTick',[180 200 220 240], ...
    'YTick',[0 0.003,0.006,0.009,0.012,0.015])
set(gca,'Layer','top');  % 保证刻度显示在最上层

xlabel('DOY');
% ylabel('Volume (km^{3})');
% legend({'Bottom ablation','External meltwater','Increased lake volumn'}, 'Location','northwest');
xlim([(tindex+1)/24 tt/24]);
ylim([0,0.015])
grid on
box on
ax = gca;
ax.YColor = 'k';
ax.YAxis(1).Exponent = -3;
% 绘制堆叠面积图
% h=area(t_n(tindex+1:tt), [vol_bm(tindex+1:tt)' vol_ew(tindex+1:tt)'], 'LineStyle','none');

yyaxis right
hold on
plot((tindex+2:tt)./24,c,':','Color',[243,156,18]/255,'linewidth',2,'HandleVisibility','off')
% ylabel('Bottom ablation contribution (%)');
ylim([12,42])
set(gca,'YTick',[12 18 24 30 36 42])
set(gca,'fontname','Arial','fontsize',12)
ax = gca;
ax.YColor = [243,156,18]/255;
%ntitle('  b  Lake 2', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')

ax=subplot(2,3,3);
set(ax,'position',[0.68,0.6122,0.25,0.34])
load('E:\paper2\5analysis\L3.mat')
EW3 = vol_ew(tt);
BM3 = vol_bm(tt);
Time3 = length(tindex:tt)/24;
% 绘图
yyaxis left
hold on
xx3 = (tindex:tt)./24;
h = area((tindex:tt)./24, ...
    [vol_bm(tindex:tt)'*10000/1000000000 vol_ew(tindex:tt)'*10000/1000000000], ...
    'LineStyle','none');

% 指定颜色 (保持和 Python 图一致)
h(1).FaceColor = [95,152,198]/255;  % 蓝色，底部融化
h(2).FaceColor = [113 191 110]/255;   % 绿色，外部融水
% h(2).EdgeColor = 'none';
h1=plot((tindex:tt)./24,vol(tindex:tt)*10000/1000000000,'-','LineWidth',1,'Color','k');

% X 轴格式化
set(gca,'XTick',[195 205 215 225 235], ...
    'YTick',[0 0.002,0.004,0.006,0.008,0.010,0.012])
set(gca,'Layer','top');  % 保证刻度显示在最上层

xlabel('DOY');
% ylabel('Volume (km^{3})');
ylim([0,0.012])
xlim([(tindex+1)/24 tt/24]);
grid on
box on
ax = gca;
ax.YColor = 'k';
ax.YAxis(1).Exponent = -3;
% 绘制堆叠面积图
% h=area(t_n(tindex+1:tt), [vol_bm(tindex+1:tt)' vol_ew(tindex+1:tt)'], 'LineStyle','none');

yyaxis right
hold on
plot((tindex+2:tt)./24,c,':','Color',[243,156,18]/255,'linewidth',2)
ylabel('Bottom ablation contribution (%)');
ylim([20,32])
set(gca,'YTick',[20 22 24 26 28 30 32])
set(gca,'fontname','Arial','fontsize',12)
ax = gca;
ax.YColor = [243,156,18]/255;
lgd = legend({'Bottom ablation volume','External runoff volume','Lake volume','Bottom ablation contribution'}, 'Location','southoutside','Orientation','horizontal');
lgd.Position = [0.0347,0.4894,0.9261,0.042];  % [左 下 宽 高]
% 增加图例项之间的垂直间距（通过改变高度 Position 的方法）
lgd.ItemTokenSize = [40,40];  % 改变图例标记大小，也能增加视觉间距
% 设置字体大小
lgd.FontSize = 12;
%ntitle('  c  Lake 3', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')



load("L1_fb.mat")
load('L2_fb.mat')
load('L3_fb.mat')
% lake1
vice1 = runoff_daily1(v_index1+1:length(vbm1));
vlake1 = vbm1(v_index1+1:length(vbm1))';
A_t1 = area_c1;
A_l1 = area_l1(v_index1+1:length(vbm1))';
A_i1  = A_t1-A_l1;
% mean melt rate with lake
mmr_L1 = (vice1.*(1-0.5).*A_i1+vlake1.*A_l1)./A_t1;
mmr_L11 = (vice1.*A_i1+vlake1.*A_l1)./A_t1;
% mean ice melt rate
mmr_I1 = vice1.*(1-0.5);
mmr_I11 = vice1;
% enhanced melt
dm1 = mmr_L1-mmr_I1;
dm11 = mmr_L11-mmr_I11;
% feedback
fb1 = dm1./mmr_I1;
fb11 = dm11./mmr_I11;

%lake2
vice2 = runoff_daily2(v_index2+1:length(vbm2));
vlake2 = vbm2(v_index2+1:length(vbm2))';
A_t2 = area_c2;
A_l2 = area_l2(v_index2+1:length(vbm2))';
A_i2  = A_t2-A_l2;
% mean melt rate with lake
mmr_L2 = (vice2.*(1-0.8).*A_i2+vlake2.*A_l2)./A_t2;
mmr_L21 = (vice2.*A_i2+vlake2.*A_l2)./A_t2;
% mean ice melt rate
mmr_I2 = vice2.*(1-0.8);
mmr_I21 = vice2;
% enhanced melt
dm2 = mmr_L2-mmr_I2;
dm21 = mmr_L21-mmr_I21;
% feedback
fb2 = dm2./mmr_I2;
fb21 = dm21./mmr_I21;

%lake3
vice3 = runoff_daily3(v_index3+1:length(vbm3));
vlake3 = vbm3(v_index3+1:length(vbm3))';
A_t3 = area_c3;
A_l3 = area_l3(v_index3+1:length(vbm3))';
A_i3  = A_t3-A_l3;
% mean melt rate with lake
mmr_L3 = (vice3.*(1-0.67).*A_i3+vlake3.*A_l3)./A_t3;
mmr_L31 = (vice3.*A_i3+vlake3.*A_l3)./A_t3;
% mean ice melt rate
mmr_I3 = vice3.*(1-0.67);
mmr_I31 = vice3;
% enhanced melt
dm3 = mmr_L3-mmr_I3;
dm31 = mmr_L31-mmr_I31;
% feedback
fb3 = dm3./mmr_I3;
fb31 = dm31./mmr_I31;

ax=subplot(2,3,4);
set(ax,'position',[0.0603,0.1016,0.25,0.34])
yyaxis left
hold on
plot(DOY1(v_index1+1:length(vbm1)),dm1.*1000,'-','LineWidth',1.5,'color','k')
% plot(DOY1(v_index1+1:length(vbm1)),dm11.*1000,'--','LineWidth',1,'color','k')
ylabel('Enhanced melt rate (mm km^{-2} day^{-1})')
ax = gca;
ax.YColor = 'k';   % 左轴颜色与折线一致
yyaxis right
plot(DOY1(v_index1+1:length(vbm1)),fb1.*100,'-','LineWidth',1.5,'Color',[0, 111, 187]/255)
% plot(DOY1(v_index1+1:length(vbm1)),fb11.*100,'--','LineWidth',1,'Color',[0, 111, 187]/255)
xlabel('DOY')
set(gca,'YLim',[0 300],'YTick',[0 60 120 180 240 300],'XTick',[205,215,225,235])
% ylabel('Feedback (%)')
ax = gca;
ax.YColor = [0, 111, 187]/255;   % 左轴颜色与折线一致
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  d', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
xlim([min(xx1),max(xx1)])
grid on
box on

ax=subplot(2,3,5);
set(ax,'position',[0.37,0.1016,0.25,0.34])
yyaxis left
hold on
plot(DOY2(v_index2+1:length(vbm2)),dm2.*1000,'-','LineWidth',1.5,'color','k')
% plot(DOY2(v_index2+1:length(vbm2)),dm21.*1000,'--','LineWidth',1,'color','k')
% ylabel('Enhanced melt rate (mm km^{-2} day^{-1})')
ax = gca;
ax.YColor = 'k';   % 左轴颜色与折线一致
yyaxis right
plot(DOY2(v_index2+1:length(vbm2)),fb2.*100,'-','LineWidth',1.5,'Color',[0, 111, 187]/255)
% plot(DOY2(v_index2+1:length(vbm2)),fb21.*100,'--','LineWidth',1,'Color',[0, 111, 187]/255)
xlabel('DOY')
% ylabel('Feedback (%)')
ax = gca;
ax.YColor = [0, 111, 187]/255;   % 左轴颜色与折线一致
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  e', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
xlim([min(xx2),max(xx2)])
grid on
box on

ax=subplot(2,3,6);
set(ax,'position',[0.68,0.1016,0.25,0.34])
yyaxis left
hold on
plot(DOY3(v_index3+1:length(vbm3)),dm3.*1000,'-','LineWidth',1.5,'color','k')
% plot(DOY3(v_index3+1:length(vbm3)),dm31.*1000,'--','LineWidth',1,'color','k')
set(gca,'YLim',[0 6],'YTick',[0 1 2 3 4 5 6])
ax = gca;
ax.YColor = 'k';   % 左轴颜色与折线一致
yyaxis right
plot(DOY3(v_index3+1:length(vbm3)),fb3.*100,'-','LineWidth',1.5,'Color',[0, 111, 187]/255)
% plot(DOY3(v_index3+1:length(vbm3)),fb31.*100,'--','LineWidth',1,'Color',[0, 111, 187]/255)
ylabel('Feedback (%)')
set(gca,'YLim',[0 180],'YTick',[0 30 60 90 120 150 180])
set(gca,'XTick',[195 205 215 225])
ax = gca;
ax.YColor = [0, 111, 187]/255;   % 左轴颜色与折线一致
xlabel('DOY')
set(gca,'FontName','Arial','FontSize',12)
%ntitle('  f', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
xlim([min(xx3),max(xx3)])
grid on
box on

% lgd = legend({'With runoff loss', 'Without runoff loss','With runoff loss', 'Without runoff loss'}, ...
%        'Location','southoutside','Orientation','horizontal');
% lgd.Position = [0.0885,0.0113,0.8186,0.042];  % [左 下 宽 高]
% % 增加图例项之间的垂直间距（通过改变高度 Position 的方法）
% lgd.ItemTokenSize = [40,40];  % 改变图例标记大小，也能增加视觉间距
% % 设置字体大小
% lgd.FontSize = 12;