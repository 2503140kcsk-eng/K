# Ω-RH — 普遍零点剛性予想

> 零点はすべて一本の直線上にあり、関数等式と積構造が強制する関係を除けば、互いに最大限 generic である。

このリポジトリは Ω-RH の**定義・研究体制・形式化計画・文献証拠台帳**を集約する正本です。未解決予想を証明済みと主張しません。

## 正式仕様・研究文書

- [Ω-RH 厳密仕様 v1.0.2（日本語・改訂版）](docs/OMEGA_RH_SPEC_JA.md)
- [Ω-RH 厳密仕様（初期草案）](docs/OMEGA_RH_SPEC.md)
- [Star 済みリポジトリ・プラグイン分担表（日本語）](docs/RESEARCH_AND_TOOL_ROLES_JA.md)
- [詳細版分担表（日本語）](docs/RESEARCH_AND_TOOL_ROLES.md)
- [形式化・ProofAudit ロードマップ（日本語）](docs/FORMALIZATION_ROADMAP_JA.md)
- [Formalization and proof-audit roadmap (English)](docs/FORMALIZATION_ROADMAP.md)
- [文献・証拠区分レジストリ](docs/REFERENCES.md)

## 階層

\[
\Omega_0=(R),\quad
\Omega_1=\Omega_0\land(L),\quad
\Omega_2=\Omega_1\land(T),\quad
\Omega_3=\Omega_2\land(I),\quad
\Omega_4=\Omega_3\land(S)=\Omega\text{-RH}.
\]

難易度を下げるための柱の削除は行いません。定義上の符号・極・局所因子・量化範囲だけを厳密化します。

## 状態

- Ω-RH の定義・研究分担・文献台帳・形式化ロードマップを作成済み。
- Lean 4.36.0 / Mathlib v4.36.0 と依存 manifest を pin 済み。
- D2 の指数打消し・一意性、正実数上の中心指標の自明化、垂直シフトの逆変換を Lean で形式化。
- D4/D5 の抽象関数等式から、零点反射・共役対称性・解析的消滅次数の保存を形式化。一般の非零解析因子および conductor/root-number 因子を扱う。
- D5 の縦座標 `s(z)=1/2+i z` への引き戻しが解析的重複度を保つことを形式化し、関数等式による `z ↦ -z`、共役・双対による `z ↦ -star z` の重複度保存定理を追加。
- 共役側の重複度保存は Mathlib の共役反射導関数公式と反復導関数に基づく。解析性と有限消滅次数などの仮定を定理の前提に明記。
- `AxiomAudit.lean` は D2/D4/D5 の抽象版と縦座標版の主要補題を `#print axioms` の監査対象に含める。D5 の縦座標版を含む CI run `46916288332` は Lean build・明示的 library build・未完成証明監査・公理監査の全工程成功。監査対象の依存公理は標準基礎公理 `[propext, Classical.choice, Quot.sound]` のみ。
- Ω-RH の R/L/T/I/S はいずれも証明済みではありません。

形式化は抽象関数への条件付き補題であり、実際の保型表現・保型 L 関数のインスタンス化、各点での解析性・有限消滅次数、零点帯、R/L/T/I/S の証明は未完了です。作業は feat/omega-rh-spec-v1 ブランチ上のレビュー用ドラフトであり、main には未統合です。
