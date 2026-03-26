%% 多资源约束的生产分配优化
% 问题描述：
%   有6个需求点，每个点需要 x_i + y_i = demand_i
%   两种资源（x和y）的使用受限于两个线性不等式约束
%   目标：最小化总使用量（sum(x)+sum(y)）
% 需求量
demand = [3, 5, 4, 7, 6, 11];

% 目标函数系数（12个变量：x1~x6, y1~y6）
% 最小化总用量 = 所有变量之和
f = ones(12, 1);

% 等式约束 Aeq * x = beq
% 每个需求点: x_i + y_i = demand_i
Aeq = zeros(6, 12);
beq = demand(:);
for i = 1:6
    Aeq(i, i) = 1;       % x_i
    Aeq(i, i+6) = 1;     % y_i
end

% 不等式约束 A * x <= b
% 这里用你提供的系数矩阵（但需要扩展到12列）
A_ineq = [1.25, 8.75, 0.5, 5.75, 3, 7.25, ...   % x1~x6 的系数
          0, 0, 0, 0, 0, 0; ...                   % y1~y6 的系数（假设不受此约束）
          1.25, 0.75, 4.75, 5, 6.5, 7.75, ...     % x1~x6 的系数
          0, 0, 0, 0, 0, 0];                      % y1~y6 的系数
b_ineq = [20; 20];

% 变量下界
lb = zeros(12, 1);

% 求解
options = optimoptions('linprog', 'Display', 'iter');
[x, fval, exitflag] = linprog(f, A_ineq, b_ineq, Aeq, beq, lb, [], options);

% 输出结果
if exitflag > 0
    fprintf('求解成功！\n');
    fprintf('最小化总用量: %.2f\n', fval);
    fprintf('\n各需求点分配方案:\n');
    fprintf('需求点\tx_i\ty_i\t总和\n');
    for i = 1:6
        fprintf('  %d\t%.2f\t%.2f\t%.2f\n', i, x(i), x(i+6), x(i)+x(i+6));
    end
else
    fprintf('求解失败，exitflag = %d\n', exitflag);
end