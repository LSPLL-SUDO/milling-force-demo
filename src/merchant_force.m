function [Fc, Ft, phi] = merchant_force(tau_s, b, h, alpha, beta)
%MERCHANT_FORCE 直角切削（正交切削）Merchant 模型切削力估算
%
%   [Fc, Ft, phi] = merchant_force(tau_s, b, h, alpha, beta)
%
%   输入
%     tau_s  工件材料剪切屈服强度，MPa
%     b      切削宽度，mm
%     h      未变形切屑厚度，mm
%     alpha  刀具前角，rad
%     beta   摩擦角，rad
%
%   输出
%     Fc     主切削力，N
%     Ft     进给抗力（推力），N
%     phi    剪切角，rad
%
%   模型假设：直角自由切削、连续切屑、忽略刀具跳动与尺寸效应。

    narginchk(5, 5);

    if tau_s <= 0 || b <= 0 || h <= 0
        error('merchant_force:badInput', 'tau_s、b、h 必须为正数');
    end

    % Merchant 剪切角关系：2*phi + beta - alpha = pi/2
    phi = pi/4 - beta/2 + alpha/2;
    if phi <= 0
        error('merchant_force:badGeometry', '剪切角非正，请检查前角与摩擦角输入');
    end

    Fc = tau_s * b * h * cos(beta - alpha) / (sin(phi) * cos(phi + beta - alpha));
    Ft = Fc * tan(beta - alpha);
end
