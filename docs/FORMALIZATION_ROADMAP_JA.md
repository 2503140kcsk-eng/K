# Ω-RH 形式化・証明監査ロードマップ

**目的:** Ω-RH の定義・含意・有限例を機械検証可能な単位へ分割する。本書は研究計画であり、いずれかの柱の証明が完成したという主張ではない。

## 1. 形式化規則

1. 定義と予想を分離する。R/T/I/S を structure のフィールドに隠してから、その条件付きの帰結を証明したように見せない。
2. 未解決主張は conjecture / Prop として明示し、証明済み theorem と混同しない。
3. PROVED とする結果に sorry、admit、未承認 axiom を使わない。
4. AI theorem prover は補題・tactic 候補を提案するだけとし、最終判定は Lean 等の信頼カーネルに委ねる。
5. 弱い関手性と ramified/archimedean place での強い局所互換性を分離する。
6. 有限計算・数値実験は COMPUTED と記録し、解析接続や RH の証明へ昇格させない。

## 2. Lean 4 / Mathlib のモジュール案

| Module | 役割 | 最初の検査目標 |
|---|---|---|
| OmegaRH.Basic.CompletedLFunction | 完備 L 関数、導手、関数等式の抽象 interface | 導手を完備化に含める規約と外に置く規約の変換 |
| OmegaRH.Basic.NormTwist | ノルム・ツイストと中心指標正規化 | 指数消去と D2 の符号 |
| OmegaRH.Basic.ZeroSymmetry | 零点多重集合・双対・共役 | 二種類の双対零点写像 |
| OmegaRH.Selberg.Class | Selberg 公理、次数、原始元 | 正規化と積分解の定義 |
| OmegaRH.Langlands.WeakTransfer | 非分岐 Satake 一致と isobaric 分解 | 弱移送から強局所一致を誤導出しない型 |
| OmegaRH.Ramanujan.Tempered | 有限・無限素点の temperedness | Satake パラメータ絶対値1の帰結 |
| OmegaRH.Zeros.GrandSimplicity | 反傾 quotient と occurrence-indexed 零点 | 重複度保持と大域的 Q 線形独立 |
| OmegaRH.Statistics.PointMeasure | 局所有限点測度と vague topology | 正規化点測度の定義 |
| OmegaRH.Statistics.SineKernel | sine-kernel determinantal process | 核と相関関数の定義。完全収束は予想のまま |
| OmegaRH.Statistics.JointIndependence | 共通高さでの同時収束 | S2 の共有乱数高さと積測度 |
| OmegaRH.Families.OneLevelDensity | admissible family、weight、導手、対称性型 | S3 の族量化の固定 |
| OmegaRH.Consequences.HeckeERH | L1+R から Hecke GRH | 欠落局所因子の零点非発生条件 |
| OmegaRH.Consequences.PrimeRaces | explicit formula、B2 almost periodicity、Kronecker–Weyl | P4 の追加解析仮定 |

最初から Langlands 圏全体を実装しない。抽象 interface と既知の GL1・GL2 特別場合を先に整え、その interface を実際の保型表現が満たすことを証明する。抽象 interface 上の定理だけでは Ω-RH の証明と呼ばない。

## 3. 作業順序

### Phase A — 定義監査
- D2：中心指標の正規化と twist sign。
- D3/D4：完備化・算術的導手・関数等式の規約。
- D5：双対・共役・関数等式による零点対称性と零点帯。
- D8：零点 occurrence と重複度。
- D9：局所密度と算術的導手／解析的導手の分離。

### Phase B — 既知基礎の形式化
- Gamma 関数、複素解析、零点の写像。
- Mathlib の Riemann zeta / Dirichlet L-series の実在する定義・定理をソースで確認して再利用。
- GL1 の具体的な完備 L 関数を形式化。
- GAP の有限群計算を Lean/MathComp で独立検証する。

### Phase C — 条件付き含意
- P2 の Artin 因子分解を有限群表現論のレベルで形式化し、L2 の全局所一致を仮定として明示。
- P3 は弱移送と欠落した有限局所因子の管理を分離する。
- ソースの temperedness、移送先の temperedness、isobaric 実シフトを別命題にする。

### Phase D — 最も強い予想層
- I は大域的零点 occurrence 全体の任意有限部分集合に対する Q 線形独立性。
- S1 は相関公式ではなく点過程の vague convergence。
- S2 は一つの共通ランダム高さを用いた有限 k 同時収束。
- S3 は admissible family・weight・対称性型・test-function class の量化を固定する。
- いずれも完全な証明が完成するまで conjecture と記録する。

## 4. 計算実験プロトコル

| ツール | 実験担当 | 限界 |
|---|---|---|
| GAP | 有限 Galois 群、指標表、置換表現、Artin 因子 | 有限例は強 Artin の一般証明ではない |
| SageMath | 小レベル保型形式、指標、数値零点、統計 | 数値結果は零点位置の厳密証明ではない |
| FLINT | 多倍長整数・多項式・数論計算 | 数値近似は解析的議論の代替ではない |
| SymPy / Wolfram | twist sign、Gamma 因子、有限 Euler 因子の式検算 | 記号簡約は解析接続の証明ではない |
| Macaulay2 / Singular | 多項式イデアル、Gröbner 基底、有限代数関係 | 有限代数は無限 L 関数の証明ではない |
| cvc5 | 有限代数・整数・有理数制約と反例候補探索 | SMT で RH や解析的極限定理を証明したとしない |
| Deepnote | 再現可能 notebook | 無料 quota の範囲内に限り、結果は COMPUTED とする |

入力、ソフトウェア版、seed、精度、誤差境界、出力を保存する。数値近似を厳密な零点と同一視しない。

## 5. CI / ProofAudit ゲート

最初の CI は Markdown リンク、文書構造、再現可能な metadata を検査する。Lean package を導入する時点で Lean toolchain と Mathlib revision を同時に固定する。未確認 version を推測して pin しない。

形式証明の必須ゲート:
- clean build。
- sorry / admit / 未承認 axiom の監査。
- 主要 theorem の axiom report を保存。
- tactic 提案と kernel proof term を分離。
- 可能な有限群補題は Rocq/MathComp または Isabelle でも再形式化。
- 外部 theorem は仮定・正規化・数体・局所条件・version を記録。

## 6. 現在の状態

- [x] K リポジトリ初期状態と default branch を確認。
- [x] D2 符号、D6 正規化、D7 弱移送と強局所一致、D8 重複度、D9 密度、S1–S3 の量化を含む定義草案を作成。
- [x] 公開 Star 済みリポジトリと接続プラグインの担当表を作成。
- [x] Lean 4.36.0 / Mathlib v4.36.0（commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`）を固定し、Mathlib の推移依存を含む `lake-manifest.json` を追加。
- [x] D2 の中心指標指数の打消し・一意性、正実数上の中心指標の自明化、および複素変数の垂直シフト逆変換を Lean で形式化。
- [x] D5 の零点集合対称性を抽象関数等式・共役関係から導出し、一般の非零解析因子に対する消滅次数保存を形式化。
- [x] 共役側の消滅次数も、反復導関数の共役関係から有限次数・解析性の仮定下で保存されることを形式化（`analyticOrderAt_conjugation_finite`）。
- [x] D5 の座標写像 `s(z)=1/2+i z` が消滅次数を保つことを示し、縦座標での関数等式 `z ↦ -z` と共役・双対 `z ↦ -star z` の重複度保存定理を形式化。
- [x] 上記の縦座標版6定理を `AxiomAudit.lean` に追加し、`#print axioms` の対象に含める。run `46916288332` で全CI工程成功を確認。新規定理の依存公理は `[propext, Classical.choice, Quot.sound]` のみ。
- [x] D4 の導手・root number 因子を指数表示した場合の非零性、零点反射、消滅次数保存を形式化。
- [ ] GL1 の完備 L 関数を具体化。
- [ ] 明示仮定付き P2/P3 を形式化。
- [ ] I/S1/S2/S3 の theorem blueprint を作成。
- [x] Lean CI と `sorry` / `admit` ソース監査を導入。
- [x] D2/D5 の基礎・零点・重複度定理に `#print axioms` を実行する監査ターゲットを追加。監査済み定理の依存公理は `[propext, Classical.choice, Quot.sound]` のみ。
- [x] Mathlib manifest 追加後、およびD5縦座標補題の追加後の GitHub Actions CI を実行し、Lean build・明示的ライブラリ build・sorry/admit 監査・axiom report の全工程成功を確認。

**Lean で形式証明したのは D2 の正規化代数、および抽象関数に対する D4/D5 の零点反射・共役対称性・重複度保存である。D5 の縦座標 `s(z)=1/2+i z` へ引き戻した重複度保存も定理化した。共役側は解析性と有限消滅次数、関数等式側は非零解析因子などの仮定付きである。実際の保型表現・保型 L 関数への接続、各仮定の一様な証明、零点帯の非消滅、および R/L/T/I/S は未形式化・未証明。**
