# Ω-RH（普遍零点剛性予想）— 厳密仕様

**版:** 1.0.2（2026-12-02）  
**基礎体:** \(\mathbb Q\)  
**標語:** 零点はすべて一本の直線上にあり、関数等式と積構造が強制する関係を除けば、互いに最大限 generic である。

> 本文書は未解決予想の定義仕様であり、証明を主張しない。既知定理・未解決予想・プレプリントの主張・数値的ヒューリスティックを区別する。

## 0. 設計原則

Ω-RH は難易度を緩和しない。対象の量化範囲を維持し、関数の正規化、局所因子、零点の重複度、極限統計の意味を固定する。

1. \(R\) は全次数のユニタリ尖点保型表現の標準 L 関数を対象とする。
2. \(L1\) は全連結簡約群・全有限次元 admissible な Langlands 双対群表現を対象とする。
3. \(T\) は全有限素点・無限素点での temperedness を要求する。
4. \(I\) は全正零点縦座標について大域的な \(\mathbb Q\)-線形独立性を要求し、有限の族や有限次数には限定しない。
5. \(S1\) は制限付き相関公式ではなく、sine-kernel 点過程への完全な局所弱収束を要求する。
6. \(S2\) は全ての固定有限個の異なる反傾表現類について、同一のランダム高さを共有した同時収束を要求する。
7. \(S3\) は SST の意味で admissible な自然族全体を対象とし、Fourier 支持の普遍的な小台制限を設けない。

## 1. 基本定義

### D1. 保型表現の宇宙

\(\mathbb A=\mathbb A_{\mathbb Q}\) とする。\(\mathcal A_n\) を \(\mathrm{GL}_n(\mathbb A)\) の既約ユニタリ尖点保型表現で、中心指標がユニタリであるものの同型類全体とする。

\[
\mathcal A=\bigsqcup_{n\geq1}\mathcal A_n.
\]

### D2. 中心指標の正規化

\(\pi\in\mathcal A_n\) の中心指標の正実数への制限を
\[
\omega_\pi(x)=x^{i\tau_\pi}\quad(x>0)
\]
と書く。\(t_\pi=-\tau_\pi/n\) とし、
\[
\pi^0=\pi\otimes|\det|^{it_\pi}
\]
と定める。すると \(\omega_{\pi^0}|_{\mathbb R_{>0}}=1\) であり、この条件を満たす実数ノルム・ツイストは一意である。\(\mathcal A^0\) をこの正規化代表全体とする。

本仕様では
\[
L(s,\pi\otimes|\det|^{it})=L(s+it,\pi)
\]
を規約とする。したがって符号を含めて
\[
\boxed{\Lambda(s,\pi^0)=\Lambda(s+it_\pi,\pi)},\qquad
\boxed{\Lambda(s,\pi)=\Lambda(s-it_\pi,\pi^0)}.
\]
この二つの式は元の定義の符号規約と一致する。実際、最初の式に (s\mapsto s-it_\pi) を代入すると二つ目の式を得る。

### D3. 局所因子と完備化

各有限素点 \(v\) に局所 Langlands 対応から Weil–Deligne 表現 \(\phi_{\pi_v}\) を対応させる。有限素点の因子は
\[
L(s,\pi_v)=
\det\!\left(1-q_v^{-s}\operatorname{Fr}_v
\mid(\ker N_v)^{I_v}\right)^{-1}
\]
とする。Frobenius の算術／幾何規約は全体で統一する。無限素点では \(\Gamma_{\mathbb R}\)、\(\Gamma_{\mathbb C}\) 因子を用いる。

\[
L_f(s,\pi)=\prod_{v<\infty}L(s,\pi_v),\qquad
L_\infty(s,\pi)=L(s,\pi_\infty),
\]
\[
\boxed{\Lambda_0(s,\pi)=L_\infty(s,\pi)L_f(s,\pi)}.
\]

ここでは算術的導手 \(N(\pi)\) を完備化の積に吸収しない。

### D4. 解析接続・関数等式・零点領域

\(\pi\in\mathcal A_n\) に対し \(\Lambda_0(s,\pi)\) は有理型接続を持ち、
\[
\Lambda_0(s,\pi)=
\varepsilon(\pi)N(\pi)^{1/2-s}
\Lambda_0(1-s,\widetilde\pi),\qquad |\varepsilon(\pi)|=1
\]
を満たす。\(N(\pi)\) は算術的導手である。導手を完備化へ吸収する別規約
\[
\Lambda_N(s,\pi)=N(\pi)^{s/2}\Lambda_0(s,\pi)
\]
を採用するなら、関数等式は
\[
\Lambda_N(s,\pi)=\varepsilon(\pi)\Lambda_N(1-s,\widetilde\pi)
\]
となる。二つの規約を混在させない。

\(n\geq2\) では cuspidal standard completed L-function は整関数である。\(n=1\) ではノルム指標に対応する例外に単純極があり、正規化された自明指標では極は \(s=0,1\) にある。非自明な正規化 Dirichlet 指標ではこの極の例外はない。

完備化の非消失境界と関数等式により、非自明零点は
\[
0<\Re s<1
\]
にある。有限 Euler 積 \(L_f\) の trivial zeros ではなく、完備化 \(\Lambda_0\) の零点を扱う。

### D5. 零点の縦座標

重複度込みで
\[
Z(\pi)=\{z\in\mathbb C:\Lambda_0(1/2+iz,\pi)=0\}
\]
とする。関数等式とユニタリ性から
\[
Z(\widetilde\pi)=-Z(\pi),\qquad
Z(\widetilde\pi)=-\overline{Z(\pi)}
\]
が零点重複度を保って成立する。従って \(Z(\pi)=\overline{Z(\pi)}\) という集合としての共役対称性を持つ。また零点帯は
\[
|\Im z|<1/2
\]
である。

\[
(R)\qquad\forall\pi\in\mathcal A,\quad Z(\pi)\subseteq\mathbb R.
\]
これは全 cuspidal standard L-function の大リーマン予想であり、\(\mathrm{GL}_1\) の自明指標を選ぶと通常の RH を含む。

**Lean 形式化状態（2026-12-03）:** 縦座標写像 `s(z)=1/2+i z` が解析的消滅次数を保存することを形式化した。これにより、抽象関数等式 `F(s)=A(s)G(1-s)`（`A` は該当点で解析的かつ非零）から `z` と `-z` の重複度が一致する定理、および共役・双対関係 `G(s)=star(F(star s))` から `z` と `-star z` の有限重複度が一致する定理を D5 の縦座標で直接得た。後者は両側の局所解析性と G 側の有限消滅次数を仮定する。いずれも抽象関数への条件付き補題であり、全保型 L 関数へのインスタンス化、零点帯、R は未証明である。

### D6. Selberg 類

\(\mathcal S\) は標準 Selberg 類とする。すなわち \(F(s)=\sum_{m\geq1}a(m)m^{-s}\)、\(a(1)=1\)、\(\Re s>1\) で絶対収束し、次を満たす。

- ある整数 \(m\geq0\) について \((s-1)^mF(s)\) は有限位数の整関数。
- \(\Phi_F(s)=Q^s\prod_{j=1}^r\Gamma(\lambda_js+\mu_j)F(s)\) が
  \[
  \Phi_F(s)=\omega\overline{\Phi_F(1-\overline s)},\quad
  Q,\lambda_j>0,\quad\Re\mu_j\geq0,\quad|\omega|=1
  \]
  を満たす。
- 任意の \(\epsilon>0\) で \(a(m)\ll_\epsilon m^\epsilon\)。
- \(\log F(s)=\sum_{m\geq2}b(m)m^{-s}\) が \(\Re s>1\) で成り立つ。\(m\) が素数冪でなければ \(b(m)=0\)、またある \(\theta<1/2\) で \(b(m)\ll m^\theta\)。

次数を \(d_F=2\sum_j\lambda_j\) とする。原始元とは \(\mathcal S\) の非定数元の積に分解しない元であり、その全体を \(\mathcal S^{\mathrm{prim}}\) と書く。

### D7. Langlands 関手性の弱形

任意の連結簡約群 \(G/\mathbb Q\)、\(G(\mathbb A)\) の尖点保型表現 \(\pi\)、Langlands \(L\)-群の有限次元 admissible 表現
\[
r:{}^LG\longrightarrow\mathrm{GL}_N(\mathbb C)
\]
に対し、\(\mathrm{GL}_N(\mathbb A)\) の isobaric 表現
\[
\Pi=\boxplus_{j=1}^{k}\Pi_j\otimes|\det|^{x_j},
\quad \Pi_j\in\mathcal A_{n_j},\quad x_j\in\mathbb R,\quad
\sum_jn_j=N
\]
が存在し、ほとんど全ての有限素点 \(p\) で Satake パラメータが \(r\) による像と一致することを要求する。\(r\) は双対群上では代数的、Weil 群側では admissible とする。強多重度一により \(\Pi\) は一意とする。

これは弱移送であり、有限個の ramified place や無限素点の局所因子・ガンマ因子・epsilon 因子の完全一致を自動的には主張しない。移送先側の完備 isobaric 積を
\[
\Lambda_{\mathrm{isob}}(s,\pi,r)
=\prod_j\Lambda_0(s+x_j,\Pi_j)
\]
と書き、ソース側との完備関数の完全一致は別の強局所互換性として扱う。

\(T\) は GL_n 上の尖点表現に対する条件であり、一般の \(G\) のソース表現全体に対する temperedness ではない。ソースの各非分岐局所パラメータが tempered なら、代数的 \(r\) は有界パラメータを有界パラメータへ送り、適切な非分岐素点で \(x_j=0\) が従う。非 tempered ソースでは実数シフトを許す。

### D8. 大単純性の対象

\[
\mathcal P=\mathcal A^0/(\pi\sim\widetilde\pi)
\]
とする。\(c=\{\pi,\widetilde\pi\}\) に対して
\[
Z^+(\pi)=\{\gamma\in Z(\pi):\gamma>0\}
\]
を重複度込みで定義し、
\[
Y(c)=
\begin{cases}
Z^+(\pi)\uplus Z^+(\widetilde\pi),&\pi\not\simeq\widetilde\pi,\\
Z^+(\pi),&\pi\simeq\widetilde\pi.
\end{cases}
\]
根数により強制される中心零点 \(\gamma=0\) は意図的に除く。重複度を保持するため、各零点の occurrence を区別した集合 \(\Omega_{\mathrm{ord}}\) を用いる。

### D9. 高さ・密度・1準位統計

解析的導手を高さ \(t\) で \(\mathfrak c(\pi,t)\) と書き、
\[
\rho_\pi(t)=\frac1{2\pi}\log\mathfrak c(\pi,t)
=\frac n{2\pi}\log t+O_\pi(1)\quad(t\to\infty)
\]
とする。従って元の \(\frac n{2\pi}\log t\) は主項として保たれる。算術的導手 \(N(\pi)\) と解析的導手を混同しない。

\(\Theta>1\)、\(U_\Theta\sim\mathrm{Unif}[\Theta,2\Theta]\) とする。同一の \(U_\Theta\) によって
\[
\mathsf X_{\pi,\Theta}(U_\Theta)
=\sum_{\gamma\in Z(\pi)}
\delta_{\rho_\pi(\Theta)(\gamma-U_\Theta)}
\]
を定義する。これは \(R\) の下で \(\mathbb R\) 上の局所有限点測度となる。族の低い零点統計に用いる共通スケールを \(X>1\) とし、
\[
D_X(\pi,\phi):=
\sum_{\gamma\in Z(\pi)}
\phi\!\left(\frac{\gamma\log X}{2\pi}\right)
\]
と定義する。S3 では解析的導手が \(X\le C(\pi)<2X\) の dyadic shell に属する表現だけを平均するため、全要素が共通の \(\log X\) で正規化される。これにより導手1の例外で \(\log C(\pi)=0\) となる問題を避ける。
## 2. Ω-RH の五本柱

### (R) リーマン性
\[
\forall\pi\in\mathcal A,\quad Z(\pi)\subseteq\mathbb R.
\]

### (L) Langlands 完全性
- **(L1) 弱 Langlands 関手性:** D7 が全 \(G,\pi,r\) で成立。
- **(L2) 強 Artin:** 任意の既約有限像 Artin 表現 \(\rho\) に対して \(\pi(\rho)\in\mathcal A\) が存在し、全有限素点および無限素点の標準局所因子が一致する。同一の正規化の下で算術的導手と epsilon 因子も一致させる。従って完備関数の関数等式と零点多重集合が一致する。
- **(L3) Selberg 完全性:**
  \[
  \boxed{
  \mathcal S^{\mathrm{prim}}
  =
  \{F(s)=L(s+i\theta,\pi):
  \pi\in\mathcal A^0,\ \theta\in\mathbb R,\ F\in\mathcal S\}.
  }
  \]
  L3 は Ω1 の段階で T を先取りしない。右辺にはシフト後の Dirichlet 級数が実際に標準 Selberg 類に属するものだけを含める。これは極の位置を含む Selberg 公理との整合条件である。特に正規化された自明 GL1 表現の \(\zeta(s+i\theta)\) は \(\theta=0\) の場合に限り標準 Selberg 類に属する。非定数の虚数シフトを無条件に含めない。この適格条件の下で、原始 Selberg 元が cuspidal automorphic 標準 L 関数の虚数平行移動で尽くされることを要求し、逆包含も含む。

### (T) 一般化 Ramanujan
全 \(\pi\in\mathcal A\)、全有限素点 \(v\) で \(\pi_v\) は tempered。さらに \(v=\infty\) にも temperedness を要求する。有限非分岐素点では全 Satake パラメータの絶対値が \(1\)。

### (I) 大単純性（Grand Simplicity）
\[
\biguplus_{c\in\mathcal P}Y(c)
\]
は重複を持たず、\(\Omega_{\mathrm{ord}}\to\mathbb R_{>0}\) は単射であり、その像は \(\mathbb Q\)-線形独立である。すなわち相異なる有限個の零点 occurrence \(\gamma_1,\ldots,\gamma_m\) と \(q_j\in\mathbb Q\) に対して
\[
\sum_{j=1}^{m}q_j\gamma_j=0
\Longrightarrow q_1=\cdots=q_m=0.
\]
これにより各零点の単純性と異なる L 関数を横断する有理線形独立性を同時に要求する。

### (S) 統計的普遍性

**(S1) 固定 L 関数の高い零点の GUE 極限。** 各固定 \(\pi\in\mathcal A\) に対し、\(\Theta\to\infty\) で
\[
\mathsf X_{\pi,\Theta}(U_\Theta)\Longrightarrow\mathsf{Sine}_2
\]
が局所有限点測度の vague topology で成立する。\(\mathsf{Sine}_2\) は単位強度の determinantal sine-kernel 過程であり、
\[
K(x,y)=\frac{\sin\pi(x-y)}{\pi(x-y)}
\]
を核に持つ。これは制限付き Fourier support の相関公式より強い完全な点過程収束である。

**(S2) 異なる反傾類間の漸近独立性。** 任意の固定 \(k\geq2\)、相異なる \(c_1,\ldots,c_k\in\mathcal P\) と代表 \(\pi_i\) に対し、全成分に一つの共通ランダム高さ \(U_\Theta\) を使い、
\[
(\mathsf X_{\pi_1,\Theta}(U_\Theta),\ldots,
\mathsf X_{\pi_k,\Theta}(U_\Theta))
\Longrightarrow\mathsf{Sine}_2^{\otimes k}.
\]
各成分は自身の \(\rho_{\pi_i}(\Theta)\) で規格化する。独立な高さを別々に取ることは認めない。有限高さの mixed correlation が存在しないとは主張せず、正規化された cross-connected contribution が極限で消えることを要求する。

**(S3) Katz–Sarnak / SST 族密度。** admissible family datum \(\mathfrak F\) は、固定次数 \(n\)、\(\mathcal A_n^0\) の部分族 \(\mathcal F\)、解析的導手 \(C(\pi)=\mathfrak c(\pi,0)\)、dyadic shell
\[
\mathcal F_X=\{\pi\in\mathcal F:X\le C(\pi)<2X\}\qquad(X\to\infty),
\]
非負重み \(w_\pi\)、安定した古典的対称性型 \(G(\mathfrak F)\) からなる。admissible 条件は \(\#\mathcal F_X<\infty\)、\(W_X=\sum_{\pi\in\mathcal F_X}w_\pi\to\infty\)、family が指定する自然な局所 equidistribution・局所制約・root-number/parity subfamily の条件を含む。次数が変わる族は固定次数部分族に分解する。Sarnak–Shin–Templier は自然族と対称性型を扱う作業枠組みを与えるが、全ての族に対する本予想の成立を証明したものではない。

任意の偶 Schwartz 関数 \(\phi\)（\(\widehat\phi\) は任意のコンパクト集合に台を持ち、普遍的な小台制限は置かない）について
\[
\boxed{
\lim_{X\to\infty}
\frac1{W_X}\sum_{\pi\in\mathcal F_X}w_\pi D_X(\pi,\phi)
=
\langle W_{G(\mathfrak F)},\phi\rangle.
}
\]
\(W_G\) は該当するコンパクト古典群の scaling-limit one-level density を表す分布であり、中心零点の parity mass も含める。右辺は分布と test function の pairing と解釈する。

## 3. 階層

\[
\Omega_0=(R),\quad
\Omega_1=\Omega_0\land(L),\quad
\Omega_2=\Omega_1\land(T),
\]
\[
\Omega_3=\Omega_2\land(I),\quad
\boxed{\Omega_4=\Omega_3\land(S)=:\Omega\text{-RH}.}
\]

柱を削除したり、S1 を制限付き相関公式へ置換したり、S2 を独立高さに置換したり、I を有限族内の独立性に置換したりしない。

## 4. 含意と論理上の注意

- **P1.** \(\Omega_0\Rightarrow RH\)。GL1 の自明指標を取る。
- **P2.** (L2)+(R) から全数体の ERH。数体 \(K\) の Galois 閉包 \(M/\mathbb Q\) と置換表現 \(\operatorname{Ind}_{\operatorname{Gal}(M/K)}^{\operatorname{Gal}(M/\mathbb Q)}1\) の Artin 分解を用いる。完備局所因子の一致は L2 に要求する。
- **P3.** (L1)+(R) から全数体の unitary Hecke L-function の GRH。\(G=\operatorname{Res}_{K/\mathbb Q}\mathbb G_m\) と自然な L-group 表現を用いる。弱移送では ramified/archimedean 因子が完全一致しないため、有限個の欠落因子が \(\Re s>1/2\) に零点を作らないこと、および関数等式による反対側の制御を別途確認する。Hecke ソースのユニタリ性は非分岐パラメータから実シフトを排除するために使えるが、「一般の G に対して T が全ての \(x_j=0\) を保証する」とは書かない。
- **P4.** (R)+(I) は明示公式を通じて、Besicovitch \(B^2\)-almost periodic な有限次元 race observable の位相を Kronecker–Weyl で扱うための強い入力となる。ただし全ての race の極限分布が R+I だけから自動的に従うとは主張しない。対象 race、main term、正規化、明示公式の平均二乗誤差 \(o(1)\)、tie 境界の零測度性を指定した場合に結論を述べる。
- **P5.** 現在、(R)\(\Rightarrow\)(T) または (T)\(\Rightarrow\)(R) という一般的な定理は知られていない。これは両者の論理的独立性が証明済みという意味ではない。

## 5. 破棄した Gram 正値性案

Weil 正値性を Rankin–Selberg 零点の素朴な Gram 行列へ拡張する案は採用しない。\(\pi_1=1,\pi_2=\chi\pmod q\) では対角が \(W_\zeta\)、非対角が \(W_\chi\) となる一方、固定 \(h\) に対して explicit formula から
\[
W_\chi(h)=h(1)\log q+O_h(1)
\]
型の成長が現れ、\(W_\zeta\) は固定される。従って \(q\to\infty\) で半正定値性は破れる。この反例は RH の下でも成立するため、単なる RH 強化では救済されない。棄却対象はこの素朴な行列版であり、別形式の正値性定理全般を否定するものではない。

## 6. 既知結果との境界（2026-12-02）

| 領域 | 既知の進展 | Ω-RH に残る要求 |
|---|---|---|
| 標準 L 関数の解析接続・関数等式・零点帯 | GL_n の標準理論 | 全零点の臨界線上性 R |
| Ramanujan | GL1、GL2 の古典的特別場合、一般次数の Luo–Rudnick–Sarnak 型上界 | 全次数・全場所の temperedness T |
| Langlands | 多数の特殊関手性・基底変換 | L1 の全群・全 r |
| Artin | 多くの特別場合 | 全既約有限像表現の強い automorphy L2 |
| Selberg 類 | \(1<d<2\) の排除など | 全原始元の automorphic classification L3 |
| GUE | Rudnick–Sarnak の制限付き m-level correlation。Jiang の 2025 preprint は Hypothesis H 全次数を主張し、\(\sum|\xi_j|<2/n\) の smoothed 相関を無条件化 | 完全な sine 点過程収束 S1 |
| cross-zero correlations | Liu–Ye らの相関・superposition 研究。2026年の mixed-correlation preprints は functoriality probes と lower-order arithmetic を扱う | 全 distinct classes に対する同一高さでの積過程極限 S2 |
| 大単純性 | Dirichlet L の GSH は古典的予想。関数体では generic independence の部分結果がある | 全 GL_n/Q を横断する I |
| 低い零点 | 特定の保型族で Katz–Sarnak density の結果 | 全 SST-admissible families・任意 compact Fourier support の S3 |

Jiang の arXiv:2507.20653 は 2025-07-28 初版のプレプリントであり、Hypothesis H の全次数成立を著者が主張する。これは Ramanujan 予想全体の証明でも、S1 の完全点過程収束でもない。2026年10〜11月の mixed zero correlation のプレプリントは、有限高さの算術的 mixed term と S2 が要求する極限の独立性を区別して読む。査読・訂正履歴を継続確認する。

## 7. 難易度の位置づけ

\(\Omega_0\) は通常の RH を含むため、Ω-RH 全体は少なくとも RH と同じ論理的障壁を含む。さらに全 Langlands 関手性、強 Artin、Selberg 類分類、一般化 Ramanujan、大域的零点独立性、完全な高零点点過程極限、全族の低零点密度を同時に要求する。「RH の何倍難しい」という数学的尺度は存在しない。

**結論:** Ω-RH は単一の解析問題というより、複数分野の最大級の予想を束ねた研究体系である。各柱の量化を保持したまま、定義・有限高さ補正・完備化規約・統計的収束概念を固定する。
