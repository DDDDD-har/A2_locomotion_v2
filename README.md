# A2 普通行走训练重构

本项目建立新的 A2 普通行走训练基线，目标为站立、起步、行走、停车和再启动。优先核验出厂 `RL_LOCOMOTION_DEFAULT` 模型替换契约，再建立训练与部署一致的实现。

**当前状态：项目骨架和方案已建立；任务环境、训练入口和部署入口尚未实现。没有新训练模型，也没有真机部署。**

## 阅读顺序

1. [交接文档](HANDOFF.md)：当前状态、下一步及工作边界。
2. [执行约束](AGENTS.md)：后续 Codex 必须遵守的工程规则。
3. [详细技术方案](docs/TECHNICAL_PLAN.md)：架构、训练、奖励和验证设计。
4. [实施任务](docs/IMPLEMENTATION_TASKS.md)：阶段任务及交付条件。
5. [验收协议草案](docs/VALIDATION_PROTOCOL.md)：协议与阈值冻结方式。
6. [部署契约草案](contracts/deployment_contract.json)：已知事实与阻断项。

## 本地检查

仅需系统 Python 标准库，无需启动 Isaac、MuJoCo 或连接机器人：

```bash
cd /home/dan/simulation/Robot_sim/A2_locomotion_v2
python scripts/check_project.py
python scripts/check_project.py --require-deployable
```

第一条应通过结构和证据完整性检查；第二条应返回非零，原因是部署契约尚未闭合。这是预期结果，不是可部署声明。

## 目录职责

| 目录 | 职责 |
| --- | --- |
| `src/a2_locomotion/tasks/` | 后续 ManagerBased 任务的唯一实现 |
| `src/a2_locomotion/control/` | 后续可独立核验的观测、历史、命令和动作语义 |
| `assets/` | 资产清单和差异报告，不复制大模型资产 |
| `contracts/` | 固定版本的执行契约 |
| `configs/` | 阶段配置及实验模板 |
| `scripts/` | 项目检查；后续训练与评估入口 |
| `evaluation/` | 后续验收实现 |
| `tests/` | 后续有意义的契约与时序测试 |
| `evidence/` | 小型来源证据和哈希清单 |
| `runs/` | 未入库的训练产物 |

外部参考路径记录于 `configs/external_sources.json`。旧项目保持原位；新目录不是旧代码或模型的副本。没有安装依赖、注册 Gym 任务或导入旧训练环境。
