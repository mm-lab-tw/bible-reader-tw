# 聖經閱讀器

繁體中文聖經閱讀 App（Android）。
每節一列，深淺底色交替，易讀性較高。

目前版本：**v2.24**

## 版本

| 裝置 | 用法 | 連結 |
| --- | --- | --- |
| Android 手機／平板 | 下載 APK 安裝 | [Releases](https://github.com/mm-lab-tw/bible-reader-tw/releases) |
| iPad／iPhone | Safari 打開，加入主畫面 | [網頁版](https://mm-lab-tw.github.io/bible-reader-web/) |
| 電腦 | 瀏覽器直接開 | [網頁版](https://mm-lab-tw.github.io/bible-reader-web/) |

兩個版本功能一樣，書籤存在各自的裝置上，不會互通。

排版參考了《聖經 - 快速聖經》的一節一行帶狀列，
程式是自己重寫的，與原作者無關，也不是官方作品。

## 功能

- **每節一列**：大字、粗體，節號靠左（例如「1:1」）
- **段落標題**：顯示在該段第一節上面，找段落比較方便（標題來自新標點和合本，公有領域；不是每章都有）
- **多選複製／加書籤**：點選多節經文，下方出現複製、加書籤、清除；
  複製格式含出處（例如「撒母耳記上 5:3-4」加逐節經文）
- **書籤**：書籤列表可跳轉、單個刪除、多選刪除，刪除後可復原
- **快速跳章**：輸入「林前13」「詩篇23」「約3:16」
  「哥林多前書第十三章」等寫法直接跳到該章節，邊打邊有候選
- **日間／夜間模式**，字體大小可調（A−／A＋ 或雙指縮放）
- **左右滑動換章**，底部有「上一章／首頁／下一章」，
  點上面書卷名或章節會滑出清單直接選
- 章節會先抓下來存在手機裡，翻章不用等；讀過的章節沒網路也能看
- 每次打開先到首頁，方便查詢；字體大小和日夜模式會記住
- 章節最下面點版本號可以檢查有沒有新版
- **無廣告**、無登入、無追蹤

## 經文來源與授權

經文來自台灣**信望愛站**（FHL）的《FHL和合本》，透過其公開的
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

沒有設定簽章時會做出未簽章的 `build/bible-reader-unsigned.apk`。
要做出可安裝的簽章版，請自備 keystore，透過環境變數傳入
（不要把 keystore 或密碼放進 repo）：

```bash
export KEYSTORE=/path/to/your.keystore
export KEYSTORE_PASSWORD='你的 keystore 密碼'
export KEY_ALIAS=bible-reader   # 可選，預設 bible-reader
./build.sh
# 做出 build/bible-reader.apk
```

其他可選環境變數：`BUILD_TOOLS_VERSION`（預設 34.0.0）、
`ANDROID_PLATFORM`（預設 android-34）、`KEY_PASSWORD`
（預設與 `KEYSTORE_PASSWORD` 相同）。

App 的 icon 是 vector drawable（`res/drawable/ic_launcher_foreground.xml`），
repo 內不需要任何 PNG 圖檔即可編譯。

## 專案結構

- `AndroidManifest.xml` — App 設定（package `app.mm.biblereader`）
- `src/app/mm/biblereader/MainActivity.java` — WebView 外殼，負責抓經文、剪貼簿、震動
- `assets/index.html` — 閱讀畫面，程式都在這一個檔案裡
- `res/` — icon 和顏色設定
- `build.sh` — 編譯腳本

## 關於這個專案

本專案與 Muse 協作而成，起因於不習慣改版後的 App 介面，
也找不到其餘替代品，就做了一個自用。

## 授權

本專案程式碼以 **GNU General Public License v3.0**（GPL-3.0） 授權，
完整條文見 [LICENSE](LICENSE)。簡單說：你可以自由使用、修改、散布，
但修改後再散布的版本也必須以 GPL-3.0 開源。

經文文字本身的授權如上所述，依信望愛站《FHL和合本》的 GFDL 聲明，
不屬於本專案的 GPL 授權範圍。
