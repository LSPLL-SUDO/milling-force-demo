% 调用示例：45 钢直角切削
addpath('src');

tau_s = 600;          % 剪切屈服强度，MPa
b     = 2.0;          % 切削宽度，mm
h     = 0.05;         % 未变形切屑厚度，mm
alpha = 5  * pi/180;  % 前角
beta  = 25 * pi/180;  % 摩擦角

[Fc, Ft, phi] = merchant_force(tau_s, b, h, alpha, beta);

fprintf('剪切角 phi = %.2f deg\n', phi * 180/pi);
fprintf('主切削力 Fc = %.2f N\n', Fc);
fprintf('进给抗力 Ft = %.2f N\n', Ft);
