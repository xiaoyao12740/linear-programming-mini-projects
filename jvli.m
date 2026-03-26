%计算一个工地到两个料场分别的距离，结果取两位小数
x=input('请输入该工地坐标的横坐标: ');
y= input('请输入该工地坐标的纵坐标: ');
A = [5, 1];
B = [2, 7];
distance1 = norm([x, y] - A);
distance2 = norm([x, y] - B);
fprintf('这个工地的坐标 (%.2f, %.2f) 到料场A(5, 1)的距离为: %.2f\n', x, y, distance1);
fprintf('这个工地的坐标 (%.2f, %.2f) 到料场B(2, 7)的距离为: %.2f\n', x, y, distance2);