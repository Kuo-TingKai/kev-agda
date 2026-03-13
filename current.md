# kev-agda 進度清單

## 已完成 (Solved)

- [x] 依 kev-agda.md 建立可型別檢查的 Agda 專案
- [x] 新增 Base.agda（ℕ、≡ 並 public 匯出）
- [x] 新增 Test.agda（加法、1+1≡2 證明）
- [x] 新增 VecExample.agda（Vec、Fin、safe lookup）
- [x] 新增 Connectives.agda（∧、∨、命題邏輯）
- [x] 新增 EqualityProofs.agda（加法結合律、交換律）
- [x] 修復 Test 中 `≡` 不在 scope：Base 改為 `open import Agda.Builtin.Equality public`
- [x] 修復 +-comm 證明：改用 `sym (+-suc b a)` 使等式方向正確
- [x] README 撰寫安裝與逐步執行說明
- [x] Makefile 可一次檢查全部模組（make check）

## 已知問題 (Issues)

- 無（目前 `make check` 全部通過）

## 待辦 (Todos)

- [ ] 可選：安裝並設定 Agda 標準庫後，改寫部分範例使用 stdlib
- [ ] 可選：新增 STLC 或更多進階範例
