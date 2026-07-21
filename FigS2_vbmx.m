clear;clc;
demname3 = 'L32dem.tif';
demname2 = 'L22dem.tif';
demname1 = 'L12dem.tif';
[~,R1] = geotiffread(demname1);
[~,R2] = geotiffread(demname2);
[dem3,R3] = geotiffread(demname3);
load('L1.mat')
BM1=zeros(size(Lambda));
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            ind11 = find(any(Lambda{i,j} > 0, 1), 1, 'first');
            ind21 = find(Lambda{i,j}(:,ind11)>0,1,'first');
            ind31 = ind21+external_water(i,j,ind11);
            BM1(i,j) = sum(Lambda{i,j}(ind31:end,end))*0.1;
        end
    end
end
for i = 1:size(Lake_depth_plot,1)
    for j = 1:size(Lake_depth_plot,2)
        bmn1(i,j) = length(find(Lake_depth_plot(i,j,:)>0))/24;
    end
end
tld1 = Lake_depth_plot(:,:,tt);
v_bm1 = 100*BM1./bmn1;
v_bm1(isnan(v_bm1))=0;
Tld1 = tld1(:);
Vbm1 = v_bm1(:);

info = geotiffinfo(demname1);
% lakedepth = squeeze(Lake_depth(:,:,days(i)*24-10));
% outputFile = 'vbm1.tif';
% geotiffwrite(outputFile, v_bm1, R1, ...
%             'CoordRefSysCode', info.GeoTIFFCodes.PCS);

load('L2.mat')
BM2=zeros(size(Lambda));
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            ind12 = find(any(Lambda{i,j} > 0, 1), 1, 'first');
            ind22 = find(Lambda{i,j}(:,ind12)>0,1,'first');
            ind32 = ind22+external_water(i,j,ind12);
            BM2(i,j) = sum(Lambda{i,j}(ind32:end,end))*0.1;
        end
    end
end
for i = 1:size(Lake_depth_plot,1)
    for j = 1:size(Lake_depth_plot,2)
        bmn2(i,j) = length(find(Lake_depth_plot(i,j,:)>0))/24;
    end
end
tld2 = Lake_depth_plot(:,:,tt);
v_bm2 = 100*BM2./bmn2;
v_bm2(isnan(v_bm2))=0;
Tld2 = tld2(:);
Vbm2 = v_bm2(:);

info = geotiffinfo(demname2);
% lakedepth = squeeze(Lake_depth(:,:,days(i)*24-10));
% outputFile = 'vbm2.tif';
% geotiffwrite(outputFile, v_bm2, R2, ...
%             'CoordRefSysCode', info.GeoTIFFCodes.PCS);


load('L3.mat')
BM3=zeros(size(Lambda));
for i = 1:size(Lambda,1)
    for j = 1:size(Lambda,2)
        if ~isempty(Lambda{i,j})
            ind13 = find(any(Lambda{i,j} > 0, 1), 1, 'first');
            ind23 = find(Lambda{i,j}(:,ind13)>0,1,'first');
            ind33 = ind23+external_water(i,j,ind13);
            BM3(i,j) = sum(Lambda{i,j}(ind33:end,end))*0.1;
        end
    end
end
for i = 1:size(Lake_depth_plot,1)
    for j = 1:size(Lake_depth_plot,2)
        bmn3(i,j) = length(find(Lake_depth_plot(i,j,:)>0))/24;
    end
end
tld3 = Lake_depth_plot(:,:,tt);
v_bm3 = 100*BM3./bmn3;
v_bm3(isnan(v_bm3))=0;
Tld3 = tld3(:);
Vbm3 = v_bm3(:);

info = geotiffinfo(demname3);
% lakedepth = squeeze(Lake_depth(:,:,days(i)*24-10));
% outputFile = 'vbm3.tif';
% geotiffwrite(outputFile, v_bm3, R3, ...
%             'CoordRefSysCode', info.GeoTIFFCodes.PCS);

figure
set (gcf,'Unit','centimeters','position',[10,5,12,10])
% set(gcf,'position',[0.49,0.11,0.36,0.38])
hold on
h1=scatter(Tld1,Vbm1*10, 8, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.902, 0.624, 0.000],...
    'LineWidth',0.8,'DisplayName','Lake 1');
h2=scatter(Tld2,Vbm2*10, 8, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.337, 0.706, 0.914],...
    'LineWidth',0.9,'DisplayName','Lake 2');
h3=scatter(Tld3,Vbm3*10, 8, 'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.000, 0.620, 0.451],...
    'LineWidth',0.8,'DisplayName','Lake 3');
xlim([0,25])
xlabel('Lake depth (m)')
ylabel('Bottom ablation rate (mm/day)')
legend([h1,h2,h3],'Location','southeast');
box on
grid on
% ntitle('  d', 'location', 'northwest','Fontname','Arial','fontsize',14,'fontweight','bold')
set(gca,'fontsize',12,'fontname','Arial')

