# 金属玻璃知识库 (Metallic Glass Knowledge Base)

> **版本**：v4.0 — 物理机制深度扩展版
> **状态**：活跃维护 · 可更新 · 可纠错
> **更新时间**：2026年4月
> **覆盖文献**：~72篇论文 + 1部专著，涵盖9大知识板块
> **知识库位置**：E:\knowledgepaper\metallic glass\
> **本次更新 (v4.0)**：所有板块的物理机制大幅深化，新增活化熵—记忆效应机制详解、弛豫竞争系数r的完整物理图像、MD模拟的原子激活微观证据、剪切变形中触发群的瞬态激发机制；引入6张关键论文图片，强化物理直观性

---

## 📚 知识库总览

本知识库系统梳理金属玻璃 (Metallic Glasses, MGs) 的核心研究领域，以**研究共识**为骨架、**关键文献**为血肉，构建可学习、可更新、可纠错的知识体系。

### 板块导航

| 编号 | 知识板块 | 文献数 | 核心主题 |
|:---:|---------|:-----:|---------|
| Ⅰ | [基础理论](#ⅰ-基础理论-fundamental-theories) | 7 | 玻璃转变、势能图景、自由体积、模耦合理论、脆度 |
| Ⅱ | [弛豫与动力学](#ⅱ-弛豫与动力学-relaxation-and-dynamics) | 39 | α/β/β'弛豫、空间异质性、记忆效应、回春、老化、流动单元、JG弛豫 |
| Ⅲ | [力学性能](#ⅲ-力学性能-mechanical-properties) | 5 | 剪切带、热历史效应、协同原子运动、变形机制、纳米尺寸效应 |
| Ⅳ | [结构与表征](#ⅳ-结构与表征-structure-and-characterization) | 6 | 三维原子结构、高熵非晶、中程有序、玻璃-玻璃转变 |
| Ⅴ | [金属玻璃薄膜](#ⅴ-金属玻璃薄膜-metallic-glass-films) | 7 | TFMG制备、性能、抗菌应用、离子束辅助沉积 |
| Ⅵ | [玻璃形成能力](#ⅵ-玻璃形成能力-glass-forming-ability) | 1 | GFA判据、γ参数 |
| Ⅶ | [制备与加工](#ⅶ-制备与加工-preparation-and-processing) | 1 | 高温BMG、组合方法 |
| Ⅷ | [晶化行为](#ⅷ-晶化行为-crystallization-behavior) | 3 | 纳米尺度晶化、薄膜晶化动力学、晶化度与力学性能 |
| Ⅸ | [综述与专著](#ⅸ-综述与专著-reviews-and-books) | 3 | 综合综述、弛豫综述、教科书 |

---

## Ⅰ. 基础理论 (Fundamental Theories)

> **核心问题**：为什么液体会形成玻璃？玻璃转变的本质是什么？

### 1.1 玻璃转变的热力学理论

#### 自由体积理论 (Free Volume Theory) 及其局限性
- **核心思想**：液体中存在"自由体积"（原子实际占有体积与体系总体积之差），当自由体积低于临界值时，原子无法重排，体系发生玻璃转变
- **Goldstein (1963)** 对自由体积、熵、焓三种理论进行了系统比较。通过分析玻璃转变温度的**压力依赖性** (dTg/dP = Δβ/Δα，其中Δβ为膨胀系数差、Δα为压缩系数差)，指出**单参数描述不足以解释玻璃转变**：
  - 若自由体积是决定性变量，则dTg/dP应由*仅*Δβ/Δα决定
  - 实验数据显示dTg/dP的值与Δβ/Δα不完全一致，表明需考虑熵或焓的贡献
  - **关键结论**：玻璃转变不是由单一热力学变量的临界值触发，而是多维度的动力学-热力学耦合过程
> "The well-known equation of Davies and Jones for the pressure dependence of the glass transition temperature... depends on two independently testable hypotheses: that a one-parameter description of the excess thermodynamic functions is adequate, and that the glass transition occurs when some one thermodynamic function reaches a critical value."
> (Goldstein, 1963, *J. Chem. Phys.*)

#### 势能图景理论 (Potential Energy Landscape, PEL)
- **核心思想**：将玻璃看作在复杂高维势能面上运动的体系。体系状态由3N维构型空间中的点表示，该空间被划分为由势能鞍面分隔的"盆地"(basins)
- **Stillinger & Weber (1982)** 开创性地提出液体中**"固有结构"(inherent structures)**的概念：
  - 对每个瞬时液体构型施加最速下降法淬火至最近的势能极小值
  - 液体中的所有结构信息（短程有序等）在对应的固有结构中已存在
  - 揭示了液体中隐藏的有序性——液体的无序实际上是热涨落在多个固有结构间快速切换的表象
- **势能图景的层级结构**（从高能到低能）：
  - **鞍点态 (Saddle States) — Ding et al. (2021)**：β弛豫过程中的过渡态具有**普适的类液态特征**——短程有序和原子动力学在鞍点处独立于热历史和成分，"短暂局域熔化"抹去了先前的热历史记忆。这解释了为何β弛豫可逆部分不改变整体能量态
  - **极小值盆地 (Minima Basins)**：每个盆地代表一组结构相似的原子配置
  - **底部的"涟漪" (Ripples) — Zella et al. (2024)**：在Cu₆₄.₅Zr₃₅.₅金属玻璃中，分隔不同结构态的能量势垒仅约**1 meV**量级——这意味着**甚至量子零点振动也足以克服这些势垒**。这挑战了金属玻璃在局域原子层面完全冻结的传统假设，暗示即使在极低温度下也存在构型涨落

#### 脆度 (Fragility) 概念
- **Angell (1995)** 提出了液体行为的"强"(strong) 与"脆"(fragile) 分类框架，将弛豫液体的三个典型特征——**非Arrhenius黏度**（表现为VFT温度依赖性而非简单Arrhenius）、**热容跳跃**（ΔCp在Tg处的突变幅度）、**弛豫时间分布宽度**（体现为非指数参数βKWW）——通过脆度指数m关联在一起
- 脆度成为衡量过冷液体"偏离Arrhenius行为的程度"的标尺，为不同玻璃体系之间的行为比较提供统一框架

### 1.2 玻璃转变的动力学理论

#### 模耦合理论 (Mode-Coupling Theory, MCT)
- **Götze (1998)** 概述了MCT的基本框架——将过冷液体动力学的急剧减慢描述为密度涨落模之间的**非线性耦合**导致的**理想动力学相变**
- **关键预测**：存在临界温度Tc（通常约1.2Tg），在Tc处体系从**遍历性**(ergodic)跨越到**非遍历性**(non-ergodic)——该转变在真实体系中因跳跃扩散(jump diffusion)而被"涂抹"，但MCT捕获了过冷液体中"笼效应"(cage effect)的核心物理

#### 弹性模型 (Elastic Models)
- **Dyre et al. (1996)** 提出了**"推挤模型"(shoving model)**：黏性流动的活化能主要由高频剪切模量G∞决定。物理图像为：一次流动事件要求周围原子弹性膨胀以创造空间，所需能量∝ G∞，解释了为何黏度与剪切模量高度相关
- **Jaccani et al. (2017)** 提出了**修正弹性模型**：综合考虑高频剪切模量G∞和**构型熵Sc**两个因素。该模型能同时拟合"强"（如SiO₂）和"脆"（如OTP-邻三联苯）体系的平衡黏度，克服了原始推挤模型仅对强体系有效的局限性

#### 阻挫理论 (Frustration-based Theory)
- **Tarjus et al. (2005)** 系统评述了基于阻挫的玻璃转变理论：液体中局域优先有序结构（如二十面体短程序）的扩展与三维空间填充的欧几里得几何约束之间存在**不可调和的矛盾**（类似于球体无法无缝填充平直空间），导致过冷液体动力学急剧减慢

### 📌 板块共识小结
1. 玻璃转变不能由单一参数完全描述——需要多维度（体积+熵/焓+动力学）框架
2. 势能图景理论提供了理解玻璃动力学的统一语言：从鞍点态（~kBTg量级过渡态）到底部极低能量势垒的涟漪（~1 meV）
3. 脆度概念和弹性模型从不同角度关联了结构、热力学和动力学
4. MCT给出了"笼效应"的理想化描述，阻挫理论补充了几何约束的视角

---

## Ⅱ. 弛豫与动力学 (Relaxation and Dynamics)

> **核心问题**：金属玻璃如何随时间演化？弛豫的微观机制是什么？

### 2.1 弛豫的基本模式

研究界普遍共识，金属玻璃的弛豫分为基本模式：

| 弛豫模式 | α-弛豫 (Primary) | β-弛豫 (Secondary/Slow) | β'-弛豫 (Fast Secondary) |
|---------|------------------|------------------------|--------------------------|
| **原子运动尺度** | 大尺度、协同原子重排（逾渗级） | 局域但涉及原子级联激发 | 高度局域、孤立原子团激活 |
| **激活能** | 最高（~Tg附近） | ~26 RTg ≈ 1.0 eV | ~0.5 eV，约慢β的一半 |
| **微观图像** | 逾渗通过整个弹性基体 | 串状(string-like)原子级联运动 | 单个局域事件的激发 |
| **温度范围** | Tg附近及过冷液体 | 宽温度范围（含室温以下） | 更低温度范围 |
| **可逆性** | 不可逆（遍历性重排） | 可逆+不可逆双重属性 | — |
| **逾渗特征** | 全局逾渗(percolation) | 局域化，被硬区包围 | 完全孤立 |

### 2.2 β弛豫的精细结构：快β'与慢β的双峰发现

- **Wang et al. (2015, Nat. Commun.)** 在La₅₆.₁₆Ce₁₄.₀₄Ni₁₉.₈Al₁₀体系中**首次发现两种次级弛豫共存**：
  - **快β'弛豫**：活化能~0.5 eV，约为慢β弛豫的一半，随温度升高强度减弱，对应于**孤立局域原子团**的激活
  - **慢β弛豫**：活化能~1.0 eV（~26RTg），对应**串状原子级联运动**
  - **力学关联**：纳米压痕测得的非弹性变形活化能（~0.5 eV）与快β'弛豫几乎一致，表明快β'是力学屈服的最初始"扳机"
> "Two secondary relaxation processes are identified in the La₅₆.₁₆Ce₁₄.₀₄Ni₁₉.₈Al₁₀ metallic glass... the fast β' relaxation possesses a rather low activation energy (~0.5 eV), only about one half of the slow β relaxation."
> (Wang et al., 2015, *Nat. Commun.*)

### 2.3 弛豫的层级递进图像

- **Wang et al. (2015)** 提出三级弛豫递进图像：
  - **低温阶段 — β'**：弛豫起始并集中于最可动原子的极局域位置，激活能最低
  - **中温阶段 — β**：弛豫扩展至周围次可动原子，涉及串状级联运动，但仍局限于弹性基体中
  - **高温阶段 — α**：局域弛豫位点最终**逾渗(percolation)**通过弹性基体，形成全尺度协同运动

### 2.4 微观结构起源：空间异质性

宏观各向同性的金属玻璃在纳米尺度上存在显著的**结构异质性**——软区（类液区/流动单元）被硬区（类固骨架）包围的纳米尺度格局：

- **直接实验证据 (Zhu et al., 2016)**：利用动态原子力显微镜 (AM-AFM) 首次直接观察到β弛豫期间纳米尺度结构异质性的演化，发现异质性退化遵循 **Kohlrausch-Williams-Watts (KWW) 扩展指数方程**，其特征弛豫时间和活化能与β弛豫的过剩焓释放一致
> "β-relaxation has long been attributed to localized motion of constituent molecules or atoms confined to isolated regions in glasses. However, direct experimental evidence to support this spatially heterogeneous scenario is still missing."
> (Zhu et al., 2016, *Nat. Commun.*)

- **结构异质性与力学行为的统一框架 (Qiao et al., 2019)**：系统综述（Prog. Mater. Sci. 104, 250-329）指出局域结构异质性在弛豫、物理老化和变形过程中持续演化，是理解非晶合金**弹性、黏弹性、塑性和断裂**行为的关键

### 2.5 JG弛豫 (Johari-Goldstein β Relaxation) 的结构起源

JG弛豫是玻璃动力学的普遍现象，但其微观机制长期存在争议：

- **Liu et al. (2014, Nat. Commun.)** 通过**超快淬火**（冷却速率~3.6×10⁹ K/s，比常规方法高3-6个数量级）制备高能量态Zr₅₅Cu₃₀Ni₅Al₁₀金属玻璃，显著放大了JG弛豫信号：
  - 活化能~1.39 eV（~26 RTg），符合JG弛豫动力学特征
  - **同步辐射XRD+EXAFS** 揭示：JG弛豫源于**大溶剂原子(Zr)的短程集体重排**
  - 提出**键切换(bonding switch)模型**：长Zr-Zr对断裂→紧密Zr-Cu键形成→更致密的局域原子堆积。在势能图景中，这是一组**协同原子的集体盆地跃迁**，而非单个原子的独立跳跃
> "The key structure changes... the number fraction of Zr-Zr atomic pairs in the nearest neighbours of Zr atoms decreases by substitution of Zr-Cu pairs."
> (Liu et al., 2014, *Nat. Commun.*)

- **Yu et al. (2017, Sci. Adv.)** 通过微秒级分子动力学模拟揭示：
  - 单粒子位移分布呈**多峰结构**，峰位与对分布函数(PDF)定量匹配
  - 将其识别为**合作串状激发的结构特征**——每个峰对应串中原子跳跃一个PDF峰位的距离
  - 串状运动的最概然时间与动态力学模拟测得的β弛豫时间一致

### 2.6 原子尺度弛豫动力学的XPCS直接观测

- **Ruta et al. (2012, Phys. Rev. Lett.)** 利用**X射线光子相关光谱 (XPCS)** 首次在原子尺度上直接观测Mg₆₅Cu₂₅Y₁₀金属玻璃的结构弛豫：
  - 发现过冷液体与玻璃态之间存在**动力学跨越(dynamical crossover)**：形状参数β从<1（拉伸指数，过冷液体中多时间尺度弛豫共存）跨越到>1（压缩指数，玻璃态中单一快速过程主导）
  - 玻璃态老化呈现**复杂层级结构**：不同冷却速率导致明显不同的老化行为
  - 提出**应力弛豫**是驱动非平衡体系弛豫动力学的普适机制，与软玻璃材料（凝胶、胶体）具有强类比性——暗示弛豫的驱动力本质上是内应力场的耗散

### 2.7 β弛豫的双重属性

- **Zhao et al. (2020)**：揭示β弛豫具有**可逆与不可逆**双重性质——不可逆部分对应局部缺陷的湮灭（体系向更低能量态演化），可逆部分对应原子在局域构型间的可逆跳跃（局域笼内来回振动）
- **Chen et al. (2025)**：发现不可逆β弛豫导致**电阻率升高**——缺陷湮灭使局域密度增加，电子散射增强——提供了一种电学探测β弛豫的新手段；而可逆β弛豫变化无法通过电阻率检测体现（因原子最终回到原位，无净密度变化）
- **Stringe et al. (2022)**：在Pd₄₀Ni₄₀P₂₀体系中量化了α和β弛豫的**解耦动力学**：在0.96Tg多次退火循环不可逆地改变α弛豫响应，但β弛豫机制不受影响——证明两者在结构上独立

### 2.8 流动单元模型 (Flow Unit Model)

- **Lu et al. (2016, J. Chem. Phys.)** 从**流动单元**视角解释β弛豫的结构起源：
  - 通过应力弛豫实验获得流动单元的**能量分布**
  - MD模拟系统验证：β弛豫行为由**流动单元的能量分布**调制
  - 流动单元的密度和能量分布可有效调控β弛豫行为
> "Our results demonstrate that the β-relaxation in metallic glasses originates from flow units and is modulated by the energy distribution of flow units."
> (Lu et al., 2016, *J. Chem. Phys.*)

- **Wang & Wang (2019, Natl. Sci. Rev.)** 系统综述了流动单元作为金属玻璃中**动态缺陷**的概念：
  - 流动单元类似于晶体中的位错等结构缺陷——但不同于晶体的周期性缺陷，流动单元的分布是空间异质的
  - 其激活和演化过程与塑性、强度、断裂和动态弛豫密切相关
  - 通过热、力学和高压手段调控流动单元是实现金属玻璃优化的关键路径

### 2.9 室温弛豫与极慢动力学

- **Sun et al. (2023, Nat. Commun.)**：通过改进的分子动力学模拟，将定量弛豫测量延伸到**室温**，发现低温和室温弛豫遵循特征拉伸指数**β = 3/7**（与过冷液体截然不同，后者通常在0.4-0.8范围内变化），微观上表现为**通过局域原子应变消除缺陷**
  - β = 3/7是一个与体系细节无关的**普适值**，暗示室温弛豫由拓扑约束（而非能量标度）决定
> "Such aging dynamics originates from the release of energy, an intrinsic nature of out-of-equilibrium system, and manifests itself as the elimination of defects through localized atomic strains."
> (Sun et al., 2023, *Nat. Commun.*)

### 2.10 极端回春效应 (Extreme Rejuvenation)

- **Pan et al. (2018, Nat. Commun.)** 通过约束压缩加载对Zr基BMG施加大量塑性流变，实现**前所未有的回春程度**：
  - 硬度降低**36%**
  - 过剩焓（高于弛豫态）达到熔化焓的**41%**
  - 等效于以~10¹⁰ K/s的速率从液体淬火——比块体样品可能达到的速率快多个数量级
  - 与拉伸条件下的弛豫结果对比，强调了**静水应力分量**在回春中的关键作用：约束压缩的静水压应力抑制剪切局部化，使变形均匀分布，最大化能量注入

### 2.11 记忆效应 (Memory Effect) — 活化熵的核心作用

记忆效应是指玻璃在特定热/力历史后表现出的非单调弛豫行为——对于两段退火中先低温后高温的路径，焓/体积**先升高（方向指向更年轻玻璃）再降低**（逼近平衡）。这种反直觉的"先回春再老化"过程揭示了玻璃动力学的丰富性。

- **Song et al. (2020, Phys. Rev. Lett.)** — 首次揭示活化熵S*是记忆效应的关键控制参数：
  - 使用高精度高速Flash DSC测量Au₄₉Cu₂₆.₉Ag₅.₅Pd₂.₃Si₁₆.₃模型金属玻璃
  - 根据**绝对反应速率理论**（ln(Rh/Tp³) = -H*/RTp + 常数 + S*/R）从变加热速率实验提取H*和S*
  - **核心发现**：短退火时间→S*≈15 J/mol/K（低活化熵，弛豫主要受焓驱动）；长退火时间→S*≈150 J/mol/K（高活化熵，大数量级的可能逃逸路径）
  - **记忆效应判断标准**：只有当温度跳跃进入**大S***的弛豫区域时才会出现记忆效应；跳入小S*区域不会产生记忆效应

![绝对反应速率理论提取活化熵](file:///E:/knowledgepaper/assets/Song2020_Fig3_activation_entropy.jpg)
*(图: 绝反应速率理论分析退火动力学。(a) 利用峰温和升温速率提取H*；(b) H*和S*随退火时间的演化——S*从~15跃升到~150 J/mol/K；(c) S*与焓变化的关系——红色箭头示出记忆效应跳变对应大S*状态。来源: Song et al., 2020)*

- **物理图像**：在低S*阶段（短退火），仅β弛豫贡献于焓弛豫——通过小范围结构优化实现。当温度跳变到高S*区域时，低温β弛豫优化的结构与高温α弛豫所需的大尺度重排路径**不兼容**——玻璃必须首先"放弃"其低温优化结构（表现为焓升高）才能进入平衡逼近轨道
- **与异质性观点的统一**：大S*值意味着大量可能的逃逸路径，这天然对应复杂的势能图景——在此图景中异质性动力学是预期行为
- **跨系统普适性**：推测S*（或等效的连接度量）可为**非热系统**（如揉皱纸张、摩擦界面、颗粒材料）中的记忆效应提供统一描述语言——S*可能与态概率∂P(x,t)/∂t成正比

![TNM模型拟合与记忆效应判据](file:///E:/knowledgepaper/assets/Song2020_Fig3_activation_entropy.jpg)
*(图: Song et al. 的两段退火焓弛豫实验——只有从低T1→高T2且进入大S*区域时才出现非单调的记忆效应。来源: Song et al., 2020)*

- **应变驱动的Kovacs类记忆效应 (Tong et al., 2023)**：在两步高→低应变激励中，应力不降反升再降，记忆效应在原子运动高度集体化（大应变、高温、长时激励）时增强——力学领域中与热Kovacs效应的对称类比
- **力学记忆与弛豫解耦 (Zhang et al., 2024)**：蠕变和应力松弛中的非单调活化能和动态异质性变化，源于应力产生的"快缺陷"与向"慢缺陷"转变/湮灭之间的**竞争**；应变演化仅依赖总加载时间和总恢复时间，而非顺序——表明力学记忆具有时间可加性
- **Cui et al. (2017)**：从原子层面建立了黏弹性响应和记忆效应的理论框架

### 2.12 弛豫模式间的耦合与竞争 — 回春的物理机制

- **弛豫竞争系数 r = Eα/Eβ (Wang et al., 2026, Acta Mater.)** — 回春能力的有效预测指标：

![Wang 2026 Fig. 5: 结构异质性HRTEM表征](file:///E:/knowledgepaper/assets/Wang2026_Fig5_HRTEM.jpg)
*(图: Wang et al. 的HAADF图像揭示纳米尺度软-硬相分离——暗区(流动单元)尺寸和占比在LaNiAl(大r, 27.5%, 5-10 nm)远大于LaCuAl(小r, 18.4%, 3-5 nm)。来源: Wang et al., 2026)*

  - **r值 — 结构异质性 — 回春能力的三元关联**：
    - 大r值→高结构异质性（更多/更大的流动单元被更坚固的二十面体骨架隔离）→弱α-β耦合→仅β弛豫被CTC激活→自由体积持续积累→高回春能力
    - 小r值→低结构异质性（少量小流动单元+稀疏骨架）→强α-β耦合→α弛豫跟随β弛豫被激活→自由体积过早饱和→低回春能力

![Wang 2026 Fig. 6: 弛豫激活能与损耗模量](file:///E:/knowledgepaper/assets/Wang2026_Fig6_relaxation_activation.jpg)
*(图: Wang et al. 对La基BMGs的弛豫分析。(a) Eβ保持恒定而Eα随r增加显著上升——激活α弛豫的难度随r递增；(b-c) 大r BMG仅激活β弛豫，小r BMG同时激活β和α弛豫——确认了弱/强耦合的弛豫模式激活特征。来源: Wang et al., 2026)*

  - **MD模拟证据 — 原子激活的微观可视化**：

![Wang 2026 Fig. 7: MD模拟 — 势能、自由体积和非仿射位移](file:///E:/knowledgepaper/assets/Wang2026_Fig7_MD_simulation.jpg)
*(图: Wang et al. 的CTC过程MD模拟。(a) LaNiAl的势能持续上升(持续回春) vs LaCuAl仅50循环后趋于平坦；(b) 自由体积差异对应势能趋势——LaNiAl持续注入自由体积，LaCuAl过早饱和；(c-h) 非仿射位移D²min显示LaNiAl的激活原子比例从16.9%(100循环)跃升至34.2%(200循环)，远高于LaCuAl的5.8%→8.4%。来源: Wang et al., 2026)*

  - **关键物理图像**：二十面体类团簇是势能最低的结构单元，倾向于相互连接形成稳定骨架网络——该网络恰好分布在硬区中。Ni相比Cu更倾向于形成多样化的原子键，增强了骨架的空间连通性。**大r体系的"悖论"**：流动单元更多更大，但被更致密的二十面体骨架隔离，反而不易逾渗→α弛豫难以被激活→能量可被持续注入而不发生全局耗散

  - **La-、CuZr-、Pd-基体系**中r值与回春能力正相关（r↑→回春↑）
  - **高熵/边际金属玻璃 (HEMGs/MMGs)** 中关系反转——较小的r反而对应更高回春能力，暗示**不同的回春机制**（可能涉及化学短程序的快速重构）

![Wang 2026 Fig. 8: CTC过程结构响应示意图](file:///E:/knowledgepaper/assets/Wang2026_Fig8_structural_response.jpg)
*(图: 深冷循环(CTC)处理期间大r值与小r值BMG的结构响应示意图对比。大r: 丰富流动单元受坚固骨架约束→仅β弛豫→持续回春；小r: 少流动单元+稀疏骨架→α弛豫激活→过早饱和。来源: Wang et al., 2026)*

![Wang 2026 Fig. 10: BMGs与HEMGs/MMGs的回春机制](file:///E:/knowledgepaper/assets/Wang2026_Fig10_mechanism.jpg)
*(图: BMGs与HEMGs/MMGs中的回春机制及r值相关性原理示意。BMGs中r↑→回春↑(正相关)，HEMGs/MMGs中r↓→回春↑(负相关)，揭示两类材料中根本不同的回春物理。黄色箭头示意流动单元之间的互连。来源: Wang et al., 2026)*

- **深冷处理调控弛豫 (Zhang et al., 2022)**：β弛豫对热历史和初始自由体积**无记忆效应**，但深冷处理可产生高势能的局域致密区，贡献于更低活化能的**β'-弛豫**

### 2.13 弛豫的统一理论视角

- **Zhou et al. (2022)**：在间隙子理论 (interstitialcy theory) 框架内，总热流与剪切模量良好关联；Tg以下的弛豫**解耦为内应力弛豫和β弛豫**，α和β弛豫具有相似的**结构起源**但发生在不同空间尺度（α是β在逾渗极限下的集体表现）
- **Chen et al. (2025)**：结合准点缺陷理论 (QPD) 和分数阶黏弹性模型，发现模型参数χ的变化与**二十面体团簇**变化密切相关，"熵上升"原子与准点缺陷强关联——建立了弛豫的力学-物理统一视图
- **Duan et al. (2024)**：在高熵金属玻璃中建立了力学弛豫与平衡化动力学之间的连接
- **Sharma et al. (2025)**：La₅₅Al₂₅Co₂₀中Co诱导的动态异质性导致尖锐、强烈的β弛豫峰（βKWW≈0.53指示显著异质性），老化降低自由体积和β弛豫强度

### 2.14 热路径依赖与遍历性

- **热路径的β依赖性 (Wang et al., 2023)**：等温和等时退火路径的差异仅在β弛豫阶段存在；达到**α弛豫阶段后不同热路径产生完全相同的玻璃态**，原因是α弛豫中协同原子运动的**遍历性特征**——在势能图景中，α弛豫探访了足够多的盆地，使体系丧失了对初始路径的记忆

### 2.15 淬火速率与结构弛豫

- **Greer (1982)** 系统研究了淬火速率对金属玻璃结构弛豫的影响，建立了热历史与弛豫响应之间的早期定量关联
- **Frey et al. (2018)** 研究了Mg基BMG的热力学、动力学和亚Tg弛豫
- **Evteev et al. (2003)** 通过分子动力学探究了Fe₈₃M₁₇ (M: C, B, P) 金属玻璃的形成和结构弛豫的原子机制

### 2.16 力学与催化的弛豫衍生效应

- **Yu et al. (2012, Phys. Rev. Lett.)** 发现具有显著β弛豫的金属玻璃表现出**拉伸塑性**，建立了β弛豫与力学性能的直接关联
- **β弛豫→塑性触发的链式逻辑**：快β'（孤立原子团激活，~0.5 eV）→ 慢β（串状级联运动，~1.0 eV）→ STZ激活 → 宏观塑性
- **α弛豫调控催化性能 (Jia et al., 2017)**：发现Fe基非晶合金中无序原子堆积结构和弱原子键合赋予高效电子转移能力，在催化降解中产生超快·OH自由基生成速率

### 2.17 弛豫的实验表征与建模

- **Zhao et al. (2007)** 首次系统测量了金属玻璃和过冷液体中的慢β弛豫，建立了动态力学谱测量的方法论基础
- **Qiao & Pelletier (2014, J. Mater. Sci. Technol.)** 对BMG中的动态力学弛豫进行了全面综述
- **Yao et al. (2017)** 对Zr基BMG的动态弛豫进行了表征和建模
- **Haruyama et al. (2010)** 系统研究了Zr₅₅Cu₃₀Ni₅Al₁₀ BMG的体积和焓弛豫，KWW指数范围0.35-0.69，弛豫时间遵循VFT公式

### 2.18 普适流变标度律

- **Song et al. (2022, Nat. Mater.)**：发现玻璃流变学的**普适标度律**，将局域原子跳跃和松弛的累积效应统一在宏观流变行为框架内——微观β事件在统计力学极限下的集体效应产生可预测的宏观流变响应

### 📌 板块共识小结
1. β弛豫不是单一的：快β'（~0.5 eV，孤立局域激活）→慢β（~1.0 eV，串状级联）→α（逾渗），构成完整的层级弛豫谱
2. JG弛豫的结构起源是**大溶剂原子的短程集体重排**，通过**键切换**机制（如Zr-Zr→Zr-Cu）实现
3. XPCS提供了原子尺度弛豫动力学的直接观测，揭示了液体-玻璃态之间的动力学跨越
4. 流动单元模型是理解β弛豫和力学性能之间关系的统一框架：类似晶体中的位错
5. 极端回春可达硬度-36%、过剩焓41%ΔHm，等效于10¹⁰ K/s淬火
6. 纳米尺度空间异质性是弛豫行为的结构根源——已有直接AFM和XPCS实验证据
7. β弛豫具有可逆/不可逆双重属性，可通过电阻率等手段交叉验证
8. 室温弛豫遵循β=3/7的特征指数，通过局域原子应变消除缺陷
9. **记忆效应需要大活化熵S*作为关键条件**——这是比"异质性"更普适的描述符
10. r = Eα/Eβ可作为回春能力的有效预测指标——大r→弱耦合→持续能量积累→高回春

---

## Ⅲ. 力学性能 (Mechanical Properties)

> **核心问题**：金属玻璃如何变形？剪切带如何产生？

### 3.1 剪切变形中的协同原子运动 — 触发群 (Trigger Groups)

- **Shiihara et al. (2026, Nat. Commun.)** — **"冻结原子分析"揭示变形的新物理图像**：
  - 核心方法：在MD模拟中"冻结"特定原子（约束其运动）并观察体系能否发生非弹性变形，由此识别变形必需的"触发群"
  - **触发群**由**数十个弹性关联的原子**组成，它们在初始构型中**无明显的结构或弹性前驱体**——既不是高自由体积区也不是低剪切模量区
  - 变形事件是**高度随机和瞬态的**，由集体原子运动驱动——挑战了"变形发生在预设缺陷区域"的传统观点
  - 触发群一旦形成，可引发**级联重排**，类似雪崩现象
> "We reveal that anelastic deformation in CuZr metallic glasses is fundamentally driven by cooperative atomic motions of tens of atoms elastically linked to one another, forming trigger groups... These cores show no clear structural or elastic precursors in the initial configuration, challenging the idea that deformation occurs in defective regions."
> (Shiihara et al., 2026, *Nat. Commun.*)

- **物理意义**：这一发现将金属玻璃的变形机制从**"静态结构缺陷"范式**推向**"动态协同运动"范式**——变形能力的瓶颈不在于"有没有缺陷"，而在于"能否形成弹性耦合的触发群"

### 3.2 热历史对力学性能的影响

热历史对金属玻璃的力学响应有决定性影响：

- **Mo et al. (2020)**：MD模拟发现冷却速率降低→高局域五重对称性(二十面体类)多面体增多→**压缩强度提高**；但液体温度效应可忽略
- **Bordeenithikasem et al. (2024)**：Cu₄₃Zr₄₃Al₇Be₇ BMG中热历史显著影响力学性能，强调了在实际应用（航天部件）中必须对不同玻璃态零件进行**资格认证**
- **Wang et al. (2016)**：纳米压痕揭示剪切带起始的临界长度尺度与剪切模量相关，建立了热历史→剪切模量→**自催化剪切带生长的临界长度尺度**之间的定量关联

### 3.3 纳米尺寸力学效应

- **Chen et al. (2015, Appl. Phys. Lett.)**：70 nm直径NiP金属玻璃纳米结构展现出~18%拉伸真应变、颈缩和加工硬化——这些是块体金属玻璃不具备的特征
  - MD模拟表明**自由表面介导的弛豫机制**是纳米尺寸下反常塑性的根源：表面原子具有更高可动性，作为弛豫通道耗散变形能量
- **Wu et al. (2021)**：通过MD模拟揭示了Cu₆₄Zr₃₆在不同温度和应力水平下的蠕变和弛豫原子机制

### 📌 板块共识小结
1. 变形由**协同原子运动（触发群）**驱动，而非预设的结构缺陷——范式转变
2. 热历史通过改变局域原子排列（如五重对称性团簇）影响力学性能
3. 剪切带起始的临界长度尺度与剪切模量直接相关
4. 纳米尺寸下自由表面介导的弛豫可带来反常塑性和加工硬化

---

## Ⅳ. 结构与表征 (Structure and Characterization)

> **核心问题**：金属玻璃的原子结构是什么样的？

### 4.1 三维原子结构的实验确定

- **Yang et al. (2021, Nature)**：利用原子电子断层扫描 (AET) 技术**首次实验确定了非晶固体的三维原子结构**，揭示了短程（~Å级）和中程（~nm级）有序的精确排列
  - 这标志着玻璃结构研究从统计描述（PDF、衍射）进入**单原子精度**的时代
  - 实验确定的3D坐标可直接用于验证MD势函数和第一性原理计算

### 4.2 高熵非晶合金

- **高熵诱导的玻璃-玻璃转变 (Luan et al., 2022, Nat. Commun.)**：在等原子比高熵金属玻璃NbNiZrTiCo中发现加热过程中发生**玻璃-玻璃相变**，释放的热量甚至超过后续晶化，伴随短程和中程有序的急剧重排，显著提升模量、硬度和热稳定性
  - 高熵效应使体系从"低能玻璃态"激发到"高能玻璃态"，势能图景中两个不同盆地间的集体跃迁
> "Glass-to-glass transitions are useful for us to understand the glass nature... An unusual glass-to-glass phase transition is discovered during heating with an enormous heat release even larger than that of the following crystallization at higher temperatures."

- **高熵非晶合金研究进展 (Yuan, 2025)**：系统综述了高熵非晶合金的概念、成分体系、制备方法和性能

### 4.3 纳米尺度结构效应

- **Sohn et al. (2015, Nat. Commun.)**：金属玻璃纳米棒中原位加热晶化研究揭示，随直径减小晶化温度先降后升——源于表观黏度增加、成核概率降低和异质成核增强三个竞争因素的**非单调效应**

### 📌 板块共识小结
1. 三维原子结构已可以实现实验精度——AET技术突破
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
- **Ketov et al. (2017)**：区分了平滑薄膜和团簇薄膜两种溅射模式
- **Etiemble et al. (2017)**：Zr-Cu-Ag TFMG对金黄色葡萄球菌的强抗菌效果

### 📌 板块共识小结
1. 磁控溅射是TFMG主要制备方法，Ar气压和功率控制薄膜形貌和成分
2. 离子束辅助沉积可进一步调控薄膜结构和性能
3. TFMGs在生物医学（抗菌涂层）、MEMS、保护涂层方面具有独特优势

---

## Ⅵ. 玻璃形成能力 (Glass-Forming Ability)

> **核心问题**：如何量化预测合金体系的玻璃形成能力？

### 6.1 GFA判据

- **Lu et al. (2007)** 系统总结了BMG玻璃形成能力量化判据的发展，将所有GFA参数分为三个基本类别，统计验证表明**通用GFA指标γ (=Tx/(Tg+Tl)) 仍是最可靠和最具适用性**的判据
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

### 8.3 晶化度对力学性能的影响

- **Nagendra et al. (2000)** 研究了La基BMG中不同晶化度对冲击韧性的影响，建立了部分晶化→韧性变化的定量关系

### 📌 板块共识小结
1. 晶化在加热与冷却过程中遵循不同机制（生长控制 vs 成核控制）
2. 薄膜中异质成核主导晶化
3. 纳米尺度下出现非单调的尺寸效应

---

## Ⅸ. 综述与专著 (Reviews and Books)

### 9.1 综合综述

- **Nair et al. (2016)**：全面综述了金属玻璃的**工艺-结构-性能-应用**关系链

### 9.2 弛豫与动态力学综述

- **Qiao & Pelletier (2014, J. Mater. Sci. Technol.)**：系统综述了BMG中动态力学弛豫的理论和实验研究
- **Wang & Wang (2019, Natl. Sci. Rev.)**：从流动单元视角综述了金属玻璃中动态缺陷的特征、激活、演化和与力学性能的关系
- **Qiao et al. (2019, Prog. Mater. Sci.)**：结构异质性与力学行为综述（104, 250-329）

### 9.3 教科书

- **Stachurski, Wang & Tan (2021)**：金属玻璃和非晶金属的系统性入门教材 (Elsevier)

### 9.4 专题综述

- **Chu et al. (2012) / Yiu et al. (2020)**：薄膜金属玻璃专题综述
- **Tarjus et al. (2005)**：阻挫理论综述
- **Yuan (2025)**：高熵非晶合金综述

---

## 🔗 交叉知识脉络 (Cross-Cutting Themes)

### 脉络 1：热历史 — 贯穿所有性能维度
热历史 (thermal history) 影响：
- **弛豫行为**：决定β弛豫路径依赖性 vs α弛豫的遍历性 (Wang 2023)、淬火速率决定JG弛豫强度 (Liu 2014)、老化层次结构 (Ruta 2012)、记忆效应出现的条件 (Song 2020)
- **力学性能**：冷却速率改变局域二十面体含量→影响强度和剪切带起始 (Mo 2020, Wang 2016)
- **晶化**：不同升温/降温路径的晶化机制不同 (Lee 2016)
- **实际应用**：航天部件需要对不同热历史零件进行资格审查 (Bordeenithikasem 2024)

### 脉络 2：空间异质性 — 结构-性能的核心桥梁
- 从AFM直接观察到力学行为 (Zhu 2016 → Qiao 2019)
- 到XPCS原子尺度动力学跨越 (Ruta 2012)
- 到弛豫模式解耦的结构基础 (Zhou 2022)
- 再到回春效应的"结构异质性"唯象模型和r值定量表征 (Wang 2026)
- **流动单元的软-硬双相格局**是贯穿所有尺度的结构主题

### 脉络 3：势能图景 (PEL) — 统一理论语言
- 固有结构 (Stillinger & Weber 1982)
- 鞍点态的普适类熔特征 (Ding 2021)
- 底部的1 meV涟漪 (Zella 2024)
- 键切换与JG弛豫的PEL描述 (Liu 2014)
- 活化熵S*量化的"逃逸路径数量" (Song 2020)
- **贯穿从高能激发到极低能涨落的完整PEL图像——从量子的1 meV到热激活的~1 eV，跨越三个能量数量级**

### 脉络 4：多尺度统一 — 从原子到宏观
- **原子尺度** (< 1 nm)：键切换 (JG弛豫)、孤立的"缺陷"激活 (β')、触发群形成 (Shiihara 2026)
- **纳米尺度** (1-10 nm)：串状级联运动 (慢β)、流动单元、空间异质性、二十面体骨架网络
- **介观尺度** (10-100 nm)：剪切带起始、逾渗途径、软-硬相的空间组织
- **宏观尺度** (> 100 nm)：逾渗 (α弛豫)、KWW弛豫、普适流变标度律 (Song 2022)

### 脉络 5：β弛豫 → 塑性触发的因果链
- 快β'（~0.5 eV，孤立局域激活）
  → 慢β（~1.0 eV，串状级联运动）
  → STZ激活
  → 触发群形成与级联 (Shiihara 2026)
  → 拉伸塑性 (Yu 2012)
  → 回春/老化 (Pan 2018, Wang 2026)

### 脉络 6 (新)：活化熵 — 弛豫机制的统一描述符
- 活化熵S*从绝对反应速率理论中提取 (Song 2020)
- S*从~15 J/mol/K（纯焓驱动短程弛豫）到~150 J/mol/K（多路径大尺度弛豫）跨越一个数量级
- 大S*⇔ 大量逃逸路径 ⇔ 复杂势能图景 ⇔ 异质性动力学 ⇔ 记忆效应的必要条件
- S*可能是连接热系统和非热系统记忆效应的**普适变量**

---

## 📖 完整参考文献索引

| # | 作者 | 年份 | 标题 | 期刊 | DOI | ItemID |
|---|------|------|------|------|-----|--------|
| 1 | Goldstein | 1963 | Some Thermodynamic Aspects of the Glass Transition | J. Chem. Phys. | 10.1063/1.1734202 | 1940 |
| 2 | Stillinger & Weber | 1982 | Hidden structure in liquids | Phys. Rev. A | 10.1103/PhysRevA.25.978 | 1944 |
| 3 | Greer | 1982 | Effect of quench rate on the structural relaxation | J. Mater. Sci. | 10.1007/BF00543531 | 1978 |
| 4 | Angell | 1995 | Formation of Glasses from Liquids and Biopolymers | Science | 10.1126/science.267.5206.1924 | 1947 |
| 5 | Dyre et al. | 1996 | Local elastic expansion model... | Phys. Rev. B | 10.1103/PhysRevB.53.2171 | 1945 |
| 6 | Götze | 1998 | Essentials of Mode-Coupling Theory... | Condens. Matter Phys. | 10.5488/CMP.1.4.873 | 1948 |
| 7 | Nagendra et al. | 2000 | Effect of crystallinity on the impact toughness... | Acta Mater. | 10.1016/S1359-6454(00)00052-5 | 1966 |
| 8 | Evteev et al. | 2003 | Atomic mechanisms of formation and structure relaxation... | Acta Mater. | 10.1016/S1359-6454(03)00076-4 | 1969 |
| 9 | Tarjus et al. | 2005 | Frustration-based approach... | J. Phys.: Condens. Matter | 10.1088/0953-8984/17/50/R01 | 1942 |
| 10 | Zhao et al. | 2007 | Measurements of slow β-relaxations... | Phys. Rev. B | 10.1103/PhysRevB.75.174201 | 1961 |
| 11 | Lu et al. | 2007 | Recent progress in quantifying GFA... | Intermetallics | 10.1016/j.intermet.2006.10.017 | 1766 |
| 12 | Haruyama et al. | 2010 | Volume and enthalpy relaxation in Zr₅₅Cu₃₀Ni₅Al₁₀ BMG | Acta Mater. | 10.1016/j.actamat.2009.11.025 | 1840 |
| 13 | Lo et al. | 2010 | Structural relaxation and self-repair... cyclic loading | Intermetallics | 10.1016/j.intermet.2010.01.012 | 1975 |
| 14 | Chu et al. | 2010 | Thin film metallic glasses: Preparations... | JOM | 10.1007/s11837-010-0053-3 | 1753 |
| 15 | Ruta et al. | 2012 | Atomic-Scale Relaxation Dynamics... XPCS | Phys. Rev. Lett. | 10.1103/PhysRevLett.109.165701 | 1951 |
| 16 | Yu et al. | 2012 | Tensile Plasticity in MGs with Pronounced β Relaxations | Phys. Rev. Lett. | 10.1103/PhysRevLett.108.015504 | 1953 |
| 17 | Liu et al. | 2012 | Deposition of multicomponent MG films... | Intermetallics | 10.1016/j.intermet.2011.10.007 | 1923 |
| 18 | Chu et al. | 2012 | Thin film metallic glasses: Unique properties... | Thin Solid Films | 10.1016/j.tsf.2012.03.092 | 1822 |
| 19 | Liu et al. | 2014 | Structural origins of Johari-Goldstein relaxation... | Nat. Commun. | 10.1038/ncomms4238 | 1959 |
| 20 | Qiao & Pelletier | 2014 | Dynamic Mechanical Relaxation in BMGs: A Review | J. Mater. Sci. Technol. | 10.1016/j.jmst.2014.04.018 | 1965 |
| 21 | Sohn et al. | 2015 | Nanoscale size effects in crystallization... | Nat. Commun. | 10.1038/ncomms9157 | 1595 |
| 22 | Wang et al. | 2015 | Unusual fast secondary relaxation in metallic glass | Nat. Commun. | 10.1038/ncomms8876 | 1957 |
| 23 | Chen et al. | 2015 | Ductility and work hardening in nano-sized MGs | Appl. Phys. Lett. | 10.1063/1.4907773 | 1976 |
| 24 | Nair et al. | 2016 | Process, structure, property and applications... | AIMS Mater. Sci. | 10.3934/matersci.2016.3.1022 | 1752 |
| 25 | Zhu et al. | 2016 | Intrinsic correlation between β-relaxation... | Nat. Commun. | 10.1038/ncomms11516 | 1758 |
| 26 | Lee et al. | 2016 | Crystallization behavior upon heating and cooling... | Acta Mater. | 10.1016/j.actamat.2016.08.076 | 1842 |
| 27 | Wang et al. | 2016 | Thermal history effect on shear band initiation... | J. Appl. Phys. | 10.1063/1.4954873 | 1856 |
| 28 | Lu et al. | 2016 | Revealing β-relaxation mechanism... flow units | J. Chem. Phys. | 10.1063/1.4945279 | 1968 |
| 29 | Cui et al. | 2017 | Atomic theory of viscoelastic response... | Phys. Rev. B | 10.1103/PhysRevB.96.094203 | 1801 |
| 30 | Jaccani et al. | 2017 | Modified elastic model for viscosity... | Phys. Rev. B | 10.1103/PhysRevB.96.224201 | 1946 |
| 31 | Ketov et al. | 2017 | Formation of nanostructured MG thin films... | Heliyon | 10.1016/j.heliyon.2016.e00228 | 1919 |
| 32 | Etiemble et al. | 2017 | Innovative Zr-Cu-Ag thin film MG... | J. Alloys Compd. | 10.1016/j.jallcom.2016.12.259 | 1922 |
| 33 | Yu et al. | 2017 | Structural rearrangements governing JG relaxations... | Sci. Adv. | 10.1126/sciadv.1701577 | 1962 |
| 34 | Jia et al. | 2017 | Disordered Atomic Packing... Catalytic Performance | Adv. Funct. Mater. | 10.1002/adfm.201702258 | 1967 |
| 35 | Yao et al. | 2017 | Characterization and modeling of dynamic relaxation... | J. Alloys Compd. | 10.1016/j.jallcom.2016.08.178 | 1979 |
| 36 | Pan et al. | 2018 | Extreme rejuvenation and softening in a BMG | Nat. Commun. | 10.1038/s41467-018-02943-4 | 1963 |
| 37 | Frey et al. | 2018 | On the thermodynamics, kinetics, sub-Tg relaxations... | Acta Mater. | 10.1016/j.actamat.2018.05.063 | 1977 |
| 38 | Li et al. | 2019 | High-temperature BMGs by combinatorial methods | Nature | 10.1038/s41586-019-1145-z | 1809 |
| 39 | Qiao et al. | 2019 | Structural heterogeneities and mechanical behavior... | Prog. Mater. Sci. | 10.1016/j.pmatsci.2019.04.005 | 1796 |
| 40 | Wang & Wang | 2019 | Flow units as dynamic defects in MG materials | Natl. Sci. Rev. | 10.1093/nsr/nwy084 | 1970 |
| 41 | Zheng et al. | 2019 | Temperature-resistance sensor arrays... | Scripta Mater. | 10.1016/j.scriptamat.2019.04.027 | 1846 |
| 42 | Mo et al. | 2020 | Effect of thermal history on structure... | J. Non-Cryst. Solids | 10.1016/j.jnoncrysol.2019.119742 | 1832 |
| 43 | Zhao et al. | 2020 | Reversible and irreversible β-relaxations... | Phys. Rev. B | 10.1103/PhysRevB.101.094203 | 1811 |
| 44 | Song et al. | 2020 | Activation Entropy as Key Factor... | Phys. Rev. Lett. | 10.1103/PhysRevLett.125.135501 | 1858 |
| 45 | Yiu et al. | 2020 | Thin film metallic glasses: Properties... | J. Appl. Phys. | 10.1063/1.5122884 | 1854 |
| 46 | Haratian et al. | 2020 | Strain, stress and stress relaxation in oxidized... | Acta Mater. | 10.1016/j.actamat.2020.09.049 | 1982 |
| 47 | Yang et al. | 2021 | Determining 3D atomic structure... | Nature | 10.1038/s41586-021-03354-0 | 1810 |
| 48 | Ding et al. | 2021 | Universal nature of saddle states... | Mater. Today Phys. | 10.1016/j.mtphys.2021.100359 | 1848 |
| 49 | Wu et al. | 2021 | Atomistic understanding of creep and relaxation... | J. Non-Cryst. Solids | 10.1016/j.jnoncrysol.2021.120676 | 1954 |
| 50 | Amini et al. | 2021 | Intrinsic relaxation in a supercooled ZrTiNiCuBe... | Phys. Rev. Materials | 10.1103/PhysRevMaterials.5.055601 | 1980 |
| 51 | Stachurski et al. | 2021 | Introduction to MGs and Amorphous Metals | Book (Elsevier) | ISBN 978-0-12-819418-8 | 1823 |
| 52 | Luan et al. | 2022 | High-entropy induced glass-to-glass transition | Nat. Commun. | 10.1038/s41467-022-29789-1 | 1812 |
| 53 | Song et al. | 2022 | Universal scaling law of glass rheology | Nat. Mater. | 10.1038/s41563-021-01185-y | 1808 |
| 54 | Zhou et al. | 2022 | Shear modulus and thermal effects... | J. Mater. Sci. Technol. | 10.1016/j.jmst.2021.05.081 | 1912 |
| 55 | Zhang et al. | 2022 | Manipulation of relaxation... through cryogenic treatment | J. Alloys Compd. | 10.1016/j.jallcom.2021.162407 | 1929 |
| 56 | Stringe et al. | 2022 | Decoupled alpha and beta relaxation... | J. Alloys Compd. | 10.1016/j.jallcom.2022.165386 | 1909 |
| 57 | Sun et al. | 2023 | Distinct relaxation mechanism at room temperature | Nat. Commun. | 10.1038/s41467-023-36300-x | 1813 |
| 58 | Tong et al. | 2023 | Strain-driven Kovacs-like memory effect... | Nat. Commun. | 10.1038/s41467-023-44187-x | 1888 |
| 59 | Wang et al. | 2023 | Achieving identical glassy state... | Sci. China Mater. | 10.1007/s40843-023-2478-6 | 1918 |
| 60 | Zella et al. | 2024 | Ripples in the bottom of the PEL... | Nat. Commun. | 10.1038/s41467-024-45640-1 | 1889 |
| 61 | Zhang et al. | 2024 | Mechanical memory and relaxation decoupling... | Int. J. Mech. Sci. | 10.1016/j.ijmecsci.2024.109661 | 1834 |
| 62 | Duan et al. | 2024 | Connection between Mechanical Relaxation... | Phys. Rev. Lett. | 10.1103/PhysRevLett.132.056101 | 1862 |
| 63 | Bordeenithikasem et al. | 2024 | Effect of thermal history on BMG spacecraft... | Materialia | 10.1016/j.mtla.2024.102298 | 1850 |
| 64 | Chen et al. | 2025 | Unveiling Irreversible β-Relaxations... via ER | Metals | 10.3390/met15020196 | 1824 |
| 65 | Shen et al. | 2025 | Linking pressure dependence... to α- and β-relaxations | Sci. Adv. | — | 1821 |
| 66 | Jambur et al. | 2025 | Ion beam assisted deposition of TFMG | Thin Solid Films | 10.1016/j.tsf.2025.140612 | 1836 |
| 67 | Yuan | 2025 | 高熵非晶合金研究进展 | 材料工程 | 10.11868/j.issn.1001-4381.2023.000865 | 1880 |
| 68 | Chen et al. | 2025 | Dynamic relaxation: unified view from QPD... | Int. J. Eng. Sci. | 10.1016/j.ijengsci.2025.104394 | 1931 |
| 69 | Sharma et al. | 2025 | Thermomechanical relaxation and aging... | J. Chem. Phys. | 10.1063/5.0291893 | 1916 |
| 70 | Wang et al. | 2026 | Effective criterion for predicting rejuvenation... | Acta Mater. | 10.1016/j.actamat.2025.121702 | 1736 |
| 71 | Shiihara et al. | 2026 | Cooperative atomic motion during shear... | Nat. Commun. | 10.1038/s41467-026-68308-4 | 1815 |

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

### 版本历史
| 版本 | 日期 | 文献数 | 主要变更 |
|:----:|------|:-----:|---------|
| v1.0 | 2025-07 | 35 | 初始创建，基础分类 |
| v2.0 | 2025-07 | 51 | 全面重构，配图增强 |
| v3.0 | 2025-10 | 51 | 重构为9大板块，交叉知识脉络 |
| v3.1 | 2026-04 | 72 | 弛豫板块深度扩展：+21篇，新增β'快弛豫、JG结构起源、流动单元模型、XPCS观测、极端回春、层级弛豫图像等 |
| **v4.0** | **2026-04** | **72** | **全板块物理机制深化：新增活化熵S*的记忆效应机制详解（Song 2020）、弛豫竞争系数r的完整物理图像+MD模拟微观证据（Wang 2026 Figs 5-8,10）、触发群瞬态激发的变形新范式（Shiihara 2026）、势能图景完整层级推导；引入6张关键论文图片；新增"活化熵"交叉脉络** |

---

> **维护原则**：本知识库以**研究共识**为核心输出，每条关键结论均有文献支撑。所有引用均标注源文献的Item ID，可通过Zotero快速定位原文。欢迎纠错和补充。

> **图片引用说明**：v4.0开始系统引入论文原图，图片均来自MinerU解析的论文PDF，存储在`E:\knowledgepaper\assets\`目录下。图片文件引用以 `file:///E:/knowledgepaper/assets/` 为前缀。
