# 聖經閱讀器

繁體中文聖經閱讀 App（Android）。每一節經文自己一列，
列與列之間用深淺底色交替（帶狀列），讀的時候比較不會跳行。

目前版本：**v2.1**

本專案的介面靈感來自《聖經 - 快速聖經》的一節一行帶狀列排版，
程式碼為獨立重新實作，與原作者無關，亦非其官方作品。

## 功能

- **一節一行帶狀列**：大字、粗體、無襯線字體，節號以「章:節」靠左標示
- **多選複製／加書籤**：點選多節經文，下方出現複製、加書籤、清除；
  複製格式含出處（例如「撒母耳記上 5:3-4」加逐節經文）
- **書籤**：書籤列表可跳轉、單個刪除、多選刪除，刪除後可復原
- **快速跳章**：輸入「林前13」「詩篇23」「約3:16」
  「哥林多前書第十三章」等寫法直接跳到該章節，邊打邊有候選
- **日間／夜間模式**，字體大小可調（A−／A＋ 或雙指縮放）
- **左右滑動換章**，底部「上一章／選擇章篇／下一章」導覽
- 章節會預先抓取並快取在本機，翻章不跳動；讀過的章節可離線閱讀
- 記住上次閱讀位置與偏好設定
- **無廣告**、無登入、無追蹤

## 經文來源與授權

經文來自台灣**信望愛站（FHL）**的《FHL和合本》，透過其公開的
Bible API 一章一章抓（`version=unv`，繁體中文，不含 Strong 編號），
App 內有標示出處。

《FHL和合本》由志工依 1919 年《和合本》打字、校對而成，
其版權聲明採用 **GNU Free Documentation License 1.1 或更新版本**
（GFDL），允許自由使用與分享。本專案只使用和合本（unv），
不使用信望愛站上其他僅授權該站使用的譯本（例如和合本修訂版、
現代中文譯本）。程式不會一次下載整本聖經，只抓你正在看的那一章，
和前後相鄰的幾章先存起來，翻章的時候不用等。

## 編譯方式

不需要 Gradle，只需要 JDK 與 Android SDK build-tools（aapt2、d8、
zipalign、apksigner）。

```bash
export ANDROID_SDK_ROOT=/path/to/android-sdk
# 可選：export JAVA_HOME=/path/to/jdk
./build.sh
```

沒有設定簽章時會產出未簽章的 `build/bible-reader-unsigned.apk`。
要產出可安裝的簽章版，請自備 keystore，透過環境變數傳入
（不要把 keystore 或密碼放進 repo）：

```bash
export KEYSTORE=/path/to/your.keystore
export KEYSTORE_PASSWORD='你的 keystore 密碼'
export KEY_ALIAS=bible-reader   # 可選，預設 bible-reader
./build.sh
# 產出 build/bible-reader.apk
```

其他可選環境變數：`BUILD_TOOLS_VERSION`（預設 34.0.0）、
`ANDROID_PLATFORM`（預設 android-34）、`KEY_PASSWORD`
（預設與 `KEYSTORE_PASSWORD` 相同）。

App 的 icon 是 vector drawable（`res/drawable/ic_launcher_foreground.xml`），
repo 內不需要任何 PNG 圖檔即可編譯。

## 專案結構

- `AndroidManifest.xml` — App 設定（package `app.mm.biblereader`）
- `src/app/mm/biblereader/MainActivity.java` — WebView 外殼與原生橋接
  （經文抓取、剪貼簿、震動）
- `assets/index.html` — 閱讀介面與全部前端邏輯
- `res/` — icon 與顏色資源
- `build.sh` — 編譯腳本

## 關於這個專案

這個 App 是 Chiu 和 AI 助手 MM（Muse）一起做的：Chiu 負責想清楚要什麼、
好不好用，MM 負責寫程式。起因只是 Chiu 原本在用的聖經 App 改版後
版面變得不好讀，找不到合適的替代品，就自己做了一個。

## 授權

本專案程式碼以 **GNU General Public License v3.0（GPL-3.0）** 授權，
完整條文見 [LICENSE](LICENSE)。簡單說：你可以自由使用、修改、散布，
但修改後再散布的版本也必須以 GPL-3.0 開源。

經文文字本身的授權如上所述，依信望愛站《FHL和合本》的 GFDL 聲明，
不屬於本專案的 GPL 授權範圍。
