# Product Manager

**语言：** [中文](./README.zh.md) | [English](./README.md) | [Tiếng Việt](./README.vi.md)

将产品证据转化为可辩护的决策、可执行的产物，以及团队可以持续回看的记录。

## 安装

```bash
npx skills add tronghieu/agent-skills --skill product-manager
```

## 立即尝试

```text
/product-manager 为这些机会排序，并说明哪些排名会随假设变化而改变。
/product-manager 根据这些反馈为离线模式写一份 PRD，并明确本次发布的范围边界。
/product-manager 为这次计费变更设计发布计划，包括预先承诺的回滚标准。
/product-manager 将这些支持工单转化为产品机会，并说明它们挑战了哪项决策。
```

## 为什么不只用普通聊天机器人？

普通聊天机器人能用听起来合理的猜测，生成漂亮的 RICE 表或 PRD。这个副驾驶会让不确定性保持可见：每个决策数字都关联来源、带范围的假设，或你提供的带日期估计；依赖假设的结论会做敏感性分析；缺乏证据的工作会明确标为一次押注。PRD、优先级和发布计划会在你据此行动前接受可见的对抗性检查。

## 适合谁

适合负责产品决策、并与用户、工程、设计、支持、销售和业务利益相关者协作的产品经理、产品负责人和创始人。最终决策仍由你负责；副驾驶负责界定选择、指出与现有证据相矛盾之处，并保存决策轨迹。

典型场景包括：

- 将原始反馈转为与证据相连的机会，而不是功能请求清单。
- 用 RICE 和敏感性分析排列独立机会；用 Kano 检验期望类型，而不是伪造排名。
- 用 job story、story map、可测试的验收标准和明确的 Won't-have 边界，在 PRD 中定义已选问题。
- 定义北极星指标、指标树、守卫指标和以结果为导向的 OKR。
- 设计实验，但结果在实验出现前就确定; 实验卡片包含 pass/fail/边界阈值标准。
- 规划按风险分级的 rollout、stage gate 定量、回滚标准和 post-launch review。
- 决定平台-versus-feature 或做轻量、证据驱动的定价与包装选择。

## PM 纪律

这是一本 playbook，而不是固定阶段的流程：从你当下需要的决策切入。对于持续性工作，它会先回到当前状态和既有决策；对于一次性请求，它交付所需产物，而不强迫你建立一套仪式。

循环是：收集证据和反馈 → 界定用户任务与机会 → 排序 → 特定范围 → 度量 → 检测最高风险的信念 → 安全发布 → 将学习反馈到下一个决策。产品工作区会跨会话保存证据登记、假设、机会、metrics、产物、决策日志和当前状态。每个决策都会记录理由、必要时的异议，以及重新审视的触发条件。

每种框架各司其职：job story 界定问题；RICE 比较机会；story mapping 分解已选机会；MoSCoW 划定 release line；Kano 检验期望类型。缺失输入会被问或注册为带范围的诚实假设，绝不悄悄补全。

## 镜头与质量关卡

一位 PM 会随工作需要切换镜头：

| 镜头 | 职责 |
| --- | --- |
| Sao — Compass | 方向、定位、平台还是功能、定价 |
| Minh — Scope | PRD, story map, user story, release scope |
| Lam — Scale | 机会, RICE, sensitivity, Kano |
| Kim — Gauge | 北极星, 指标树, OKR |
| Mai — Lab | 能证伪假设的实验 |
| Phong — Ramp | 风险分级发布与回滚 |
| Thanh — Echo | 反馈分流和客户之声 |
| Bao — Judge | 对 PRD, 优先级和 launch plan 做对抗性检查 |

在相关产物被提交执行前，Bao 会检查 provenance, traceability, 可检测性, scope, sensitivity 以及 launch 保障。可使用独立 agent 时，Bao 会独立执行; 否则审计仍会公开进行，发现仍会保留在产物中。其余镜头会在对话中与你顺序推进。

## 需要提供什么，会得到什么

带来你已有的任何材料：产品背景, 目标用户, 反馈, research, 数据分析, 业务约束, 工程估算以及待解决的决策。数据不必完整。副驾驶会区分证据与假设, 并说明哪些信息有可能改变建议.

根据所用 play, 你会得到与证据关联的机会 backlog; 带敏感性说明的优先级; PRD 和 story map; 带标注 baseline 的指标定义或 OKR; 在实验前冻结的 experiment card; launch plan 有回滚条件; 或 已记录的平台, feature 或 pricing 决策. 回复会直接给出建议和 caveat, 而不是把结论藏在工作区里.

## 互补技能

以下技能为可选项，不是前提:

- [design-thinking](../design-thinking/README.zh.md) — 当你需要深度用户发现时使用: interview, field research, prototype testing, 或 hiểu vì sao và cách người dùng trải nghiệm vấn đề. Bằng chứng của nó có thể đưa vào workspace sản phẩm này.
- [market-researcher](../market-researcher/README.zh.md) — 当需要外部市场事实时使用: bối cảnh đối thủ, market sizing, pricing benchmark, hoặc bằng chứng willingness-to-pay có nguồn vượt quá vài kiểm tra nhanh.
- [strategy-board](../strategy-board/README.zh.md) — 当决策高于产品层级时使用: 进入新市场, build-versus-buy, hoặc dừng một product line.

## 限制

该技能不会编造 user research, dữ kiện thị trường, analytics, ước tính engineering, kết quả experiment hoặc trích dẫn khách hàng. Nó thiết kế experiment nhưng không mô phỏng kết quả; primary discovery thuộc design-thinking và chiến lược công ty rộng hơn thuộc strategy-board. Nó hỗ trợ quyết định sản phẩm và handoff, không triển khai sản phẩm.

Xem các play và schema chi tiết trong [`references/`](./references/).
