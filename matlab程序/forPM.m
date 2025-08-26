clc
clear;
n=15;
i=1;
j=1;
nub=0;
RM=xlsread('组件探测器通道活度测量值.xlsx');
fai_fast=xlsread('组件探测器通道快群中子通量密度.xlsx');
fai_slow=xlsread('组件探测器通道热群中子通量密度.xlsx');
tor_fast=xlsread('组件探测器通道快群U-235裂变截面.xlsx');
tor_slow=xlsread('组件探测器通道热群U-235裂变截面.xlsx');
PC=xlsread('2D组件相对功率计算值.xlsx');
RC=fai_fast.*tor_fast + fai_slow.*tor_slow;
deltaxy=RC./RM -1 ;
for i=1:n
    for j=1:n
        if(isnan(RM(i,j)) ~= 1)
            nub=nub+1;
        end
    end
end
x=zeros(1,nub);%行位置自变量
y=zeros(1,nub);%列位置自变量
z=zeros(1,nub);%因变量
now=1;
for i=1:n
    for j=1:n
        if(isnan(RM(i,j)) ~= 1)
            x(1,now)=i;
            y(1,now)=j;
            z(1,now)=deltaxy(i,j);
            now=now+1;
        end
    end
end

sf=fit([x',y'],z','poly33')
[fitresult, gof] = createFit(x, y, z)
%PM=PC./()
for i=1:n
    for j=1:n
        PM(i,j)=PC(i,j)/(fitresult(i,j)+1);
    end
end
xlswrite('2D组件相对功率实测重构值.xlsx',PM,'sheet1','A1') 
xline=linspace(1,15,15);
yline=linspace(1,15,15);
% [x,y]=meshgrid(1:1:15,1:1:15);
surf(xline,yline,PM);