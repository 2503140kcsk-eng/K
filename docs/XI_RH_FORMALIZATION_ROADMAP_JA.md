# Ξ-RH 形式化・検証ロードマップ

**版:** 1.0.0（2026-12-07）  
**親仕様:** [Ω-RH 形式化ロードマップ](FORMALIZATION_ROADMAP_JA.md)  
**状態:** 計画文書。Ξ-RH の柱は未証明であり、Lean 宣言を追加する場合も Conjecture は Prop として保持する。

## 1. 形式化の原則

1. Ω-RH D1〜D9・既存 Lean 層をそのまま依存先として参照する。Ω-RH の既存抽象補題を実際の全保型表現へ適用済みとみなさない。
2. 各予想を Prop として定義し、証明のない axiom 宣言で定理を作らない。未解決命題は Conjecture / FORMALIZED_ASSUMPTION として隔離する。
3. 定義の型・量化・局所条件が確定してから Lean へ写す。特に Frobenius 規約、係数体、bad primes、Gamma factors、解析接続、収束位相を曖昧にしない。
4. 数値・CAS・SMT の出力は COMPUTED に留める。PSLQ や近似零点を厳密な代数関係・零点証明に昇格させない。
5. 既知の数学定理を使うときは、論文の定理番号・版・仮定・係数正規化を REFERENCES 台帳に記録する。
6. 主形式化は親プロジェクトが固定した Lean 4.36.0 / Mathlib v4.36.0 を継承する。バージョン更新は独立 PR にし、仕様 PR の中で暗黙に変更しない。

## 2. 推奨モジュール分割

| Lean モジュール案 | 役割 | 初期ターゲット |
|---|---|---|
| XiRH.Basic.InheritedOmega | Ω-RH の D1-D9 と既存の零点座標・重複度を参照 | Ω-RH D8 occurrence を潰さず継承 |
| XiRH.Local.Satake | 有限素点、分岐集合、Satake 多重集合、unramified Euler factor | 対数微分の prime-power support と log p 係数を証明 |
| XiRH.Local.WeilDeligne | WD 表現、惰性不変部分、モノドロミー核、Frobenius 規約 | 幾何 / 算術 Frobenius の逆元変換、局所因子の関手性 |
| XiRH.Motives.GeometricRep | 幾何的 ℓ進表現、de Rham 条件、純性、互換系の構造 | 条件を record に分割し、純性を automorphy と混同しない |
| XiRH.Motives.Reciprocity | M1/M2/M3 | 良い素点一致と全局所一致を別 Prop にする |
| XiRH.Tannaka.DimensionData | 不変ベクトル次元・テンソル圏・ファイバー関手 | dimension data を与える候補群の存在・一意性を別命題にする |
| XiRH.SatoTate.Single | G_pi、共役類空間、Haar 押し出し | 単独の分布の定義。等分布は Conjecture |
| XiRH.SatoTate.Joint | 結合群・有限位数 twist・joint Haar | 一般に積 Haar とならないことを finite example で確認 |
| XiRH.Analysis.LogBranch | Euler product からの連続対数枝、零点回避パス | principal log と analytic continuation branch の区別 |
| XiRH.Statistics.SelbergCLT | 複素ガウス、dyadic height、弱収束 | 正規化と確率測度の命題を定義し、V1 は予想 |
| XiRH.Statistics.Universality | compact set、connected complement、nonvanishing target、positive lower density | Hurwitz obstruction と V3 の対象クラス |
| XiRH.Moments.ArithmeticFactor | D_{k,pi}、a_k、Barnes G、bad-prime factors | 有限 Euler factor と局所積の定義 |
| XiRH.Moments.CFKRS | shifted moment、permutation sum、moment polynomial | 多項式構成を定義し、漸近式は Conjecture |
| XiRH.Statistics.RatiosCorrections | Ratios Conjecture の r_j^(k) | test-function topology / uniformity を型に含める |
| XiRH.Transcendence.BakerLayer | Qbar 線形独立性、零点 occurrence | 任意有限部分集合による I+ |
| XiRH.Transcendence.SchanuelLayer | Q 代数的独立性 | Schanuel 入力と Y 独立性を分割 |
| XiRH.Consequences.HasseWeil | M+R から Hasse–Weil 零点線 | 全局所一致 M3 を仮定として表示 |
| XiRH.Consequences.PrimeRaces | 明示公式、B² almost periodicity、Kronecker–Weyl | race ごとの解析的仮定を record に含める |
| XiRH.HilbertPolya.Interface | 流れ、束、ホロノミー、生成子、跡公式 | H を独立の任意枝として定義 |

最初から全 Langlands 圏や全モチーフ圏を実装しない。有限例・抽象 interface・条件付き帰結を先に作り、それらの interface を全対象が満たすという困難な橋渡しを別の命題として保持する。

## 3. 作業フェーズ

### Phase A — 親仕様との整合性固定

- Ω-RH D1〜D9 の版・コミットを固定し、Xi doc はそれを参照する。
- D8 の零点 occurrence、重複度、反傾同値類、Q-linear independence を維持する。
- 有限 Euler 因子 / 完備 L 関数 / 算術的導手 / 解析的導手を別構造にする。
- Frobenius は幾何的規約に統一し、外部ライブラリの算術規約を変換する adapter を定義する。

### Phase B — 局所・有限代数の厳密化

- X2 の対数微分係数を形式 Euler product から導出する。
- WD 局所因子 (ker N)^I と不分岐 Satake 多項式の接続を定義する。
- GAP の有限群・指標表で、有限 Artin 表現の有限例を作る。
- Sage / FLINT / SymPy / Wolfram で同一の局所多項式を独立計算する。
- Macaulay2 / Singular で有限表現環・不変式の例を計算する。

### Phase C — 幾何から保型へ／保型から幾何へ

- geometric、de Rham、unramified outside finite set、irreducibility を別フィールドにする。
- compatible system の Frobenius polynomial と WD local data の ℓ-independent 条件を別々に定義する。
- M1 はほとんど全ての素点での一致、M3 は全 bad primes と infinity の完全一致として形式化する。
- M2 は C-algebraic 仮定と係数体を明示し、部分定理を適用できる表現だけ個別に instantiation する。
- 一般形 M の証明を、既知の局所大域対応の特殊例から誤って一般化しない。

### Phase D — Tannaka と素点等分布

- まず有限群・既知の abelian variety 例で dimension data を計算する。
- dimension data から群を再構成する条件を明示し、テンソル圏とファイバー関手を記録する。
- 単独群 G_pi と結合群 G_{pi_1,...,pi_k} を別構造にする。
- pi tensor chi のグラフ部分群 toy model を作り、積 Haar を誤って代入する実装をテストで排除する。
- ST の prime equidistribution は有限計算で検証済みにしない。

### Phase E — 値分布・モーメント・有限高さ補正

- log L の branch を解析的に定義してから CLT の確率変数を作る。
- V3 は nonvanishing target、connected complement、dyadic lower density を仕様の型に含める。
- a_k は bad-prime factors と収束仮定を分離し、g(k) の厳密値を有限 k でテストする。
- V4 の \(n^{k^2}\) は標準形 \(C(k,\pi)(\log T)^{k^2}\) の定数を具体的に固定する追加予想として扱う。Euler 積で定義した \(a_k(\pi)\) と次数因子の整合を degree ごとに検証し、解析的導手の対数だけから自動的に導かれると仮定しない。
- B1/B2 は予想であり、CFKRS / Ratios Conjecture の形式レシピだけで theorem にしない。
- V5 / BBLM は heuristic 層に残す。

### Phase F — 超越数論層

- Set の単なる値集合ではなく occurrence-indexed type を用いる。
- I+ は任意有限部分集合に対する Qbar-linear independence として定義する。
- Baker の log-only 部分を既知定理の条件を照合して形式化可能範囲を調べる。
- Y を含む I+ は Conjecture のまま保持する。
- SC の pi / log-primes 部分は Schanuel からの条件付き帰結を有限集合ごとに記録する。
- Y の algebraic independence は別の Conjecture として保ち、Schanuel が自動的に与えると書かない。

### Phase G — 含意と構成枝

- Q1 は M3 の全局所因子を用いて証明の形を整える。良い素点の特性多項式だけで bad factor を省略しない。
- Q2 は Tate / Mumford–Tate 条件を明示する。
- Q3 は V1/V3 と解析的有界性を分離する。
- Q5 は各 race の明示公式・平均二乗誤差・tie 条件を record に含める。
- H は自己共役性だけで終わらせず、跡公式・スペクトル行列式・局所項の一致を要件にする。

## 4. ProofAudit と CI の必須ゲート

- lake build と明示的な各ライブラリ build を行う。
- sorry / admit / 許可されていない axiom を監査する。
- 重要な定理の #print axioms を監査し、未解決予想は定理依存の仮定として明示する。
- 条件付き定理の仮定を定理本文・モジュール名・文書で追跡可能にする。
- LeanDojo / ProveIt の提案をカーネル検証なしにコミットしない。
- Rocq / Isabelle / Metamath のクロスチェックは、同一命題・同一仮定・同一正規化を確認したときのみ「独立検証」と記録する。
- 外部定理は著者名だけで引用せず、論文名、版、定理番号、仮定、正規化、参照 URL を記録する。

## 5. 数値実験プロトコル

全実験で次を記録する。

- git commit / branch
- software name、version、commit / toolchain
- 入力・パラメータ・seed
- 精度、打ち切り、誤差評価
- 実験結果・再実行手順
- 証拠ラベル COMPUTED
- その計算では何を証明していないか

例: Satake angle の有限サンプル分布、結合群の有限例、L 関数の低い零点間隔、モーメント比、有限 k の a_k / g(k)、BBLM の sqrt(N_eff) を Sage / GAP / Wolfram で比較する。有限個の prime / zero / moment から無限極限を結論しない。

## 6. 直近の実装順

1. **先に文書:** Xi の定義・参考文献・ツール分担・本ロードマップを K に保存する（この PR）。
2. **次に局所基礎:** X2 の Euler factor と対数微分、X4 の WD 規約、finite group examples。
3. **次に表現論:** X3 の有限次元表現・invariant space・有限群の Tannaka data。
4. **次に確率・解析:** V1/V3 の測度論インターフェース、点過程・弱収束。
5. **最後に深い予想層:** M / ST / V4 / B / I+ / SC / H を Conjecture として型付けし、条件付き含意を監査する。

**禁止:** 形式化の作業単位が小さいことを理由に、未解決の柱を小さな定理に見せかけたり、全量化を有限例に置き換えたりしない。
