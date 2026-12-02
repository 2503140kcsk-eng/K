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
- GitHub Actions に Lean build、unfinished-proof scan、`#print axioms` を追加。最新版の GitHub Actions CI で Lean build、明示 build、unfinished-proof scan、axiom report が成功。
- Ω-RH の R/L/T/I/S はいずれも証明済みではありません。

作業は feat/omega-rh-spec-v1 ブランチ上で進めています。現在はレビュー用のドラフトであり、main には未統合です。
