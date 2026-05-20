# 金属玻璃知识库 (Metallic Glass Knowledge Base)

> **版本**：v3.0 — 全面重构版
> **状态**：活跃维护 · 可更新 · 可纠错
> **更新时间**：2025年7月
> **覆盖文献**：~51篇论文 + 1部专著，涵盖9大知识板块
> **知识库位置**：E:\knowledgepaper\metallic glass\

---

## 📚 知识库总览

本知识库系统梳理金属玻璃 (Metallic Glasses, MGs) 的核心研究领域，以**研究共识**为骨架、**关键文献**为血肉，构建可学习、可更新、可纠错的知识体系。

### 板块导航

| 编号 | 知识板块 | 文献数 | 核心主题 |
|:---:|---------|:-----:|---------|
| Ⅰ | [基础理论](#ⅰ-基础理论-fundamental-theories) | 7 | 玻璃转变、势能图景、自由体积、模耦合理论、脆度 |
| Ⅱ | [弛豫与动力学](#ⅱ-弛豫与动力学-relaxation-and-dynamics) | 22 | α/β弛豫、空间异质性、记忆效应、回春、老化 |
| Ⅲ | [力学性能](#ⅲ-力学性能-mechanical-properties) | 4 | 剪切带、热历史效应、协同原子运动、变形机制 |
| Ⅳ | [结构与表征](#ⅳ-结构与表征-structure-and-characterization) | 6 | 三维原子结构、高熵非晶、中程有序、玻璃-玻璃转变 |
| Ⅴ | [金属玻璃薄膜](#ⅴ-金属玻璃薄膜-metallic-glass-films) | 7 | TFMG制备、性能、抗菌应用、离子束辅助沉积 |
| Ⅵ | [玻璃形成能力](#ⅵ-玻璃形成能力-glass-forming-ability) | 1 | GFA判据、γ参数 |
| Ⅶ | [制备与加工](#ⅶ-制备与加工-preparation-and-processing) | 1 | 高温BMG、组合方法 |
| Ⅷ | [晶化行为](#ⅷ-晶化行为-crystallization-behavior) | 2 | 纳米尺度晶化、薄膜晶化动力学 |
| Ⅸ | [综述与专著](#ⅸ-综述与专著-reviews-and-books) | 2 | 综合综述、教科书 |

---

## Ⅰ. 基础理论 (Fundamental Theories)

> **核心问题**：为什么液体会形成玻璃？玻璃转变的本质是什么？

### 1.1 玻璃转变的热力学理论

#### 自由体积理论 (Free Volume Theory)
- **核心思想**：液体中存在"自由体积"，当自由体积低于临界值时体系发生玻璃转变
- **Goldstein (1963)** 对自由体积、熵、焓三种理论进行了系统比较，通过Tg压力依赖性的分析 (dTg/dP = Δβ/Δα)，指出**单参数描述不足以解释玻璃转变**，熵或焓（而非自由体积）可能是决定玻璃转变的关键变量
> "The well-known equation of Davies and Jones for the pressure dependence of the glass transition temperature... depends on two independently testable hypotheses: that a one-parameter description of the excess thermodynamic functions is adequate, and that the glass transition occurs when some one thermodynamic function reaches a critical value."
> (Goldstein, 1963, *J. Chem. Phys.*)

#### 势能图景理论 (Potential Energy Landscape, PEL)
- **核心思想**：将玻璃看作在复杂高维势能面上运动的体系
- **Stillinger & Weber (1982)** 开创性地提出液体中"固有结构"(inherent structures) 的概念 — 每个瞬时构型可通过最速下降法映射到最近的势能极小值，揭示了液体中隐藏的有序性
- **势能图景的微观结构**：
  - **Ding et al. (2021)** 发现β弛豫过程中的鞍点态 (saddle states) 具有**普适的类液态特征**：短程有序和原子动力学在鞍点处独立于热历史和成分，短暂局域熔化的鞍点态"抹去"了先前的热历史记忆
  - **Zella et al. (2024)** 发现势能图景底部存在大量极小的"涟漪"(ripples)：在Cu₆₄.₅Zr₃₅.₅金属玻璃中，分隔不同结构态的能量势垒仅约**1 meV**量级，意味着**甚至量子涨落也足以克服这些势垒**—挑战了金属玻璃在局域原子层面完全冻结的传统假设

#### 脆度 (Fragility) 概念
- **Angell (1995)** 提出了液体行为的"强"(strong) 与"脆"(fragile) 分类框架，将弛豫液体的三个典型特征（非Arrhenius黏度、热容跳跃、弛豫时间分布）通过脆度关联在一起
- 脆度概念成为理解玻璃形成液体动力学的重要统一框架

### 1.2 玻璃转变的动力学理论

#### 模耦合理论 (Mode-Coupling Theory, MCT)
- **Götze (1998)** 概述了MCT的基本框架 — 将过冷液体动力学的急剧减慢描述为密度涨落模之间的非线性耦合导致的**动力学相变**，预测在临界温度Tc处出现遍历性到非遍历性的转变

#### 弹性模型 (Elastic Models)
- **Dyre et al. (1996)** 提出了**"推挤模型"(shoving model)**：黏性流动的活化能主要由剪切模量决定，因为流动需要局部弹性膨胀来创造空间
- **Jaccani et al. (2017)** 提出了**修正弹性模型**：综合考虑高频剪切模量和构型熵两个因素控制黏性流动活化能，对强和脆的玻璃形成体系均能更好地拟合平衡黏度

#### 阻挫理论 (Frustration-based Theory)
- **Tarjus et al. (2005)** 系统评述了基于阻挫的玻璃转变理论：液体中局域优先有序结构的扩展与全空间填充之间的**几何阻挫**，是导致过冷液体动力学急剧减慢的根源

### 📌 板块共识小结
1. 玻璃转变不能由单一参数完全描述 — 需要多维度理论框架
2. 势能图景理论提供了理解玻璃动力学的统一语言：从鞍点态的普适类熔特征到底部极低能量势垒的涟漪
3. 脆度概念和弹性模型从不同角度关联了结构、热力学和动力学
4. 模耦合理论和阻挫理论分别强调了动力学耦合和几何约束的核心作用

---

## Ⅱ. 弛豫与动力学 (Relaxation and Dynamics)

> **核心问题**：金属玻璃如何随时间演化？弛豫的微观机制是什么？

### 2.1 弛豫的基本模式

研究界普遍共识，金属玻璃的弛豫分为两种基本模式：

| 弛豫模式 | α-弛豫 (Primary) | β-弛豫 (Secondary) |
|---------|------------------|-------------------|
| **原子运动尺度** | 大尺度、协同原子重排 | 高度局域化的原子跳跃 |
| **激活温度** | Tg附近 | 宽温度范围（含室温以下） |
| **宏观表现** | 软化、黏性流动、能量耗散 | 塑性变形前驱体 |
| **热历史依赖性** | 达到α弛豫阶段后不依赖热路径 | 在β弛豫阶段依赖热历史 |

### 2.2 微观结构起源：空间异质性

宏观各向同性的金属玻璃在纳米尺度上存在显著的**结构异质性**：

- **直接实验证据 (Zhu et al., 2016)**：利用动态原子力显微镜 (AM-AFM) 首次直接观察到β弛豫期间纳米尺度结构异质性的演化，发现异质性退化遵循 **Kohlrausch-Williams-Watts (KWW) 扩展指数方程**，其特征弛豫时间和活化能与β弛豫的过剩焓释放一致
> "β-relaxation has long been attributed to localized motion of constituent molecules or atoms confined to isolated regions in glasses. However, direct experimental evidence to support this spatially heterogeneous scenario is still missing."
> (Zhu et al., 2016, *Nat. Commun.*)

- **结构异质性与力学行为的统一框架 (Qiao et al., 2019)**：系统综述指出局域结构异质性在弛豫、物理老化和变形过程中持续演化，是理解非晶合金**弹性、黏弹性、塑性和断裂**行为的关键

### 2.3 β弛豫的双重属性

- **Zhao et al. (2020)**：揭示β弛豫具有**可逆与不可逆**双重性质 — 不可逆部分对应局部缺陷的湮灭，可逆部分对应原子在局域构型间的可逆跳跃
- **Chen et al. (2025)**：发现不可逆β弛豫导致**电阻率升高**，提供了一种电学探测β弛豫的新手段；而可逆β弛豫变化无法通过电阻率检测体现
- **Stringe et al. (2022)**：在Pd₄₀Ni₄₀P₂₀体系中量化了α和β弛豫的**解耦动力学**：在0.96Tg多次退火循环不可逆地改变α弛豫响应，但β弛豫机制不受影响

### 2.4 室温弛豫与极慢动力学

- **Sun et al. (2023, Nat. Commun.)**：通过改进的分子动力学模拟，将定量弛豫测量延伸到**室温**，发现低温和室温弛豫遵循特征拉伸指数**β = 3/7**（与过冷液体截然不同），微观上表现为**通过局域原子应变消除缺陷**
> "Such aging dynamics originates from the release of energy, an intrinsic nature of out-of-equilibrium system, and manifests itself as the elimination of defects through localized atomic strains."
> (Sun et al., 2023, *Nat. Commun.*)

### 2.5 记忆效应 (Memory Effect)

记忆效应是指玻璃在特定热/力历史后表现出的非单调弛豫行为：

- **Kovacs记忆效应的活化熵控制 (Song et al., 2020)**：只有第二段退火过程具有**大活化熵 (S\*)** 时才会出现记忆效应，提供了统一理解热和非热系统中记忆效应的新视角
- **应变驱动的Kovacs类记忆效应 (Tong et al., 2023)**：在两步高→低应变激励中，应力不降反升再降，记忆效应在原子运动高度集体化（大应变、高温、长时激励）时增强
- **力学记忆与弛豫解耦 (Zhang et al., 2024)**：蠕变和应力松弛中的非单调活化能和动态异质性变化，源于应力产生的"快缺陷"与向"慢缺陷"转变/湮灭之间的**竞争**；应变演化仅依赖总加载时间和总恢复时间，而非顺序
- **Cui et al. (2017)**：从原子层面建立了黏弹性响应和记忆效应的理论框架

### 2.6 弛豫模式间的耦合与竞争

- **回春能力的预测 (Wang et al., 2026)**：提出**弛豫竞争系数 r = Eα/Eβ** 作为回春能力的有效预测指标
  - La-、CuZr-、Pd-基体系中，r值与回春能力**正相关** — 弱耦合有利于能量积累
  - 高熵/边际金属玻璃 (HEMGs/MMGs) 中关系反转 — 揭示两种不同的回春机制

- **深冷处理调控弛豫 (Zhang et al., 2022)**：β弛豫对热历史和初始自由体积**无记忆效应**，但深冷处理可产生高势能的局域致密区，贡献于更低活化能的**β'-弛豫**

### 2.7 弛豫的统一理论视角

- **Zhou et al. (2022)**：在间隙子理论 (interstitialcy theory) 框架内，总热流与剪切模量良好关联；Tg以下的弛豫**解耦为内应力弛豫和β弛豫**，α和β弛豫具有相似的**结构起源**但发生在不同空间尺度
- **Chen et al. (2025)**：结合准点缺陷理论 (QPD) 和分数阶黏弹性模型，发现模型参数χ的变化与**二十面体团簇**变化密切相关，"熵上升"原子与准点缺陷强关联 — 建立了弛豫的力学-物理统一视图
- **Duan et al. (2024)**：在高熵金属玻璃中建立了力学弛豫与平衡化动力学之间的连接
- **Sharma et al. (2025)**：La₅₅Al₂₅Co₂₀中Co诱导的动态异质性导致尖锐、强烈的β弛豫峰，老化降低自由体积和β弛豫强度

### 2.8 热路径依赖与遍历性

- **热路径的β依赖性 (Wang et al., 2023)**：等温和等时退火路径的差异仅在β弛豫阶段存在；达到**α弛豫阶段后不同热路径产生完全相同的玻璃态**，原因是α弛豫中协同原子运动的**遍历性特征**

### 2.9 普适流变标度律

- **Song et al. (2022, Nat. Mater.)**：发现玻璃流变学的**普适标度律**，将局域原子跳跃和松弛的累积效应统一在宏观流变行为框架内

### 📌 板块共识小结
1. α和β弛豫是两种基本弛豫模式，具有相同的结构起源但不同的空间尺度和热历史依赖性
2. 纳米尺度空间异质性是弛豫行为的结构根源 — 已有直接AFM实验证据
3. β弛豫具有可逆/不可逆双重属性，可通过电阻率等手段交叉验证
4. 室温弛豫遵循β=3/7的特征指数，通过局域原子应变消除缺陷
5. 记忆效应需要大活化熵作为关键条件
6. r = Eα/Eβ可作为回春能力的有效预测指标
7. 鞍点态具有普适类熔特征，解释了β弛豫中激活和弛豫阶段的解耦

---

## Ⅲ. 力学性能 (Mechanical Properties)

> **核心问题**：金属玻璃如何变形？剪切带如何产生？

### 3.1 剪切变形中的协同原子运动

- **Shiihara et al. (2026, Nat. Commun.)**：通过"冻结原子分析"发现CuZr金属玻璃的滞弹性变形由**数十个弹性关联的原子组（触发群, trigger groups）** 协同驱动，这些核心在初始构型中无明显的结构或弹性前驱体 — 挑战了"变形发生在缺陷区域"的传统观点
> "We reveal that anelastic deformation in CuZr metallic glasses is fundamentally driven by cooperative atomic motions of tens of atoms elastically linked to one another, forming trigger groups... These cores show no clear structural or elastic precursors in the initial configuration, challenging the idea that deformation occurs in defective regions."
> (Shiihara et al., 2026, *Nat. Commun.*)

### 3.2 热历史对力学性能的影响

热历史对金属玻璃的力学响应有决定性影响：

- **Mo et al. (2020)**：MD模拟发现冷却速率降低→高局域五重对称性多面体增多→**压缩强度提高**；但液体温度效应可忽略
- **Bordeenithikasem et al. (2024)**：Cu₄₃Zr₄₃Al₇Be₇ BMG中热历史显著影响力学性能，强调了在实际应用（航天部件）中必须对不同玻璃态零件进行**资格认证**
- **Wang et al. (2016)**：纳米压痕揭示剪切带起始的临界长度尺度与剪切模量相关，建立了热历史→剪切模量→**自催化剪切带生长的临界长度尺度**之间的定量关联

### 📌 板块共识小结
1. 变形由协同原子运动驱动，而非预设的结构缺陷
2. 热历史通过改变局域原子排列（如五重对称性团簇）影响力学性能
3. 剪切带起始的临界长度尺度与剪切模量直接相关

---

## Ⅳ. 结构与表征 (Structure and Characterization)

> **核心问题**：金属玻璃的原子结构是什么样的？

### 4.1 三维原子结构的实验确定

- **Yang et al. (2021, Nature)**：利用原子电子断层扫描 (AET) 技术**首次实验确定了非晶固体的三维原子结构**，揭示了短程和中程有序的精确排列
  - 这标志着玻璃结构研究从统计描述进入**单原子精度**的时代

### 4.2 高熵非晶合金

- **高熵诱导的玻璃-玻璃转变 (Luan et al., 2022, Nat. Commun.)**：在等原子比高熵金属玻璃NbNiZrTiCo中发现加热过程中发生**玻璃-玻璃相变**，释放的热量甚至超过后续晶化，伴随短程和中程有序的急剧重排，显著提升模量、硬度和热稳定性
> "Glass-to-glass transitions are useful for us to understand the glass nature... An unusual glass-to-glass phase transition is discovered during heating with an enormous heat release even larger than that of the following crystallization at higher temperatures."

- **高熵非晶合金研究进展 (Yuan, 2025)**：系统综述了高熵非晶合金的概念、成分体系、制备方法和性能，分析了非晶结构形成原因，展望了高通量材料设计

### 4.3 纳米尺度结构效应

- **Sohn et al. (2015, Nat. Commun.)**：金属玻璃纳米棒中原位加热晶化研究揭示，随直径减小晶化温度先降后升 — 源于表观黏度增加、成核概率降低和异质成核增强三个竞争因素的**非单调效应**

### 📌 板块共识小结
1. 三维原子结构已可以实现实验精度 — AET技术突破
2. 高熵效应可诱导玻璃-玻璃转变，开辟调控玻璃态的新途径
3. 纳米尺度下结构效应变得显著，影响热稳定性和晶化行为

---

## Ⅴ. 金属玻璃薄膜 (Metallic Glass Films)

> **核心问题**：薄膜形式金属玻璃有何独特性质和应用？

### 5.1 薄膜制备方法

- **磁控溅射**是最主要的制备手段，工作气压和溅射功率是控制薄膜生长的两个关键参数 (Liu et al., 2012)
  - 高气压→柱状生长模式→粗糙表面
  - 低气压→负生长指数→近乎原子级平整表面
- **离子束辅助沉积 (Jambur et al., 2025)**：在沉积过程中辐照薄膜表面可增强表面原子迁移率，获得**原子级平滑薄膜**，提高硬度和动力学稳定性，改变晶化路径

### 5.2 薄膜独特性能与应用

薄膜金属玻璃 (TFMGs) 具有块体金属玻璃所不具备或增强的独特性能：

| 特性 | 说明 | 应用 |
|------|------|------|
| **极低表面粗糙度** | 溅射条件可控实现近原子级平整 | MEMS/NEMS器件 |
| **优异耐腐蚀性** | 无晶界，化学均匀 | 生物医学涂层 |
| **抗菌性能** | Cu/Ag释放杀菌 | 医疗器械涂层 |
| **高硬度/模量** | 类似块体但可调谐 | 保护涂层 |
| **宽过冷液相区** | 便于微纳成型加工 | 微纳器件 |

### 5.3 关键综述

- **Chu et al. (2010, JOM)**：早期系统综述TFMG的制备、性能和应用
- **Chu et al. (2012, Thin Solid Films)**：详细综述TFMG的独特性能和潜在应用
- **Yiu et al. (2020, J. Appl. Phys.)**：前瞻性综述，重点在生物医学、传感器和摩擦学应用及商业化前景
- **Ketov et al. (2017)**：区分了平滑薄膜和团簇薄膜两种溅射模式，纳米玻璃结构与电荷输运和纳米力学性能的关系
- **Etiemble et al. (2017)**：Zr-Cu-Ag TFMG对金黄色葡萄球菌的强抗菌效果，展示了生物医学应用潜力

### 📌 板块共识小结
1. 磁控溅射是TFMG主要制备方法，Ar气压和功率控制薄膜形貌和成分
2. 离子束辅助沉积可进一步调控薄膜结构和性能
3. TFMGs在生物医学（抗菌涂层）、MEMS、保护涂层方面具有独特优势
4. 纳米玻璃结构为TFMG带来额外的性能调控维度

---

## Ⅵ. 玻璃形成能力 (Glass-Forming Ability)

> **核心问题**：如何量化预测合金体系的玻璃形成能力？

### 6.1 GFA判据

- **Lu et al. (2007)** 系统总结了BMG玻璃形成能力量化判据的发展，将所有GFA参数分为三个基本类别，统计验证表明**通用GFA指标γ仍是最可靠和最具适用性**的判据
> "Our statistical analysis, particularly the direct comparison with the σ parameter developed by Park et al., shows that the universal GFA indicator γ is still the best in terms of reliability and applicability."

### 📌 板块共识小结
1. γ参数是当前最可靠的GFA判据
2. 所有GFA参数可归为三个基本类别
3. 现有GFA参数存在局限性，需要进一步发展

---

## Ⅶ. 制备与加工 (Preparation and Processing)

> **核心问题**：如何开发新型BMG成分和优化制备工艺？

### 7.1 组合方法开发高温BMG

- **Li et al. (2019, Nature)**：利用**组合溅射方法**快速筛选Ir-Ni-Ta基非晶合金，开发出具有**高玻璃转变温度 (>1000K)** 的BMG，展示了高通量实验在加速BMG开发中的巨大潜力

### 📌 板块共识小结
1. 组合方法和高通量实验是加速新型BMG开发的有效策略
2. 高温BMG在极端环境（航天等）有重要应用前景

---

## Ⅷ. 晶化行为 (Crystallization Behavior)

> **核心问题**：金属玻璃如何晶化？哪些因素控制晶化动力学？

### 8.1 薄膜晶化动力学

- **Lee et al. (2016)**：利用纳米量热法研究了Cu₅₀Zr₅₀金属玻璃薄膜在极宽扫描速率范围 (13-21,000 K/s) 的晶化动力学：
  - **加热过程**：晶化是**生长控制**的，不遵循Arrhenius动力学，可由脆度模型（考虑Stokes-Einstein关系破缺）描述
  - **冷却过程**：晶化是**成核控制**的，薄膜的淬火速率远高于块体样品
  - 薄膜中升/降温临界速率的不对称性减小，暗示薄膜的晶化由**异质成核**控制

### 8.2 纳米尺度晶化效应

- **Sohn et al. (2015)**（见结构板块）：纳米棒直径减小导致非单调的晶化温度变化，受表观黏度、成核概率和异质成核三因素竞争控制

### 📌 板块共识小结
1. 晶化在加热与冷却过程中遵循不同机制（生长控制 vs 成核控制）
2. 薄膜中异质成核主导晶化，导致更高的所需淬火速率
3. 纳米尺度下出现非单调的尺寸效应

---

## Ⅸ. 综述与专著 (Reviews and Books)

### 9.1 综合综述

- **Nair et al. (2016)**："Process, structure, property and applications of metallic glasses" — 全面综述了金属玻璃的**工艺-结构-性能-应用**关系链，涵盖生物医学植入物、商业产品、机械部件、MEMS等

### 9.2 教科书籍

- **Stachurski, Wang & Tan (2021)**："An Introduction to Metallic Glasses and Amorphous Metals" (Elsevier) — 金属玻璃和非晶金属的系统性入门教材，ISBN: 978-0-12-819418-8

### 9.3 专题综述

- **Qiao et al. (2019, Prog. Mater. Sci.)**：结构异质性与力学行为 — 弛豫动力学的全面综述（见弛豫板块）
- **Chu et al. (2012) / Yiu et al. (2020)**：薄膜金属玻璃专题综述（见薄膜板块）
- **Tarjus et al. (2005)**：阻挫理论综述（见基础理论板块）
- **Yuan (2025)**：高熵非晶合金综述（见结构板块）

---

## 🔗 交叉知识脉络 (Cross-Cutting Themes)

### 脉络 1：热历史 — 贯穿所有性能维度
热历史 (thermal history) 影响：
- **弛豫行为**：决定β弛豫路径依赖性 vs α弛豫的遍历性 (Wang 2023)
- **力学性能**：冷却速率改变局域结构→影响强度和剪切带起始 (Mo 2020, Wang 2016)
- **晶化**：不同升温/降温路径的晶化机制不同 (Lee 2016)
- **实际应用**：航天部件需要对不同热历史零件进行资格审查 (Bordeenithikasem 2024)

### 脉络 2：空间异质性 — 结构-性能的核心桥梁
- 从AFM直接观察到力学行为 (Zhu 2016 → Qiao 2019)
- 到弛豫模式解耦的结构基础 (Zhou 2022)
- 再到回春效应的"结构异质性"唯象模型 (Wang 2026)

### 脉络 3：势能图景 (PEL) — 统一理论语言
- 固有结构 (Stillinger & Weber 1982)
- 鞍点态的普适类熔特征 (Ding 2021)
- 底部的1 meV涟漪 (Zella 2024)
- 贯穿从高能激发到极低能涨落的完整PEL图像

### 脉络 4：多尺度统一 — 从原子到宏观
- **原子尺度**：局域原子跳跃 (β弛豫)、二十面体团簇演化
- **纳米尺度**：空间异质性、剪切转变区 (STZ)
- **宏观尺度**：KWW弛豫、普适流变标度律 (Song 2022)

---

## 📖 完整参考文献索引

| # | 作者 | 年份 | 标题 | 期刊 | DOI | ItemID |
|---|------|------|------|------|-----|--------|
| 1 | Goldstein | 1963 | Some Thermodynamic Aspects of the Glass Transition | J. Chem. Phys. | 10.1063/1.1734202 | 1940 |
| 2 | Stillinger & Weber | 1982 | Hidden structure in liquids | Phys. Rev. A | 10.1103/PhysRevA.25.978 | 1944 |
| 3 | Angell | 1995 | Formation of Glasses from Liquids and Biopolymers | Science | 10.1126/science.267.5206.1924 | 1947 |
| 4 | Dyre et al. | 1996 | Local elastic expansion model... | Phys. Rev. B | 10.1103/PhysRevB.53.2171 | 1945 |
| 5 | Götze | 1998 | Essentials of Mode-Coupling Theory... | Condens. Matter Phys. | 10.5488/CMP.1.4.873 | 1948 |
| 6 | Tarjus et al. | 2005 | Frustration-based approach... | J. Phys.: Condens. Matter | 10.1088/0953-8984/17/50/R01 | 1942 |
| 7 | Lu et al. | 2007 | Recent progress in quantifying GFA... | Intermetallics | 10.1016/j.intermet.2006.10.017 | 1766 |
| 8 | Haruyama et al. | 2010 | Volume and enthalpy relaxation in Zr₅₅Cu₃₀Ni₅Al₁₀ BMG | Acta Mater. | 10.1016/j.actamat.2009.11.025 | 1840 |
| 9 | Chu et al. | 2010 | Thin film metallic glasses: Preparations... | JOM | 10.1007/s11837-010-0053-3 | 1753 |
| 10 | Liu et al. | 2012 | Deposition of multicomponent MG films... | Intermetallics | 10.1016/j.intermet.2011.10.007 | 1923 |
| 11 | Chu et al. | 2012 | Thin film metallic glasses: Unique properties... | Thin Solid Films | 10.1016/j.tsf.2012.03.092 | 1822 |
| 12 | Sohn et al. | 2015 | Nanoscale size effects in crystallization... | Nat. Commun. | 10.1038/ncomms9157 | 1595 |
| 13 | Nair et al. | 2016 | Process, structure, property and applications... | AIMS Mater. Sci. | 10.3934/matersci.2016.3.1022 | 1752 |
| 14 | Zhu et al. | 2016 | Intrinsic correlation between β-relaxation... | Nat. Commun. | 10.1038/ncomms11516 | 1758 |
| 15 | Lee et al. | 2016 | Crystallization behavior upon heating and cooling... | Acta Mater. | 10.1016/j.actamat.2016.08.076 | 1842 |
| 16 | Wang et al. | 2016 | Thermal history effect on shear band initiation... | J. Appl. Phys. | 10.1063/1.4954873 | 1856 |
| 17 | Cui et al. | 2017 | Atomic theory of viscoelastic response... | Phys. Rev. B | 10.1103/PhysRevB.96.094203 | 1801 |
| 18 | Jaccani et al. | 2017 | Modified elastic model for viscosity... | Phys. Rev. B | 10.1103/PhysRevB.96.224201 | 1946 |
| 19 | Ketov et al. | 2017 | Formation of nanostructured MG thin films... | Heliyon | 10.1016/j.heliyon.2016.e00228 | 1919 |
| 20 | Etiemble et al. | 2017 | Innovative Zr-Cu-Ag thin film MG... | J. Alloys Compd. | 10.1016/j.jallcom.2016.12.259 | 1922 |
| 21 | Li et al. | 2019 | High-temperature BMGs by combinatorial methods | Nature | 10.1038/s41586-019-1145-z | 1809 |
| 22 | Qiao et al. | 2019 | Structural heterogeneities and mechanical behavior... | Prog. Mater. Sci. | 10.1016/j.pmatsci.2019.04.005 | 1796 |
| 23 | Zheng et al. | 2019 | Temperature-resistance sensor arrays... | Scripta Mater. | 10.1016/j.scriptamat.2019.04.027 | 1846 |
| 24 | Mo et al. | 2020 | Effect of thermal history on structure... | J. Non-Cryst. Solids | 10.1016/j.jnoncrysol.2019.119742 | 1832 |
| 25 | Zhao et al. | 2020 | Reversible and irreversible β-relaxations... | Phys. Rev. B | 10.1103/PhysRevB.101.094203 | 1811 |
| 26 | Song et al. | 2020 | Activation Entropy as Key Factor... | Phys. Rev. Lett. | 10.1103/PhysRevLett.125.135501 | 1858 |
| 27 | Yiu et al. | 2020 | Thin film metallic glasses: Properties... | J. Appl. Phys. | 10.1063/1.5122884 | 1854 |
| 28 | Yang et al. | 2021 | Determining 3D atomic structure... | Nature | 10.1038/s41586-021-03354-0 | 1810 |
| 29 | Ding et al. | 2021 | Universal nature of saddle states... | Mater. Today Phys. | 10.1016/j.mtphys.2021.100359 | 1848 |
| 30 | Stachurski et al. | 2021 | Introduction to MGs and Amorphous Metals | Book (Elsevier) | ISBN 978-0-12-819418-8 | 1823 |
| 31 | Luan et al. | 2022 | High-entropy induced glass-to-glass transition | Nat. Commun. | 10.1038/s41467-022-29789-1 | 1812 |
| 32 | Song et al. | 2022 | Universal scaling law of glass rheology | Nat. Mater. | 10.1038/s41563-021-01185-y | 1808 |
| 33 | Zhou et al. | 2022 | Shear modulus and thermal effects... | J. Mater. Sci. Technol. | 10.1016/j.jmst.2021.05.081 | 1912 |
| 34 | Zhang et al. | 2022 | Manipulation of relaxation... through cryogenic treatment | J. Alloys Compd. | 10.1016/j.jallcom.2021.162407 | 1929 |
| 35 | Stringe et al. | 2022 | Decoupled alpha and beta relaxation... | J. Alloys Compd. | 10.1016/j.jallcom.2022.165386 | 1909 |
| 36 | Sun et al. | 2023 | Distinct relaxation mechanism at room temperature | Nat. Commun. | 10.1038/s41467-023-36300-x | 1813 |
| 37 | Tong et al. | 2023 | Strain-driven Kovacs-like memory effect... | Nat. Commun. | 10.1038/s41467-023-44187-x | 1888 |
| 38 | Wang et al. | 2023 | Achieving identical glassy state... | Sci. China Mater. | 10.1007/s40843-023-2478-6 | 1918 |
| 39 | Zella et al. | 2024 | Ripples in the bottom of the PEL... | Nat. Commun. | 10.1038/s41467-024-45640-1 | 1889 |
| 40 | Zhang et al. | 2024 | Mechanical memory and relaxation decoupling... | Int. J. Mech. Sci. | 10.1016/j.ijmecsci.2024.109661 | 1834 |
| 41 | Duan et al. | 2024 | Connection between Mechanical Relaxation... | Phys. Rev. Lett. | 10.1103/PhysRevLett.132.056101 | 1862 |
| 42 | Bordeenithikasem et al. | 2024 | Effect of thermal history on BMG spacecraft... | Materialia | 10.1016/j.mtla.2024.102298 | 1850 |
| 43 | Chen et al. | 2025 | Unveiling Irreversible β-Relaxations... via ER | Metals | 10.3390/met15020196 | 1824 |
| 44 | Shen et al. | 2025 | Linking pressure dependence... to α- and β-relaxations | Sci. Adv. | — | 1821 |
| 45 | Jambur et al. | 2025 | Ion beam assisted deposition of TFMG | Thin Solid Films | 10.1016/j.tsf.2025.140612 | 1836 |
| 46 | Yuan | 2025 | 高熵非晶合金研究进展 | 材料工程 | 10.11868/j.issn.1001-4381.2023.000865 | 1880 |
| 47 | Chen et al. | 2025 | Dynamic relaxation: unified view from QPD... | Int. J. Eng. Sci. | 10.1016/j.ijengsci.2025.104394 | 1931 |
| 48 | Sharma et al. | 2025 | Thermomechanical relaxation and aging... | J. Chem. Phys. | 10.1063/5.0291893 | 1916 |
| 49 | Wang et al. | 2026 | Effective criterion for predicting rejuvenation... | Acta Mater. | 10.1016/j.actamat.2025.121702 | 1736 |
| 50 | Shiihara et al. | 2026 | Cooperative atomic motion during shear... | Nat. Commun. | 10.1038/s41467-026-68308-4 | 1815 |

---

## 🛠 知识库使用说明

### 更新机制
- **新增文献** → 按照主题归类至相应板块 → 提取核心发现 → 更新共识小结
- **纠正错误** → 直接修改争议点 → 在板块末尾注明修正记录
- **结构优化** → 如有新交叉脉络出现，添加至"交叉知识脉络"部分

### Zotero文献库映射
| 知识板块 | Zotero Collection | Collection ID |
|---------|-----------------|---------------|
| 基础理论 | fundamental-theories | 57 |
| 弛豫与动力学 | relaxation-and-dynamics | 50 |
| 力学性能 | mechanical-properties | 51 |
| 结构与表征 | structure-and-characterization | 53 |
| 金属玻璃薄膜 | metallic glass film | 48 |
| 玻璃形成能力 | glass-forming-ability | 54 |
| 制备与加工 | preparation-and-processing | 52 |
| 晶化行为 | crystallization-behavior | 58 |
| 综述与专著 | reviews-and-books | 55 |

---

> **维护原则**：本知识库以**研究共识**为核心输出，每条关键结论均有文献支撑。所有引用均标注源文献的Item ID，可通过Zotero快速定位原文。欢迎纠错和补充。
