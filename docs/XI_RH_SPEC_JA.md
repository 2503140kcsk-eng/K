# Ξ-RH（零点・素点・モチーフ三位一体剛性予想）— 厳密仕様

**版:** 1.0.0（2026-12-07）  
**基礎体:** \(\mathbb Q\)  
**親仕様:** [Ω-RH 厳密仕様 v1.0.2](OMEGA_RH_SPEC_JA.md)  
**標語:** 零点・素点・モチーフが三位一体で剛い。零点は線上で最大限 generic、素数側は一様に等分布、モチーフは全て自動的で、しかも超越数論的にも独立。

> 本書は未解決予想の定義仕様であり、証明を主張しない。既知定理、条件付き定理、未解決予想、ヒューリスティック、有限計算を区別する。Ξ-RH は Ω-RH の D1〜D9 と定義・量化を継承し、対象を削ったり、統計の極限を有限相関公式へ置き換えたりしない。

## 0. 設計原則と証拠ラベル

Ξ-RH は Ω-RH の「零点」中心の剛性に、次の三方向を追加する。

1. **水平拡張（対象）:** 幾何的 Galois 表現・強互換系・モチーフを導入し、保型 L 関数との対応を全域化する。
2. **垂直拡張（精度）:** 素点の等分布、値分布、全モーメント、極値、CFKRS 型低次補正、零点点過程の高次補正を扱う。
3. **代数的拡張（独立性）:** Ω-RH の occurrence 単位の \(\mathbb Q\)-線形独立性を、\(\overline{\mathbb Q}\)-線形独立性と、さらに \(\mathbb Q\)-代数的独立性へ格上げする。

全文書・Lean 宣言・実験結果に次の証拠ラベルを付ける。

- **PROVED:** 査読済み文献で、記載した仮定・対象・正規化の範囲において証明済み。
- **CONDITIONAL:** 明記した他の予想・定理を仮定したときの論理的帰結。
- **CONJECTURE:** 未解決の数学的主張。
- **HEURISTIC:** ランダム行列・確率モデル・漸近予測に基づく予想。
- **PREPRINT:** プレプリントの著者による主張。査読済み定理と同一視しない。
- **COMPUTED:** 有限範囲・有限精度で再現可能な計算。
- **FORMALIZED_ASSUMPTION:** Lean 等に未証明の仮定として明示した命題。証明ではない。

数学的に必要な定義の補修は許すが、量化範囲・対象・要求される極限を弱める修正は禁止する。補修理由は第10節に記録する。

## 1. 継承層 X1 — Ω-RH

**X1（継承）**: Ω-RH の D1〜D9 をそのまま継承する。したがって \(\mathcal A,\mathcal A^0,\mathcal P,Z(\pi),Y(c),\mathcal S,\mathfrak c(\pi)\) は [Ω-RH 厳密仕様 v1.0.2](OMEGA_RH_SPEC_JA.md) の定義を指す。Ξ-RH のために Ω-RH の対象クラスや量化範囲を再定義しない。

特に Ω-RH D8 の零点 occurrence（重複度を区別した零点の出現）を維持する。単に縦座標の値の集合へ潰してはならない。Ω-RH の大単純性 I が要求する occurrence の単射性・\(\mathbb Q\)-線形独立性は Ξ-RH の全階層に残る。

## 2. 素点層 X2 — Satake データと対数微分

\(\pi\in\mathcal A_n\) とする。

- \(\mathfrak S(\pi)\) は \(\pi\) の分岐有限素点の有限集合とする。
- \(p\notin\mathfrak S(\pi)\) では Satake 多重集合を \(\{\alpha_j(\pi_p)\}_{j=1}^n\) とし、
  \[
  L_p(s,\pi)=\prod_{j=1}^{n}(1-\alpha_j(\pi_p)p^{-s})^{-1},\qquad
  L^{\mathfrak S}(s,\pi)=\prod_{p\notin\mathfrak S(\pi)}L_p(s,\pi).
  \]
- 対数微分係数を
  \[
  -\frac{(L^{\mathfrak S})'}{L^{\mathfrak S}}(s,\pi)
  =\sum_{m\ge2}\Lambda_\pi^{\mathfrak S}(m)m^{-s}
  \quad(\Re s>1)
  \]
  によって定義する。明示的には
  \[
  \Lambda_\pi^{\mathfrak S}(p^r)
  =(\log p)\sum_{j=1}^{n}\alpha_j(\pi_p)^r
  \quad(p\notin\mathfrak S(\pi),\ r\ge1),
  \]
  それ以外の \(m\) では \(0\) とする。有限個の分岐素点の局所項を含む全 L 関数の対数微分係数とは区別する。
- \((T)\) の下では非分岐 Satake パラメータは tempered であり、\(|\alpha_j(\pi_p)|=1\)。したがって Satake 共役類を \(\theta_p(\pi)\in\operatorname{Conj}(U(n))\) と書く。

**証拠状態:** 対数微分係数の Euler 因子からの導出は定義に基づく恒等式。全素点での \(|\alpha_j|=1\) は Ξ-RH が継承する Ramanujan 予想 (T) を仮定した帰結であり、一般次数について既知定理とは主張しない。

## 3. Tannaka 極データ X3 — Sato–Tate 群の定義

### 3.1 単独表現

\((L1)\) の下で、\(\mathrm{GL}_n(\mathbb C)\) の既約代数的表現 \(\tau\) に対して
\[
m_\tau(\pi):=-\operatorname{ord}_{s=1}L^{\mathfrak S}(s,\pi,\tau)
\]
と置く。ただしこの式は、該当する部分 L 関数の \(s=1\) 近傍での有理型接続と有限の位数が定義される場合に限る。その解析接続・有限位数を個別に仮定できない箇所では、\(m_\tau\) 自体を未定義のままにせず、ST の必要仮定として明示する。

\(G_\pi\le U(n)\) は次の条件を満たすコンパクト閉部分群とする。
\[
m_\tau(\pi)=\dim(\tau|_{G_\pi})^{G_\pi}
\qquad\text{for every irreducible algebraic }\tau.
\]
**ST 群の存在と共役を除く一意性は、ST の主張に含める。** 単なる整数列の一致のみから、任意の非連結コンパクト群について自動的な一意性を仮定しない。厳密な Tannaka 再構成では、テンソル積・双対・不変テンソルを含む表現圏とファイバー関手（基底ベクトル空間を忘れない関手）を保持する。

### 3.2 組の結合群

\((\pi_1,\ldots,\pi_k)\), \(\pi_i\in\mathcal A_{n_i}\) に対し、\(\tau=(\tau_1,\ldots,\tau_k)\) の各成分への作用を用いて
\[
m(\tau):=-\operatorname{ord}_{s=1}
L^{\mathfrak S}\!\left(s,\bigotimes_{i=1}^{k}(\pi_i,\tau_i)\right)
\]
を定義する。結合群 \(G_{\pi_1,\ldots,\pi_k}\) は \(\prod_iU(n_i)\) のコンパクト閉部分群であり、
\[
m(\tau)=\dim\left(\bigotimes_i\tau_i\right)^{G_{\pi_1,\ldots,\pi_k}}
\]
を満たすものとする。結合群の存在・共役を除く一意性も ST の主張に含める。

**重要な非積性:** \(\pi\) と \(\pi\otimes\chi\)（\(\chi\) は有限位数 Hecke 指標）の非分岐 Satake データは
\[
\theta_p(\pi\otimes\chi)=\chi(p)\theta_p(\pi)
\]
で決定論的に結び付く。したがってその結合分布を無条件に積 Haar と記述してはならない。正しい予想対象は結合群 \(G_{\pi_1,\ldots,\pi_k}\) 上の Haar 測度を共役類空間へ押し出した測度であり、積 Haar は結合群が実際に積群である場合に限る。

## 4. モチーフ層 X4 — 幾何的表現と強互換系

### 4.1 幾何的既約表現

\(\ell\) を素数とし、
\[
\rho_\ell:G_{\mathbb Q}\longrightarrow\mathrm{GL}_m(\overline{\mathbb Q}_\ell)
\]
を連続表現とする。\(\rho_\ell\) が **幾何的** であるとは、有限個の素数を除き不分岐であり、\(\ell\) において de Rham であり、既約であることをいう。これは本仕様で採用する定義であり、他文献の「geometric」に含まれる追加条件（たとえば特定の Hodge–Tate 重み条件）を暗黙に混入させない。

幾何的表現の族 \(\{\rho_\ell\}_\ell\) が **強互換系** であるとは、有限個の例外素数の外で、Frobenius 特性多項式と局所 Weil–Deligne 表現（慣例を固定した同型類）が \(\ell\) に依存しないことをいう。体の埋め込み・係数体・例外素数集合も互換系データに含める。

### 4.2 Frobenius と局所因子の規約

本仕様では étale コホモロジーの通常の Weil 予想の規約に合わせ、\(\mathrm{Frob}_p\) は **幾何的 Frobenius** とする。局所因子を
\[
L_p(s,\rho_\ell)
=\det\!\left(1-\rho_\ell(\mathrm{Frob}_p)p^{-s}
\mid (\ker N_p)^{I_p}\right)^{-1}
\]
とする。ここで \(I_p\) は惰性群、\(N_p\) は Weil–Deligne モノドロミー作用素である。算術的 Frobenius を用いる文献・ソフトウェアと比較するときは逆元を取る規約を一貫して変換し、特性多項式と Satake パラメータの符号を混在させない。Gamma 因子は Hodge–Tate / de Rham データから指定する。

スムース射影多様体 \(X/\mathbb Q\) の \(H^i_{\mathrm{ét}}(X_{\overline{\mathbb Q}},\mathbb Q_\ell)\) に由来する既約な半単純成分は、Deligne の純性定理の範囲で重み \(i\) の純な幾何的表現を与える。ここで「純性」は Frobenius 固有値の絶対値についての主張であり、任意の Galois 表現の自動性や Fontaine–Mazur 予想の解決を意味しない。

## 5. Ξ-RH の柱

### (M) モチーフ reciprocity — Fontaine–Mazur–Langlands 完全形

(M) は以下の連言である。

- **(M1) 幾何から保型へ:** 幾何的既約 \(\rho_\ell\)（または指定された強互換系の既約成分）に対し、\(\pi\in\mathcal A_m(\mathbb Q)\) と整数重み \(w\) が存在し、ほとんど全ての素数 \(p\) について、同じ幾何的 Frobenius 規約の下で
  \[
  \det(1-\rho_\ell(\mathrm{Frob}_p)X)
  =\prod_{j=1}^{m}(1-p^{w/2}\alpha_j(\pi_p)X).
  \]
  係数体への埋め込みと \(\ell\)-独立性を明記する。これは有限個の良い素数での一致に限った主張であり、悪い素数・無限素点は M3 によって別に要求する。
- **(M2) 保型から幾何へ:** 指定された C-代数的な \(\pi\in\mathcal A\) に対し、幾何的強互換系 \(\{\rho_{\pi,\ell}\}_\ell\) が存在し、良い素数の Frobenius 多項式が上の正規化と一致する。Clozel の代数性条件と、Galois 表現の構成が既知の範囲を区別する。全ての C-代数的 cuspidal \(\pi\) に対する一般形は既知定理として扱わない。
- **(M3) 強局所大域整合:** 分岐素点の Weil–Deligne データ、惰性不変部分、モノドロミー核、無限素点の局所 Langlands パラメータ、Gamma 因子、epsilon 因子、導手を完全に一致させる。M1 の良い素点での多項式一致から M3 を推論しない。

(M) 全体は未解決の完全形の予想として扱う。部分的なモジュラー性・既知の保型性定理を、全幾何的表現についての M と取り違えない。

### (ST) 一般 Sato–Tate

- **(ST-a) 群の存在:** (T) を満たす全 \(\pi\in\mathcal A\) に対し、X3 の \(G_\pi\) が存在する。
- **(ST-b) 単独等分布:** \(\pi_{\mathrm{prime}}(x)=\#\{p\le x:p\text{ prime}\}\) とし、
  \[
  \mu_\pi=\lim_{x\to\infty}
  \frac{1}{\pi_{\mathrm{prime}}(x)}
  \sum_{\substack{p\le x\\p\notin\mathfrak S(\pi)}}
  \delta_{\theta_p(\pi)}
  \]
  が弱収束の意味で存在し、\(G_\pi\) 上の Haar 測度の共役類空間への押し出しとなる。
- **(ST-c) 結合等分布:** 任意の固定有限組に対し、積群 \(\prod_i U(n_i)\) の部分群 \(G_{\pi_1,\ldots,\pi_k}\) 上の Haar 押し出しに対する結合等分布が成立する。積 Haar は、結合群が積群であることを別途示した場合だけ用いる。

### (V) 値分布・モーメント・極値

#### (V1) Selberg 中心極限定理

\(T\ge3\)、\(t\) を \([T,2T]\) 上の一様乱数とする。\(\log L(1/2+it,\pi)\) は Euler 積の対数から解析接続した連続枝（unwrapped logarithm）として定義し、零点を通る高さは測度零集合として除く。主値 \(\operatorname{Arg}\) の不連続を含む principal logarithm を採用しない。

\[
\frac{\bigl(\Re\log L(1/2+it,\pi),\Im\log L(1/2+it,\pi)\bigr)}
{\sqrt{\frac12\log\log T}}
\Longrightarrow N(0,I_2).
\]
これは複素ガウスの実部・虚部がそれぞれ \(\frac12\log\log T\) の分散を持つという正規化である。一般の GL(n) についての Selberg CLT は零点密度等の仮定・既知範囲を確認し、すべてを無条件定理として扱わない。

#### (V2) 異なる原始クラスの独立性

任意の相異なる固定原始反傾クラス \(c_1,\ldots,c_k\in\mathcal P\) に対し、同一のランダム高さ \(t\in[T,2T]\) を共有したベクトルが、V1 の \(k\) 個の独立な極限分布へ収束することを要求する。高さを成分ごとに独立に取り直してはならない。これは結合 Sato–Tate 群の非積性と矛盾する主張ではなく、値の対数に関する漸近共分散・高次 cumulant の消失を別途要求する強い予想である。

#### (V3) 結合 universality

相異なる原始クラス \(\pi_1,\ldots,\pi_k\) と、コンパクト集合
\[
K\subset\{s\in\mathbb C:1/2<\Re s<1\}
\]
（補集合は連結）を取る。各 \(f_i\) は K 上で連続、内部で正則、かつ **K 上で零点を持たない** 関数とする。任意の \(\varepsilon>0\) に対し
\[
\liminf_{T\to\infty}\frac1T
\operatorname{meas}\left\{t\in[T,2T]:
\max_i\max_{s\in K}|L(s+it,\pi_i)-f_i(s)|<\varepsilon
\right\}>0.
\]
これは、通常の Voronin 型 universality と同じく非消失ターゲットを要求する。Ω₀ の下で \(L(s+it,\pi)\) が K に零点を持たない場合、Hurwitz の定理により、零点を持つ任意の非零ターゲットを一様極限として許すことはできない。零関数を許す場合は別途退化ターゲットとして明示する。さらに本仕様は [0,T] の正下密度より強い dyadic interval [T,2T] での正下密度を要求する。

#### (V4) 算術的モーメント

整数 \(k\ge1\) に対し
\[
L(s,\pi)^k=\sum_{m\ge1}D_{k,\pi}(m)m^{-s}
\quad(\Re s>1)
\]
で係数を定める。算術因子
\[
a_k(\pi)=\lim_{x\to\infty}
\prod_{p\le x}
\left[
(1-p^{-1})^{k^2}
\sum_{m\ge0}|D_{k,\pi}(p^m)|^2p^{-m}
\right]
\]
と
\[
g(k)=\prod_{j=0}^{k-1}\frac{j!}{(j+k)!}
=\frac{G(k+1)^2}{G(2k+1)}
\]
を定める。\(G\) は Barnes G 関数である。積の収束と有限個の分岐素点の局所因子を区別し、(T) と Rankin–Selberg 型 \(L(s,\pi\times\widetilde\pi)\) の \(s=1\) での単純極など必要な仮定を明記する。

\[
\frac1T\int_T^{2T}|L(1/2+it,\pi)|^{2k}\,dt
\sim a_k(\pi)g(k)(n\log T)^{k^2}.
\]
この式は Ξ-RH の予想であり、一般の \(\pi,k\) に関する定理ではない。ここで \((n\log T)^{k^2}\) を採用することは、一般に文献で用いられる \(C(k,\pi)T(\log T)^{k^2}\) という形（\(C(k,\pi)\) は対象 \(\pi\) に依存する定数）に対し、主係数を \(C(k,\pi)=n^{k^2}a_k(\pi)g(k)\) と具体的に固定する追加予想である。したがって、これは単に解析的導手 \(\log C(t,\pi)\sim n\log T\) を代入した標準的な正規化と説明してはならない。定義された Euler 積 \(a_k(\pi)\) とこの次数因子の組が CFKRS の定数と一致するかを、degree ごとに独立に照合する。ζ の場合は \(n=1\)、\(a_2(\zeta)=6/\pi^2\)、\(g(2)=1/12\) なので、既知の四次モーメント主係数 \(1/(2\pi^2)\) と整合するが、これは \(n>1\) の検証にはならない。

#### (V5) 極値（HEURISTIC）

\[
\max_{t\in[T,2T]}|L(1/2+it,\pi)|
=\exp\!\left(\left(\frac1{\sqrt2}+o(1)\right)
\sqrt{n\log T\,\log\log T}\right).
\]
これは発見的予測としてのみ置く。最大値の上界・下界の一方を示す既知結果と、両側の一致する漸近式を区別する。

### (B) 低次構造と有限高さ補正

- **(B1) CFKRS 型モーメント多項式:** 2k 個のシフトを入れた積、近似関数等式、対角項、Euler 積への拡張、\(\binom{2k}{k}\) 個の置換・入れ替え項から決まる多項式 \(P_{k,\pi}\) を定義する。必要な正規化・シフトの極限操作・Euler 積の収束領域を仕様に含め、
  \[
  \int_T^{2T}|L(1/2+it,\pi)|^{2k}\,dt
  =\int_T^{2T}P_{k,\pi}(\log(t/2\pi))\,dt
  +O_{\pi,k,\varepsilon}(T^{1/2+\varepsilon})
  \]
  を予想する。一般の保型 L 関数についての定理と誤記しない。
- **(B2) 高次相関の低次補正:** 固定 k と明記した test-function class の下で
  \[
  R_k=W^{(k)}+
  \sum_{j=1}^{J}(n\log T)^{-j}r_j^{(k)}
  +O((\log T)^{-J-1})
  \]
  という漸近展開を要求する。\(W^{(k)}\) は sine kernel の行列式
  \[
  W^{(k)}(x)=\det\!\left[
  \frac{\sin\pi(x_i-x_j)}{\pi(x_i-x_j)}
  \right]_{i,j=1}^{k}
  \]
  である。係数 \(r_j^{(k)}\) は Ratios Conjecture / CFZ の予測で計算するが、一般の π について係数の正しさ・誤差項を証明済みとしない。任意のテスト関数に対する一様性を暗黙に含めず、test-function topology と uniformity を明記する。

**B の証拠状態:** CFKRS / Ratios Conjecture から得る一般式は HEURISTIC または CONJECTURE。有限範囲の数値一致は COMPUTED。

## 6. 代数的独立性

### (I⁺) Baker 型の \(\overline{\mathbb Q}\)-線形独立性

\[
\mathbb L=\{1\}\cup\{\log p:p\text{ prime}\}\cup Y,
\qquad
Y=\biguplus_{c\in\mathcal P}Y(c)
\]
とする。各 \(\log p\) は正実数の実自然対数、Y は Ω-RH D8 の occurrence 単位の正の零点縦座標である。

(I⁺) は、\(\mathbb L\) の任意の有限部分集合が \(\overline{\mathbb Q}\) 上線形独立であるという主張である。すなわち
\[
\beta_0+\sum_p\beta_p\log p+\sum_{\gamma\in Y}\beta_\gamma\gamma=0,
\quad \beta_0,\beta_p,\beta_\gamma\in\overline{\mathbb Q}
\]
（非零係数は有限個）なら、全係数が 0 である。

\(\{1\}\cup\{\log p\}\) の部分は Baker の線形独立定理の帰結であり、Ξ-RH の新規部分は Y を含む零点縦座標の代数係数線形独立性である。I⁺ はすべての \(\gamma\in Y\) の超越性、異なる occurrence の比 \(\gamma_1/\gamma_2\) が代数的数ではないことを含意する。単純零点性と occurrence の衝突排除は、別途継承した Ω-RH D8 / I により既に要求されている。

### (SC) Schanuel 型代数的独立性閉包

\[
\{\pi_{\rm circ}\}\cup\{\log p:p\text{ prime}\}\cup Y
\]
は \(\mathbb Q\) 上代数的独立であるとする。ここで \(\pi_{\rm circ}\) は円周率であり、保型表現を表す記号 \(\pi\) と区別する。可算無限集合の代数的独立性は、その任意の有限部分集合が代数的独立であることを意味する。

Schanuel 予想を仮定すると、\(\{\pi_{\rm circ}\}\cup\{\log p\}\) の有限部分集合の代数的独立性が従う。適用には \(i\pi_{\rm circ}\) と有限個の \(\log p\) を用い、指数 \(e^{i\pi_{\rm circ}}=-1\)、\(e^{\log p}=p\) が代数的であること、入力の \(\mathbb Q\)-線形独立性を確認する。Baker の定理がログ部分の線形独立性を与える。

Y を含む部分は Schanuel から自動的には従わず、SC の独立した新規予想として残す。SC は I⁺ より強いが、両者を定義上同一視しない。SC が成立すれば、その任意有限部分集合の一次式に関する代数的関係も排除されるため、I⁺ の全対象が含まれる。

## 7. 構成的 Hilbert–Pólya 層 H（任意の追加枝）

(H) は Ξ-RH の中心的な含意ではなく、構成問題を独立に追跡する追加枝である。以下の全てを満たす空間 \(\mathcal X\)、連続流 \(\varphi^t\)、flat なエルミート束への関手、閉軌道と局所データの対応、および \(L^2\) コホモロジー上の自己共役生成子が存在すると要求する。

1. 閉軌道は素数冪 \(p^r\) に周期 \(r\log p\) で対応する。
2. 軌道に沿うホロノミーは対応する Satake 共役類の r 乗を表す。
3. 流れの生成子は指定 Hilbert 空間上で稠密定義され、本質的自己共役（または自己共役拡張が一意）である。
4. Lefschetz 型跡公式・スペクトル行列式が、正規化・分岐因子・Gamma 因子・自明零点を含む明示公式と一致する。
5. スペクトルと L 関数の非自明零点の対応を重複度込みで証明する。

**条件付き含意:** 自己共役性と、全ての局所補正を含む厳密な Lefschetz / 明示公式一致、およびスペクトル行列式と \(\Lambda(s,\pi)\) の零点対応が示されれば、対応する表現について (R) が従う。自己共役作用素の存在だけでは不十分であり、明示公式との一致を欠けば RH は導けない。逆に (R) から構成的な作用素・流れ・束が存在するとは限らない。

## 8. 階層

\[
\begin{aligned}
\Xi_0&=\Omega\text{-RH}\;(=\Omega_4),\\
\Xi_1&=\Xi_0\land(M),\\
\Xi_2&=\Xi_1\land(ST),\\
\Xi_3&=\Xi_2\land(V),\\
\Xi_4&=\Xi_3\land(B),\\
\Xi_5&=\Xi_4\land(I^+),\\
\Xi_6&=\Xi_5\land(SC)=:\Xi\text{-RH},\\
\Xi_H&=\Xi_6\land(H).
\end{aligned}
\]

各階層の含意は定義上の連言による。H は任意枝であり、\(\Xi_H\) を満たさないことは \(\Xi\)-RH の否定を意味しない。

## 9. 含意（仮定の下の条件付き命題）

- **Q1（Hasse–Weil RH）:** \(\Xi_1\) と、対応する全局所大域整合が成立するなら、数体上のスムース射影多様体の \(H^i\) に対応する Hasse–Weil L 関数の非自明零点は \(\Re s=(i+1)/2\) 上にある。M1 の重み i の正規化により \(L(H^i,s)\) は \(L(s-i/2,\pi)\) に対応し、Ω-RH の R が中心線を与える。数体 \(K\) は \(\operatorname{Res}_{K/\mathbb Q}\) と誘導を用いて \(\mathbb Q\) 上へ移す。分岐素点・無限素点の局所因子は M3 に含める。Frobenius 多項式が半単純化で不変であることだけでは、一般の分岐局所 WD 因子の一致を保証しないため、悪い素点は M3 で独立に扱う。
- **Q2（Serre のアーベル多様体 Sato–Tate）:** \(\Xi_2\) に Tate 予想と Mumford–Tate 予想に相当する Galois モノドロミー群との同定を加えると、対応するアーベル多様体の Sato–Tate 等分布が従う。必要な代数的群・連結成分・コンパクト実形を指定し、任意のアーベル多様体に既知定理として拡張しない。
- **Q3（Lindelöf と universality）:** 継承する Ω-RH D4 の解析接続・関数等式・有限位数成長条件の下で、R と Phragmén–Lindelöf 原理から、全対象で Lindelöf 型の \(|L(\sigma+it,\pi)|\ll_{\pi,\epsilon}(1+|t|)^\epsilon\)（標準的な \(\sigma\ge1/2\) の領域）を導く。ここで解析的条件は Ω-RH D4 に含まれる条件として扱い、新たな予想として付加しない。V3 は別途、非消失ターゲットに対する結合一様近似を要求する。V1 の CLT だけから V3 を導出しない。
- **Q4（零点縦座標の超越性）:** \(\Xi_5\) から、全ての正の零点 occurrence の縦座標は超越数であり、異なる二つの縦座標の比は代数的数ではない。単純性は継承した Ω-RH D8 / I の帰結である。
- **Q5（素数競争の極限分布）:** 元の主張 \(\Xi_5\Rightarrow\) 全対象クラスの素数競争に対する Rubinstein–Sarnak 型の結合極限分布を維持する。これは本仕様の追加目標であり、既知定理とはしない。その証明では、Ω-RH D9 と I⁺ から各競争の明示公式、主項・正規化、誤差項の Besicovitch \(B^2\)-almost periodic 性（または同等の平均二乗制御）、極限位相の等分布、tie 境界の極限測度 0 を導出しなければならない。これらは \(\Xi_5\) に追加する公理ではなく、Q5 を証明するための未解決の証明義務である。
- **Q6（素数対数の代数的独立性）:** \(\Xi_6\) から \(\log 2,\log 3\) を含む素数対数の任意有限部分集合は \(\mathbb Q\) 上代数的独立である。これは Schanuel の仮定から来るログ部分と、零点集合 Y の新規代数的独立性を含む。Langlands の帰結ではない。

## 10. 定義監査・落とし穴

1. **対数微分の prime-power support:** X2 の \(-L'/L\) は \(p^r\) のみから寄与し、係数には \(\log p\) が付く。一般の全整数 m に任意係数を置かない。
2. **有限欠落素点:** \(\mathfrak S(\pi)\) を除いた Euler 積の \(m_\tau\) と、分岐素点を含む完全 L 関数の極位数を混同しない。
3. **結合 Sato–Tate:** 有限位数 twist などの決定論的関係がある場合、積 Haar と書かず結合 Tannaka 群を使う。
4. **Tannaka uniqueness:** dimension data の一意性は任意のコンパクト群で無条件とはしない。本予想の対象クラスでの再構成・一意性を ST に含める。
5. **Frobenius 規約:** 幾何的 Frobenius を採用した。算術的 Frobenius を使う外部データは逆元で統一する。
6. **純性と保型性:** Deligne の純性は Frobenius 固有値の絶対値を与えるが、M の完全な automorphy を証明しない。
7. **Selberg CLT の対数:** principal logarithm ではなく、zero-free path 上の連続枝を用いる。
8. **Universality の非消失:** V3 の \(f_i\) は K 上で零点を持たない。Ω₀ の零点なし領域と Hurwitz の定理に整合させる。さらに dyadic 下密度は標準的な [0,T] 下密度より強い要件である。
9. **モーメント規約:** 固定保型 L 関数の標準的な予想形は \(C(k,\pi)T(\log T)^{k^2}\) である。本仕様はさらに \(C(k,\pi)=n^{k^2}a_k(\pi)g(k)\) と固定する強い予想を採用する。次数因子を単なる解析的導手正規化と説明せず、degree n ごとに CFKRS 定数との整合を検証する。
10. **BBLM 定数:** ζ の有限高さ補正の式は
    \[
    \sqrt{N_{\rm eff}}=
    \frac{\log(E/2\pi)}{\sqrt{12\Lambda}},
    \qquad \Lambda=1.57314\ldots
    \]
    である。\(N_{\rm eff}\) そのものと平方根を取り違えない。これは有限サイズ random-matrix heuristic であり、一般 π の定理ではない。
11. **低次補正:** Ratios Conjecture / CFKRS の \(r_j^{(k)}\) や \(P_{k,\pi}\) を既知定理と扱わない。test-function class と uniformity を別途指定する。
12. **積 L 関数と GUE:** 異なる原始 L 関数の零点統計が積の L 関数の GUE 統計へ自動的に合成されるとはしない。原始反傾クラスに対する命題と isobaric product の命題を分ける。
13. **I⁺と単純性:** I⁺ は occurrence 単位の強い代数係数線形独立を要求する。Ω-RH D8 の重複度・単射性を維持し、集合へ潰して重複を隠さない。
14. **SCとI⁺:** SC は有限部分集合ごとの代数的独立性、I⁺ は代数係数線形独立性である。SC は I⁺ より強いが、Ω-RH D8 を削除しない。
15. **H の十分条件:** 自己共役性のみでは R を導けない。全ての局所補正を含む明示公式一致と零点・スペクトル対応が必要。
16. **数体の bad factor:** Q1 で良い素点の Frobenius 多項式の一致だけでは全 L 関数の一致にならない。M3 の完全局所一致を使う。
17. **記号の衝突:** 素数計数関数は \(\pi_{\rm prime}(x)\)、円周率は \(\pi_{\rm circ}\)、保型表現は \(\pi\) と書き分ける。

## 11. 既知結果と予想の境界（2026-12-07）

| 領域 | 確立した土台・部分結果 | Ξ-RH に残る要求 |
|---|---|---|
| GL(n) 標準 L 関数 | 多くのクラスで解析接続・関数等式・零点帯 | Ω-RH の全対象 R |
| Fontaine–Mazur / Langlands | 多数の幾何的表現・保型表現で部分的対応、既知の Galois 表現構成 | M の全域的な双方向対応と全局所一致 |
| Ramanujan | GL1、GL2 の既知例、一般次数の上界 | Ω-RH T の完全形 |
| Sato–Tate | 楕円曲線・特定 Shimura / automorphic families 等の広い定理 | 全 tempered π と全結合組の ST |
| Selberg CLT | ζ を含む既知例、GL1/GL2 等の部分結果・GRH 仮定下の拡張 | 全 GL(n) に対する V1/V2 |
| Universality | ζ、Dirichlet L、特定の twisted automorphic L の定理 | 全原始保型クラスの結合 V3 |
| モーメント | ζ の k=1,2 等の既知漸近、一般 L で上界・下界 | 全 π,k の V4 と低次多項式 B1 |
| GUE / Ratios | 制限付き相関公式、予想的な有限高さ補正 | 完全な点過程極限・全 test-function scope の B2 |
| Baker | 対数の代数係数線形独立の既知定理 | 零点縦座標を含む I⁺ |
| Schanuel | 未解決予想。仮定すると円周率・素数対数の代数的独立を含む強い帰結 | Y を含む SC |
| Hilbert–Pólya | 抽象的な作用素モデル・明示公式研究 | 素点・Satake・保型 L の全てに適合する構成 H |

**総括:** Ξ-RH は通常の RH に、Langlands / Fontaine–Mazur の完全形、一般 Sato–Tate、全値分布・モーメント、有限高さの低次補正、Baker を越える零点の代数的独立性、Schanuel 型の大域独立性を連言した研究体系である。「RH の何倍難しい」という測度は存在しないが、Xi6 は RH の解析的障壁だけでなく、独立の超越数論的障壁を含む。

## 12. 参考文献・一次資料への入口

この表は研究の入口であり、各定理の正確な仮定・証拠ラベルは [Ξ-RH 文献台帳](XI_RH_REFERENCES.md) を参照する。

- Deligne, *La conjecture de Weil I, II* — 有限体上のスムース射影多様体の純性。
- Fontaine–Mazur, *Geometric Galois representations* — 幾何的 Galois 表現と保型性の予想。
- Clozel — regular algebraic automorphic representations と Galois 表現の既知構成の枠組み。
- Serre, *Abelian l-adic representations and elliptic curves* — Sato–Tate / Galois monodromy の背景。
- Shin–Templier, *Sato–Tate theorem for families and low-lying zeros of automorphic L-functions* — 特定 automorphic families の定理。
- Selberg, *Contributions to the theory of the Riemann zeta-function* — CLT と平均値理論。
- Conrey–Farmer–Keating–Rubinstein–Snaith — モーメントの予想式。
- Conrey–Farmer–Zirnbauer — Ratios Conjecture の枠組み。
- Bogomolny–Bohigas–Leboeuf–Monastra, arXiv:math/0602270 — ζ 零点の有限サイズ補正 heuristic。
- Baker — 対数の線形独立定理。
- Schanuel — 指数関数の代数的独立に関する予想。
- Deninger / Connes — Hilbert–Pólya 型構成と明示公式の幾何的・スペクトル的解釈。


## 13. X5–X7 明示定義（元定義ラベルとの対応）

本節は本文第5節の V / B の解析的主張と、X1–X4 の局所データを明示的に結線する。ここで各定義を独立に再掲するのは、Ξ-RH の仕様ラベルを Ω-RH の X1–X4 と同じ粒度で追跡可能にするためであり、既出の予想を弱めるものではない。

### X5. モーメントの算術因子

\(k\in\mathbb N_{\ge1}\) とする。標準 L 関数の Dirichlet 展開
\[
L(s,\pi)^k=\sum_{m\ge1}D_{k,\pi}(m)m^{-s}
\quad(\Re s>1)
\]
によって \(D_{k,\pi}(m)\) を定義する。次に
\[
a_k(\pi)=\lim_{x\to\infty}
\prod_{p\le x}
\left[
(1-p^{-1})^{k^2}
\sum_{r\ge0}|D_{k,\pi}(p^r)|^2p^{-r}
\right]
\]
を算術因子とする。有限個の分岐素点での \(D_{k,\pi}(p^r)\) は完全 L 関数の局所因子に従って定義し、非分岐 Satake データだけから悪い素点の因子を補間しない。元案の主張どおり、(T) の下でこの正規化積が条件収束することを目標とする。ただし条件収束の証明・順序の独立性・有限欠落素点の扱いは別途検証し、極限の存在を定義だけで仮定済みとしない。Rankin–Selberg 型 \(L(s,\pi\times\widetilde\pi)\) の \(s=1\) における単純極との依存関係も明示する。

\[
g(k)=\prod_{j=0}^{k-1}\frac{j!}{(j+k)!}
=\frac{G(k+1)^2}{G(2k+1)}
\]
とする。ここで \(G\) は Barnes G 関数である。例えば \(g(1)=1\)、\(g(2)=1/12\)。Riemann zeta では \(a_2(\zeta)=6/\pi^2\) なので、\(a_2g(2)=1/(2\pi^2)\) となり、四次モーメントの既知主係数と一致する。

**接続:** X5 の \(a_k,g(k)\) は V4 の主係数を定める。一般の \(\pi,k\) に対して
\[
\frac1T\int_T^{2T}|L(1/2+it,\pi)|^{2k}\,dt
\sim a_k(\pi)g(k)(n\log T)^{k^2}
\]
を要求するが、これは本仕様では CONJECTURE であり、ζ の既知ケースを全保型 L 関数へ外挿しない。ここでの \(n^{k^2}\) は、標準形 \(C(k,\pi)(\log T)^{k^2}\) の定数を \(C(k,\pi)=n^{k^2}a_k(\pi)g(k)\) と固定する本仕様独自の追加予想であり、解析的導手の主項だけから自動的に出るとはみなさない。

### X6. 統計量・高さ窓・相関

\(T\ge3\) とし、\(t\) は \([T,2T]\) 上の一様乱数とする。値分布は \(\log L(1/2+it,\pi)\) の実部・虚部で測る。ここで対数は Euler 積の対数から解析接続した連続枝とし、principal logarithm の枝切断による人工的な不連続を持ち込まない。零点の高さに当たる測度零集合は統計量から除外する。

零点相関は Ω-RH D9 の点過程 \(X_{\pi,\Theta}\) の k 準位相関で測る。GUE の主項は
\[
W^{(k)}(x)=
\det\left[
\frac{\sin\pi(x_i-x_j)}{\pi(x_i-x_j)}
\right]_{i,j=1}^{k}.
\]
低次補正の \(r_j^{(k)}\) は B2 の Ratios Conjecture 予測として扱い、test-function class、Fourier support、誤差評価の一様性を明示する。Montgomery / Rudnick–Sarnak の制限された Fourier support の結果は、任意 test function に対する完全な点過程収束を意味しない。

**値分布の要求:** V1 は複素 Gaussian の実部・虚部をそれぞれ分散 \(\frac12\log\log T\) で正規化する。V2 は同じ t を共有する異なる原始クラスの独立極限を要求する。V3 は非消失ターゲット関数への結合 universality と dyadic interval [T,2T] の正下密度を要求する。V4 は X5 の算術因子と Barnes G 因子を含む全モーメントを要求する。V5 は極値の発見的予想であり PROVED としない。

**BBLM finite-size correction:** ζ の高い零点に対する有限サイズ補正で現れる有効標本数の式は
\[
\sqrt{N_{\rm eff}}=
\frac{\log(E/2\pi)}{\sqrt{12\Lambda}},
\qquad \Lambda=1.57314\ldots .
\]
この式は \(N_{\rm eff}\) ではなくその平方根を左辺に置く。これは ζ についての有限サイズ random-matrix heuristic であり、一般の \(\pi\) に対する定理や明示式として移植しない。一般 \(\pi\) の対応定数 \(\Lambda_\pi\) は導出済みと主張せず、未導出の研究課題として保持する。

### X7. 関数体の参照モデル

\(K=\mathbb F_q(C)\) を有限体 \(\mathbb F_q\) 上の滑らかな射影曲線 \(C\) の関数体とし、\(u=q^{-s}\) とする。関数体上の GL_n 保型表現の L 関数は \(u\) の有理関数（規約によっては Euler 因子を含む多項式）として扱う。Drinfeld および L. Lafforgue の関数体 Langlands 対応、ならびに Deligne の Weil 予想により、対応する既約 l 進表現・Frobenius 固有値の純性・関数体上の RH は数体版と異なり定理として得られる範囲がある。

この参照モデルでいう (R),(T),(L) は、関数体の対象クラス・局所正規化・対応する純性定理の仮定を固定した上での定理であり、数体上の全 automorphic representation に関する Ξ-RH の M/ST/SC を証明するものではない。関数体で成立する定理の正確な対象を、数体へ暗黙に移すことは禁止する。

Katz–Sarnak の \(q\to\infty\) 等分布は、指定された族・モノドロミー群・極限手続きの下での参照定理として位置付ける。数体側では、Sato–Tate 測度・モーメント定数・GUE 型統計の類似を比較するためのモデルであり、\(q\to\infty\) の結果そのものが数体の素数 \(p\to\infty\) の等分布を含意するとはしない。

**X7 の用途:** 数体側の予想である M / ST / V / B に対し、局所因子・重み・モノドロミー・等分布・ランダム行列統計の整合性を点検する参照モデルとして使用する。数体の未解決部分を「関数体で定理だから解決済み」と扱わない。
