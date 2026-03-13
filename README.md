# kev-agda

基於 [kev-agda.md](kev-agda.md) 的 Agda 可執行／可驗證專案。內含自然數定義、加法與 `1 + 1 ≡ 2` 的證明。

## 需求

- macOS（建議）
- [Homebrew](https://brew.sh/)
- [GHCup](https://www.haskell.org/ghcup/)（GHC + Cabal）
- Agda（經由 Cabal 安裝）

## 安裝步驟（MacBook）

### 1. 安裝 Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. 安裝 Haskell Toolchain (GHCup)

```bash
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh
```

安裝時建議全部選 Yes（包含 Haskell Language Server）。完成後重啟終端或執行：

```bash
source ~/.zshrc   # 若使用 zsh
# 或
source ~/.bashrc  # 若使用 bash
```

### 3. 使用 Cabal 安裝 Agda

```bash
cabal update
cabal install Agda
```

安裝時間約 10–20 分鐘。確認：

```bash
agda --version
```

若顯示版本號（例如 2.6.x）即表示成功。

### 4. 確保 PATH 包含 Cabal 二進位

若找不到 `agda`，將 `~/.cabal/bin` 加入 PATH，例如在 `~/.zshrc` 加入：

```bash
export PATH="$HOME/.cabal/bin:$PATH"
```

## 如何執行／驗證

### 方式一：命令列型別檢查（推薦）

在專案根目錄執行：

```bash
agda Test.agda
```

無輸出即表示型別檢查通過，`Test.agda` 可正常編譯。

或使用 Makefile：

```bash
make check
# 或
make
```

### 方式二：編輯器互動模式（VS Code）

1. 在 VS Code 安裝擴充功能 **agda-mode**。
2. 開啟 `Test.agda`。
3. 載入檔案：`Ctrl+C` 然後 `Ctrl+L`（Windows/Linux）或 `Cmd+C` 然後 `Cmd+L`（macOS）。
4. 若無錯誤且出現語法高亮，表示環境與檔案皆正常。

### Unicode 輸入（編輯器內）

| 輸入   | 符號 |
|--------|------|
| `\bn`  | ℕ    |
| `\to` 或 `\->` | → |
| `\==`  | ≡    |

## 專案結構

```
kev-agda/
├── Base.agda           # 共用：ℕ、≡（其他模組 import）
├── Test.agda          # 自然數、加法與 1+1=2 證明
├── VecExample.agda    # 依賴型別：Vec、Fin、safe lookup
├── Connectives.agda   # 命題邏輯：∧、∨（Curry-Howard）
├── EqualityProofs.agda # 加法結合律、交換律證明
├── Makefile           # 一次型別檢查全部
├── README.md          # 本說明
└── kev-agda.md        # 原始安裝與範例筆記
```

---

## 逐步執行每個範例（Step-by-step）

以下在**專案根目錄** `kev-agda/` 下操作，且需已安裝 Agda（`agda --version` 可用）。

### 步驟 0：確認環境

```bash
cd /path/to/kev-agda
agda --version
```

應顯示 Agda 版本（例如 2.6.4）。

### 步驟 1：檢查基礎模組 Base

```bash
agda Base.agda
```

- **預期**：無輸出，代表型別檢查通過。
- **說明**：定義自然數 ℕ，供後續模組使用。

### 步驟 2：檢查 Test（加法與 1+1=2）

```bash
agda Test.agda
```

- **預期**：無輸出。
- **說明**：使用 Base 的 ℕ，定義 `_+_` 並證明 `(suc zero) + (suc zero) ≡ suc (suc zero)`。

### 步驟 3：檢查 VecExample（Vec、Fin、lookup）

```bash
agda VecExample.agda
```

- **預期**：無輸出。
- **說明**：長度索引向量 `Vec A n`、有界索引 `Fin n`、總體安全函數 `lookup`。

### 步驟 4：檢查 Connectives（命題邏輯）

```bash
agda Connectives.agda
```

- **預期**：無輸出。
- **說明**：`_∧_`（且）、`_∨_`（或）、以及範例證明 `A ∧ B → A`。

### 步驟 5：檢查 EqualityProofs（加法性質）

```bash
agda EqualityProofs.agda
```

- **預期**：無輸出。
- **說明**：證明加法結合律 `(a + b) + c ≡ a + (b + c)` 與交換律 `a + b ≡ b + a`。

### 步驟 6：一次檢查全部（推薦）

```bash
make check
# 或
make
```

會依序檢查 Base → Test → VecExample → Connectives → EqualityProofs。全部通過則無輸出。

### 在編輯器內「執行」（互動式）

1. 用 VS Code 開啟對應的 `.agda` 檔（例如 `EqualityProofs.agda`）。
2. **載入**：`Ctrl+C` 然後 `Ctrl+L`（Windows/Linux）或 `Cmd+C` 然後 `Cmd+L`（macOS）。
3. 若無錯誤，會顯示語法高亮並完成型別檢查；可在 hole 裡用 `Ctrl+C Ctrl+,` 等指令與 Agda 互動。

### 清理編譯產物

```bash
make clean
```

會刪除產生的 `*.agdai` 檔。

## 標準函式庫（選用）

本專案中的 `Test.agda` **不依賴** Agda 標準庫即可通過型別檢查。若日後要使用標準庫（如 `Data.Nat`、`Relation.Binary`）：

1. 從 [agda-stdlib](https://github.com/agda/agda-stdlib) 下載並解壓到例如 `~/agda-stdlib`。
2. 在 `~/.agda/libraries` 加入：`/path/to/your/agda-stdlib/standard-library.agda-lib`
3. 在 `~/.agda/defaults` 加入一行：`standard-library`

## 常見問題

- **找不到 agda**：確認 `~/.cabal/bin` 已在 PATH 中。
- **Apple Silicon (M1/M2/M3) 編譯錯誤**：建議使用 GHC 9.2 以上。
