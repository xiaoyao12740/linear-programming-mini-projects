syms v
a = 150;
b = 50;
c = 20;
d = 1000;
u = 4;
w = 1/1800;
vm=5;
fprintf('是否要忽略雨的方向？')
yorn=input('(1表示忽略，0表示不忽略):');
if yorn==1
    disp('据表达式可见，v在分母上，故v取最大值vm时淋雨量有最小值')
    min=(2*a*b+2*a*c+b*c)*w*d/vm;
    fprintf('最小总淋雨量：%d立方厘米\n',min);
else
    fprintf('淋雨的方向是？')
    torl=input('(1表示前面来雨，0表示后方来雨):');
    if torl==1
        sita = input('请输入雨线方向与竖直方向的夹角sita的值：');
        min = b*d/v*(c*cos(sita)+a*sin(sita)+a*v/u)*w;
    else
        alpha = input('请输入线方向与竖直方向的夹角alpha的值：');
        min=(b*c*w*cos(alpha)*d/v)+((b*a*w*d*abs(v-u*sin(alpha))/(v*u)));
    end
% 定义变量的范围
lb = 0; % 下界
ub = 5; % 上界
% 求解最小化问题
solution=fmincon(@(x) double(subs(min, [v], x)), [0], [], [], [], [], lb, ub);
% 打印结果
disp(['最优解：v=', num2str(solution)]);
disp(['最小总淋雨量：', num2str(double(subs(min, v, solution))),'立方厘米']);
end