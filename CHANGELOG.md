# Metallic Glass Knowledge Base — 变更日志

## v7.1.5 (2026-05-20)

- **Bump**: Patch
- **变更说明**: 拆分温度历史重构物理可行性备忘录与文献调研地图
- **主要变动**:
  - 新增 [thermal-history-reconstruction-literature-map.md](E:\knowledgepaper\metallic glass\supporting-materials\appendices\thermal-history-reconstruction-literature-map.md)
  - 原可行性备忘录只保留单点温度历史重构的物理可行性、不可辨识边界和先验模型角色分析
  - 文献调研地图按六个方向组织，并让每个方向只回答四个固定问题
  - 同步更新主库专题入口和 `supporting-materials/README.md`

---

## v7.1.4 (2026-05-20)

- **Bump**: Patch
- **变更说明**: 将材料边界从金属玻璃/薄膜扩展为候选玻璃体系
- **主要变动**:
  - 明确当前目标是单点温度历史重构，不要求先实现薄膜温度历史测量
  - 将第六条调研方向修正为“候选玻璃体系与材料实现边界”
  - 纳入聚合物、分子/有机、氧化物/无机、金属和薄膜玻璃等候选体系
  - 将薄膜、涂层和叶片应用后移为机制清楚后的工程转化问题

---

## v7.1.3 (2026-05-20)

- **Bump**: Patch
- **变更说明**: 将温度历史重构主线调整为“单点先验模型优先”
- **主要变动**:
  - 明确温度历史信息无法由静态 MEFM 场替代，当前阶段先研究单点 `T(t)` 重构
  - 假设存在单点温度历史先验模型 `T_prior(t; theta)`，再分析玻璃读出能约束哪些历史参数
  - 将 MEFM 静态温度场重构后移为单点模型成立后的空间推广问题
  - 同步更新主库专题入口和 `supporting-materials/README.md` 中的附录说明

---

## v7.1.2 (2026-05-20)

- **Bump**: Patch
- **变更说明**: 修正温度历史重构备忘录中的 MEFM 先验定位
- **主要变动**:
  - 将 MEFM 从“完整温度历史先验”修正为“静态温度场/空间温度分布先验”
  - 明确玻璃薄膜承担时间累计热暴露记忆，热电偶承担少数实测锚点
  - 将目标改写为“MEFM 静态空间先验 + 工况时间模型 + 玻璃读出”的联合候选历史筛选
  - 同步更新主库专题入口和 `supporting-materials/README.md` 中的附录说明

---

## v7.1.1 (2026-05-19)

- **Bump**: Patch
- **变更说明**: 新增温度历史重构物理可行性备忘录
- **主要变动**:
  - 新增专题附录 [thermal-history-reconstruction-feasibility-memo.md](E:\knowledgepaper\metallic glass\supporting-materials\appendices\thermal-history-reconstruction-feasibility-memo.md)
  - 明确“完整连续温度历史 `T(t)` 无强先验不可唯一重构”的 no-go 判断
  - 给出热暴露谱、单状态变量模型、分布式弛豫谱模型、三类反例构造和可恢复性分级表
  - 在主库专题附录入口和 `supporting-materials/README.md` 中登记该备忘录

---

## v7.1 (2026-05-19)

- **Bump**: Minor
- **变更说明**: 主库瘦身、A1 文献增强、附属材料归档治理
- **主要变动**:
  - 主库头部版本更新为 `v7.1`
  - 按 Zotero 当前收藏夹重新核查四柱顶层文献条目数：A=53、B=65、C=17、D=16，总计 151
  - `A1-玻璃转变理论` 扩充至 38 篇并完成理论底座式重写
  - 新增 `B5-老化与记忆` 作为主库实验观测独立入口
  - A2-D3 从 ItemID 表格型内容瘦身为观点、机制和研制启示
  - 附属专题、诊断、Zotero 导入包、全文抽取、图片和脚本迁入 `supporting-materials/`
  - 新增 `supporting-materials/README.md` 作为附属材料索引

---

## v7.0 (2026-05-18)

- **Bump**: Major
- **变更说明**: 从“金属玻璃四柱知识库”升级为“广义玻璃记忆材料主索引 + 专题附录 + 证据矩阵”
- **主要变动**:
  - 主库头部版本更新为 `v7.0`
  - `other-fields` 正式升级为“跨体系证据层”
  - 新增专题附录 [glass-memory-materials-rd-guide.md](E:\knowledgepaper\metallic glass\supporting-materials\appendices\glass-memory-materials-rd-guide.md)
  - 新增证据矩阵 [glass-memory-materials-literature-matrix-2021-2026.md](E:\knowledgepaper\metallic glass\supporting-materials\appendices\glass-memory-materials-literature-matrix-2021-2026.md)
  - 新增全球学者画像 [global-glass-relaxation-top-scholars-2026.md](E:\knowledgepaper\metallic glass\supporting-materials\appendices\global-glass-relaxation-top-scholars-2026.md)
  - 新增评审框架 [knowledge-base-quality-rubric.md](E:\knowledgepaper\metallic glass\supporting-materials\audits\knowledge-base-quality-rubric.md)
  - 新增 v7.0 板块诊断 [knowledge-base-v7-section-audit.md](E:\knowledgepaper\metallic glass\supporting-materials\audits\knowledge-base-v7-section-audit.md)
  - 完成 `A1-玻璃转变理论` 示范级重写，形成可复用板块写法样板
  - 补齐 `D3-应用` 板块，新增 4 篇应用相关文献
  - 统一版本语义，声明归档中晚于 `2026-05-18` 的标签文件为历史草稿标签而非真实更新时间

---

## v6.0 (2026)

- **Bump**: Major
- **变更说明**: 完成四柱 A/B/C/D 主体重构
- **主要变动**:
  - 形成 A 理论 / B 实验 / C 计算 / D 材料设计四柱结构
  - B1 弛豫现象学整合原多子专题
  - 建立交叉知识脉络与 Zotero 映射
  - 保留 `D3-应用` 为空白待补充位

---

## v5.0-v5.1 (历史草稿标签)

- **说明**: `archive/` 中存在 `v5.0`、`v5.1` 及带未来日期标签的草稿文件。
- **当前解释**: 它们保留历史命名用于追踪演化，但不作为真实更新时间依据。

---

## v1.0 (2025-07)

- **Bump**: 初始创建
- **变更说明**: 初始版本
- **主要变动**:
  - 35 篇核心文献
  - A/B/C/D 四部分框架
