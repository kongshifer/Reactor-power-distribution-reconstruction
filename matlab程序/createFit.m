function [fitresult, gof] = createFit(x, y, xy)
%CREATEFIT(X,Y,XY)
%  创建一个拟合。
%
%  要进行 '无标题拟合 1' 拟合的数据:
%      X 输入: x
%      Y 输入: y
%      Z 输出: xy
%  输出:
%      fitresult: 表示拟合的拟合对象。
%      gof: 带有拟合优度信息的结构体。
%
%  另请参阅 FIT, CFIT, SFIT.


%% 拟合: '无标题拟合 1'。
[xData, yData, zData] = prepareSurfaceData( x, y, xy );

% 设置 fittype 和选项。
ft = fittype( 'poly33' );

% 对数据进行模型拟合。
[fitresult, gof] = fit( [xData, yData], zData, ft );

% % 绘制数据拟合图。
% figure( 'Name', '无标题拟合 1' );
% %h = plot( fitresult, [xData, yData], zData );
% legend( h, '无标题拟合 1', 'xy vs. x, y', 'Location', 'NorthEast', 'Interpreter', 'none' );
% % 为坐标区加标签
% xlabel( 'x', 'Interpreter', 'none' );
% ylabel( 'y', 'Interpreter', 'none' );
% zlabel( 'xy', 'Interpreter', 'none' );
% grid on


