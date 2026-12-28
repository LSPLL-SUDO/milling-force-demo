# milling-force-demo

直角切削（正交切削）铣削力的基础计算示例，用于演示 GitHub 仓库的日常使用流程。

> 本仓库是学习用的最小可运行示例，模型为教科书级的 Merchant 剪切角模型，未考虑刀具跳动、尺寸效应与剪切区温度，不能直接用于工程预测。

## 模型

剪切面上的切削力（Merchant 模型）：

$$
F_c = \frac{\tau_s \, b \, h \, \cos(\beta - \alpha)}{\sin\varphi \, \cos(\varphi + \beta - \alpha)}
$$

Merchant 剪切角关系：

$$
2\varphi + \beta - \alpha = \frac{\pi}{2}
$$

其中：

| 符号 | 含义 | 单位 |
| --- | --- | --- |
| $\tau_s$ | 工件材料剪切屈服强度 | MPa |
| $b$ | 切削宽度 | mm |
| $h$ | 未变形切屑厚度 | mm |
| $\alpha$ | 刀具前角 | rad |
| $\beta$ | 摩擦角 | rad |
| $\varphi$ | 剪切角 | rad |

## 目录结构

```
.
├── README.md
├── .gitignore
└── src/
    ├── merchant_force.m    # Merchant 模型主函数
    └── demo_run.m          # 调用示例
```

## 快速开始

```matlab
addpath('src');
[Fc, Ft, phi] = merchant_force(600, 2.0, 0.05, 5*pi/180, 25*pi/180);
```

返回主切削力 Fc（N）、进给抗力 Ft（N）与剪切角 phi（rad）。

## 开发约定

- 一个改动一个分支，分支名用 `feature/` 或 `fix/` 前缀
- 提交信息使用 `类型: 简短描述`，类型取 `feat` / `fix` / `docs` / `refactor`
- 合并前先开 Pull Request，便于对比差异

## 许可

MIT
