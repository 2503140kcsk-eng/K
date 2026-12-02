# Ω-RH — Universal Zero Rigidity Conjecture

**Status:** Research specification draft v1.0.2  
**基礎体:** \(\mathbb Q\)  
**標語:** *All zeros lie on one line; beyond the relations forced by functional equations and the package structure, their ordinates are maximally generic.*

> この文書は未解決予想を定義するものであり、証明を主張しない。既知定理・未解決予想・研究上の仮説を明示的に分離する。

## 0. 設計原則

Ω-RH は難易度を落とさない。各柱は元の量化範囲を維持し、曖昧さだけを除く。特に次を弱めない。

1. \(R\) は全次数・全ユニタリ中心指標の cuspidal standard \(L\)-function を対象とする。
2. \(L1\) は全連結簡約群・全有限次元代数的 \(L\)-群表現を対象とする弱い関手性である。
3. \(T\) は全有限素点および無限素点での temperedness を要求する。
4. \(I\) は全正の零点縦座標についての大域的 \(\mathbb Q\)-線形独立性であり、有限個の族に限定しない。
5. \(S1\) は制限付き相関公式ではなく、完全な局所点過程の弱収束を要求する。
6. \(S2\) は各有限個の異なる反傾表現類について、**同一のランダム高さ**で独立 sine 過程の積への同時収束を要求する。
7. \(S3\) は各 admissible natural family について、任意のコンパクト台 Fourier 変換を持つ偶 Schwartz 関数を対象とする。普遍的な小台制限は置かない。

## 1. 基本定義

### D1. 保型表現の宇宙

\(\mathbb A=\mathbb A_{\mathbb Q}\) とする。\(\mathcal A_n\) を、\(\mathrm{GL}_n(\mathbb A)\) の既約ユニタリ尖点保型表現で、中心指標がユニタリであるものの同型類全体とする。

\[
\mathcal A=\bigsqcup_{n\geq1}\mathcal A_n.
\]

### D2. 中心指標の正規化

\(\pi\in\mathcal A_n\) の中心指標の正実数への制限を
\[
\omega_\pi(x)=x^{i\tau_\pi}\qquad(x>0)
\]
と書く。\(t_\pi=-\tau_\pi/n\) とし、
\[
\pi^0:=\pi\otimes|\det|^{it_\pi}.
\]
すると \(\omega_{\pi^0}|_{\mathbb R_{>0}}=1\) であり、この条件を満たす実数ノルム・ツイストは一意である。\(\mathcal A^0\) をこの正規化代表全体とする。

本仕様では
\[
L(s,\pi\otimes|\det|^{it})=L(s+it,\pi)
\]
を規約とする。このとき符号を含めて
\[
\boxed{\Lambda(s,\pi^0)=\Lambda(s+it_\pi,\pi)},\qquad
\boxed{\Lambda(s,\pi)=\Lambda(s-it_\pi,\pi^0)}.
\]
したがって \(Z(\pi^0)=Z(\pi)-t_\pi\)。これは零点の実部を変えない。

### D3. 局所因子と完備化の規約

各有限素点 \(v\) で、局所 Langlands 対応により Weil–Deligne 表現 \(\phi_{\pi_v}\) を取る。有限素点の局所因子は
\[
L(s,\pi_v)=
\det\!\left(1-q_v^{-s}\operatorname{Fr}_v
\mid(\ker N_v)^{I_v}\right)^{-1}
\]
とする（Frobenius の幾何／算術規約は全体で一貫させる）。無限素点では対応する \(\Gamma_{\mathbb R}\)、\(\Gamma_{\mathbb C}\) 因子を用いる。

\[
L_f(s,\pi)=\prod_{v<\infty}L(s,\pi_v),\qquad
L_\infty(s,\pi)=L(s,\pi_\infty),
\]
\[
\boxed{\Lambda_0(s,\pi)=L_\infty(s,\pi)L_f(s,\pi)}.
\]

ここでは算術的導手を \(\Lambda_0\) の積に吸収しない。

### D4. 解析接続・関数等式・零点領域

\(\pi\in\mathcal A_n\) に対して \(\Lambda_0(s,\pi)\) は有理型接続を持ち、
\[
\Lambda_0(s,\pi)=
\varepsilon(\pi)N(\pi)^{1/2-s}
\Lambda_0(1-s,\widetilde\pi),\qquad |\varepsilon(\pi)|=1
\]
を満たす。ここで \(N(\pi)\) は算術的導手である。代替規約
\[
\Lambda_N(s,\pi)=N(\pi)^{s/2}\Lambda_0(s,\pi)
\]
を用いるなら \(\Lambda_N(s,\pi)=\varepsilon(\pi)\Lambda_N(1-s,\widetilde\pi)\) とする。両規約を混在させない。

\(n\geq2\) では cuspidal standard completed \(L\)-function は整関数である。\(n=1\) ではノルム指標 \(|\cdot|^{it}\) に対応する自明な Dirichlet 型の場合に単純極が \(s=-it,1-it\) に現れ、それ以外の unitary Hecke character では整関数である。正規化された自明指標では極は \(0,1\)。

Jacquet–Shalika 型の境界非消失と関数等式により、非自明零点は
\[
0<\Re s<1
\]
にある。ここでいう零点は有限部分 \(L_f\) の trivial zeros ではなく、完備化 \(\Lambda_0\) の零点である。

### D5. 零点の縦座標

重複度込みで
\[
Z(\pi):=\{z\in\mathbb C:\Lambda_0(1/2+iz,\pi)=0\}.
\]
すると
\[
Z(\widetilde\pi)=-Z(\pi),\qquad
Z(\widetilde\pi)=-\overline{Z(\pi)}
\]
が零点の重複度を保って成立し、従って \(Z(\pi)=\overline{Z(\pi)}\)（集合としての共役対称性）である。また \(|\Im z|<1/2\)。

\[
(R)\quad \forall\pi\in\mathcal A,\quad Z(\pi)\subseteq\mathbb R.
\]
これは全 cuspidal standard \(L\)-function に対する大リーマン予想であり、\(\mathrm{GL}_1\) の自明指標を取れば通常の RH を含む。

**Formalization status (Lean 4.36.0 / Mathlib v4.36.0, 2026-12-03):** The ordinate map `s(z)=1/2+i z` is proved to preserve analytic vanishing order. Thus the abstract functional equation `F(s)=A(s)G(1-s)`, with `A` analytic and nonzero at the point, gives equality of multiplicities at `z` and `-z` directly in D5 coordinates. The conjugation/duality law `G(s)=star(F(star s))` gives finite multiplicity equality at `z` and `-star z`, under local analyticity at the paired points and finite vanishing order on the G-side. These are conditional abstract-function lemmas; instantiation for all automorphic L-functions, the zero strip, and R remain unproved.

### D6. Selberg 類

\(\mathcal S\) は標準 Selberg 類の正規化版とする。すなわち \(F(s)=\sum_{m\geq1}a(m)m^{-s}\)、\(a(1)=1\)、\(\Re s>1\) で絶対収束し、次を満たす。

- ある整数 \(m\geq0\) について \((s-1)^mF(s)\) は有限位数の整関数。
- \(\Phi_F(s)=Q^s\prod_{j=1}^r\Gamma(\lambda_js+\mu_j)F(s)\) が
  \[
  \Phi_F(s)=\omega\,\overline{\Phi_F(1-\overline{s})},
  \quad Q,\lambda_j>0,\quad\Re\mu_j\geq0,\quad|\omega|=1
  \]
  を満たす。
- 任意の \(\epsilon>0\) で \(a(m)\ll_\epsilon m^\epsilon\)。
- \(\log F(s)=\sum_{m\geq2}b(m)m^{-s}\) が \(\Re s>1\) で成り立ち、\(b(m)=0\) は \(m\) が素数冪でない場合、かつある \(\theta<1/2\) で \(b(m)\ll m^\theta\)。

次数 \(d_F=2\sum_j\lambda_j\)。原始元とは、\(\mathcal S\) の非定数元の積に分解しない元をいう。\(\mathcal S^{\mathrm{prim}}\) を原始元全体とする。

### D7. Langlands 関手性の弱形

任意の連結簡約群 \(G/\mathbb Q\)、尖点保型表現 \(\pi\) of \(G(\mathbb A)\)、有限次元代数的表現
\[
r:{}^LG\longrightarrow\mathrm{GL}_N(\mathbb C)
\]
に対し、\(\mathrm{GL}_N(\mathbb A)\) の isobaric 表現
\[
\Pi=\boxplus_{j=1}^{k}\Pi_j\otimes|\det|^{x_j},
\quad \Pi_j\in\mathcal A_{n_j},\quad x_j\in\mathbb R,\quad \sum_j n_j=N
\]
が存在し、ほとんど全ての有限素点 \(p\) で Satake パラメータが \(r\) による像と一致することを要求する。強多重度一により \(\Pi\) は一意とする。

この定義は**弱移送**であり、有限個の ramified place と無限素点での局所因子・ガンマ因子・epsilon 因子の完全一致を自動的には主張しない。そこで
\[
\Lambda_{\mathrm{isob}}(s,\pi,r):=
\prod_j\Lambda_0(s+x_j,\Pi_j)
\]
は移送先側で定義した完備 isobaric 積として扱い、ソース側の完全完備 L 関数との同一性は別の強局所互換性として扱う。

\(T\) は \(\mathrm{GL}_n\) 上の表現に対する条件であり、一般の \(G\) のソース表現全てを tempered と主張するものではない。ソースが各非分岐点で tempered なら、代数的 \(r\) は有界パラメータを有界パラメータへ送るため、上記の isobaric 分解で \(x_j=0\) が導かれる。非 tempered なソースでは実数シフトを許す。

### D8. 大単純性の対象

\[
\mathcal P:=\mathcal A^0/(\pi\sim\widetilde\pi).
\]
\(c=\{\pi,\widetilde\pi\}\) に対して
\[
Z^+(\pi):=\{\gamma\in Z(\pi):\gamma>0\}
\]
を重複度込みで定義し、
\[
Y(c)=
\begin{cases}
Z^+(\pi)\uplus Z^+(\widetilde\pi),&\pi\not\simeq\widetilde\pi,\\
Z^+(\pi),&\pi\simeq\widetilde\pi.
\end{cases}
\]
強制される中心零点 \(\gamma=0\) は除外する。多重度の情報を捨てないため、各零点 occurrence を識別した可算集合 \(\Omega_{\mathrm{ord}}\) を用いる。

### D9. Height, density, and one-level statistics

解析的導手を高さ \(t\) で \(\mathfrak c(\pi,t)\) と書き、
\[
\rho_\pi(t):=\frac{1}{2\pi}\log\mathfrak c(\pi,t)
=\frac{n}{2\pi}\log t+O_\pi(1)\quad(t\to\infty)
\]
とする。従って元の \((n/2\pi)\log t\) は主項として保持される。D4 の算術的導手 \(N(\pi)\) と D9 の解析的導手を同一視しない。

\(\Theta>1\)、\(U_\Theta\sim\mathrm{Unif}[\Theta,2\Theta]\) とする。同一の \(U_\Theta\) を使って
\[
\mathsf X_{\pi,\Theta}(U_\Theta):=
\sum_{\gamma\in Z(\pi)}
\delta_{\rho_\pi(\Theta)(\gamma-U_\Theta)}
\]
を定義する（\(R\) の下で \(\mathbb R\) 上の局所有限点測度）。For low-lying family statistics, use a common family scale \(X>1\) and define
\[
D_X(\pi,\phi):=
\sum_{\gamma\in Z(\pi)}
\phi\!\left(\frac{\gamma\log X}{2\pi}\right).
\]
In S3, only representations in the dyadic analytic-conductor shell \(X\le C(\pi)<2X\) are averaged, so all members use the common \(\log X\) normalization. This avoids the degenerate \(\log C(\pi)=0\) case at conductor one.
## 2. Ω-RH の五つの柱

### (R) リーマン性
\[
\forall\pi\in\mathcal A,\quad Z(\pi)\subseteq\mathbb R.
\]

### (L) Langlands 完全性
- **(L1) 弱 Langlands 関手性:** D7 が全 \(G,\pi,r\) で成立。
- **(L2) 強 Artin:** 任意の既約有限像 Artin 表現 \(\rho\) に対して \(\pi(\rho)\in\mathcal A\) が存在し、全有限素点および無限素点の標準局所因子が一致する。同一の正規化の下で算術的導手と epsilon 因子も一致させる。従って完備関数の関数等式と零点多重集合が一致する。
- **(L3) Selberg 完全性:**
  \[
  \boxed{\mathcal S^{\mathrm{prim}}=
  \{F(s)=L(s+i\theta,\pi):\pi\in\mathcal A^0,\ \theta\in\mathbb R,\ F\in\mathcal S\}.}
  \]
  右辺には、シフト後の Dirichlet 級数が標準 Selberg 類 \(\mathcal S\) に実際に属するものだけを含める。これは極の位置を含む公理との整合条件である。特に正規化された自明 GL_1 表現の \(\zeta(s+i\theta)\) は \(\theta=0\) の場合に限り標準 Selberg 類に属する。非定数の虚数シフトを無条件に含めない。この適格条件の下で、原始 Selberg 元が cuspidal automorphic 標準 L 関数の虚数平行移動で尽くされることを要求し、逆包含も含む。

### (T) 一般化 Ramanujan
全 \(\pi\in\mathcal A\)、全有限素点 \(v\) で \(\pi_v\) は tempered。さらに \(v=\infty\) にも temperedness を要求する。有限非分岐素点では全 Satake パラメータの絶対値が \(1\)。

### (I) 大単純性（Grand Simplicity）
\[
\biguplus_{c\in\mathcal P}Y(c)
\]
は重複を持たず、\(\Omega_{\mathrm{ord}}\to\mathbb R_{>0}\) は単射であり、その像は \(\mathbb Q\)-線形独立である。すなわち、任意の相異なる有限個の occurrence \(\gamma_1,\ldots,\gamma_m\) と \(q_j\in\mathbb Q\) に対して
\[
\sum_{j=1}^{m}q_j\gamma_j=0
\quad\Longrightarrow\quad q_1=\cdots=q_m=0.
\]
この一つの条件は、全対象上の単純性と cross-\(L\)-function の有理線形独立性を同時に含む。

### (S) 統計的普遍性

**(S1) 固定 L 関数の高い零点の GUE 極限。** 各固定 \(\pi\in\mathcal A\) に対し、\(\Theta\to\infty\) で
\[
\mathsf X_{\pi,\Theta}(U_\Theta)
\Longrightarrow \mathsf{Sine}_2
\]
が局所有限点測度の vague topology で成立する。\(\mathsf{Sine}_2\) は単位強度の determinantal sine-kernel 過程で、
\[
K(x,y)=\frac{\sin\pi(x-y)}{\pi(x-y)}
\]
を核に持つ。これは Fourier support を制限した有限次数相関公式より強い、完全な点過程収束である。

**(S2) 異なる反傾類間の漸近独立性。** 任意の固定 \(k\geq2\)、相異なる \(c_1,\ldots,c_k\in\mathcal P\) と代表 \(\pi_i\) に対し、S1 と同じ一つのランダム高さ \(U_\Theta\) を共有させる。その上で
\[
(\mathsf X_{\pi_1,\Theta}(U_\Theta),\ldots,
\mathsf X_{\pi_k,\Theta}(U_\Theta))
\Longrightarrow \mathsf{Sine}_2^{\otimes k}.
\]
各成分はそれぞれ自身の \(\rho_{\pi_i}(\Theta)\) で規格化する。独立な高さを別々に取って独立性を人為的に作ることは認めない。有限高さで mixed correlation が存在しないとは主張せず、全ての正規化された cross-connected contribution が極限で消えることを要求する。

**(S3) Katz–Sarnak / SST family density.** An admissible family datum \(\mathfrak F\) consists of a fixed degree \(n\), a subfamily \(\mathcal F\subseteq\mathcal A_n^0\), analytic conductor \(C(\pi)=\mathfrak c(\pi,0)\), dyadic shells
\[
\mathcal F_X=\{\pi\in\mathcal F:X\le C(\pi)<2X\}\qquad(X\to\infty),
\]
nonnegative weights \(w_\pi\), and a stable classical symmetry type \(G(\mathfrak F)\). Admissibility requires \(\#\mathcal F_X<\infty\), \(W_X=\sum_{\pi\in\mathcal F_X}w_\pi\to\infty\), together with the natural local-equidistribution, local-condition and root-number/parity-subfamily conditions specified by the family. Varying-degree collections are decomposed into fixed-degree subfamilies. Sarnak–Shin–Templier provide a working framework for natural families and symmetry type; they do not prove this conjecture for every family.

For every even Schwartz function \(\phi\) whose Fourier transform has arbitrary compact support (no universal small-support restriction), require
\[
\boxed{
\lim_{X\to\infty}\frac1{W_X}
\sum_{\pi\in\mathcal F_X}w_\pi D_X(\pi,\phi)
=
\langle W_{G(\mathfrak F)},\phi\rangle.
}
\]
Here \(W_G\) is the scaling-limit one-level density for the relevant compact classical group, interpreted as a distribution paired with \(\phi\), including any central-zero parity mass.

## 3. 階層

\[
\Omega_0=(R),\qquad
\Omega_1=\Omega_0\land(L),\qquad
\Omega_2=\Omega_1\land(T),
\]
\[
\Omega_3=\Omega_2\land(I),\qquad
\boxed{\Omega_4=\Omega_3\land(S)=:\Omega\text{-RH}.}
\]

柱を削除したり、S1 を制限付き相関だけに置換したり、S2 を独立高さに置換したり、I を各族内の有限独立性に置換したりしない。

## 4. 含意と論理上の注意

- **P1.** \(\Omega_0\Rightarrow RH\)（\(\mathrm{GL}_1\) の自明指標）。
- **P2.** (L2)+(R) から全数体の ERH。数体 \(K\) の Galois 閉包 \(M/\mathbb Q\) と置換表現 \(\operatorname{Ind}_{\operatorname{Gal}(M/K)}^{\operatorname{Gal}(M/\mathbb Q)}1\) の Artin 分解を使う。完備局所因子の一致が必要であり、L2 はそれを要求する。
- **P3.** (L1)+(R) から全数体の unitary Hecke \(L\)-function の GRH。\(G=\operatorname{Res}_{K/\mathbb Q}\mathbb G_m\) と自然な L-group 表現を使う。弱移送では ramified/archimedean 因子が完全一致しないため、有限個の欠落因子が \(\Re s>1/2\) に零点を作らないこと、および functional equation による反対側の制御を別途確認する。Hecke ソースのユニタリ性は非分岐パラメータから実シフトを排除するために利用できるが、これを「一般の \(G\) について T が \(x_j=0\) を保証する」と誤記しない。
- **P4.** (R)+(I) は、明示公式により Besicovitch \(B^2\)-almost periodic な有限次元 race observables の位相を Kronecker–Weyl で扱うための強い入力となる。ただし、任意の race の極限分布が R+I だけから自動的に従うとは主張しない。対象となる race、main term、正規化、明示公式の平均二乗誤差 \(o(1)\)、tie 境界の零測度性を明示したときに限って分布・自然密度の帰結を述べる。
- **P5.** 現在、(R)\(\Rightarrow\)(T) または (T)\(\Rightarrow\)(R) という一般的な定理は知られていない。これは「論理的独立性が証明された」という意味ではない。

## 5. 破棄した Gram 正値性案

Weil 正値性を Rankin–Selberg 零点の素朴な Gram 行列へ拡張する案は採用しない。\(\pi_1=1,\pi_2=\chi\pmod q\) では対角が \(W_\zeta\)、非対角が \(W_\chi\) となる一方、固定 \(h\) に対し explicit formula から \(W_\chi(h)=h(1)\log q+O_h(1)\) 型の成長が現れ、\(W_\zeta\) は固定される。従って \(q\to\infty\) で半正定値性は破れる。この反例は RH の下でも成立するため、単なる RH 強化では救済されない。棄却対象はこの素朴な行列版であり、別形式の正値性定理全般を否定するものではない。

## 6. 既知結果との境界（2026-12-02）

| 領域 | 既知の進展 | Ω-RH で残る要求 |
|---|---|---|
| 標準 L 関数の解析接続・関数等式・零点帯 | GL_n の標準理論 | 全零点の臨界線上性 R |
| Ramanujan | GL_1、GL_2 の古典的特別場合、一般次数の Luo–Rudnick–Sarnak 型上界 | 全次数・全場所の temperedness T |
| Langlands | 多数の特殊関手性・基底変換 | L1 の全群・全 r |
| Artin | 多くの特別場合 | 全既約有限像表現の強い automorphy L2 |
| Selberg 類 | \(1<d<2\) の排除など | 全原始元の automorphic classification L3 |
| GUE | Rudnick–Sarnak の制限付き m-level correlation。Jiang の 2025 preprint は Hypothesis H 全次数を主張し、\(\sum|\xi_j|<2/n\) の smoothed 相関を無条件化 | 完全な sine 点過程収束 S1 |
| cross-zero correlations | Liu–Ye らの相関・superposition 研究。2026年の mixed-correlation preprints は functoriality probes と lower-order arithmetic を扱う | 全 distinct classes に対する同一高さでの積過程極限 S2 |
| 大単純性 | Dirichlet L の GSH は古典的予想。関数体では generic independence の部分結果がある | 全 \(\mathrm{GL}_n/\mathbb Q\) を横断する I |
| 低い零点 | 特定の保型族で Katz–Sarnak density の結果 | 全 SST-admissible families・任意 compact Fourier support の S3 |

Jiang の arXiv:2507.20653 は **2025-07-28 初版のプレプリント**であり、Hypothesis H の全次数成立を著者が主張する。これは Ramanujan 予想全体の証明でも、S1 の完全点過程収束でもない。2026年10〜11月の arXiv:2611.02071 / 2611.02058 は mixed zero correlations と functoriality probes のプレプリントである。有限高さの算術的 mixed terms は S2 と区別し、積過程への極限収束を証明したと解釈しない。査読・訂正履歴を継続確認する。

## 7. 難易度の位置づけ

\(\Omega_0\) は通常の RH を含むため、Ω-RH 全体は少なくとも RH と同じ論理的障壁を含む。さらに、全 Langlands 関手性、強 Artin、Selberg 類分類、一般化 Ramanujan、大域的零点独立性、完全な高零点点過程極限、全族の低零点密度を同時に要求する。これらに共通の証明原理があるかは未解決であり、「RH の何倍難しい」という数値尺度は存在しない。

**結論:** Ω-RH は単一の解析問題というより、複数分野の最大級の予想を束ねた研究体系である。各柱の量化を保持したまま、定義・有限高さ補正・完備化規約・統計的収束概念を固定する。
