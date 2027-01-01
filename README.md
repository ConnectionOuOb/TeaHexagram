# 茶、易經 / Tea Hexagram

An interactive Flutter e-textbook that maps teas to the 64 hexagrams of the I Ching square (易方陣).

互動式 Flutter 電子教材，將茶品對應到易方陣的六十四卦。

## Demo

- [TeaHexagram](https://connectionouob.github.io/TeaHexagram/)
- [茶、易經](https://connectionouob.github.io/茶、易經/)

## Features / 功能

- Pan and zoom the hexagram chart, then open a tea card  
  可平移與縮放卦圖，再開啟茶品卡片
- Keyboard zoom, pan, and reset (`+` / `-` / `0`, arrow keys)  
  可用鍵盤縮放、平移與重設檢視（`+` / `-` / `0`、方向鍵）
- Speech playback, pause, reset, and text toggle  
  語音解說、暫停、重置與文字顯示切換
- Light and dark themes that follow the system setting  
  淺色與深色主題會跟隨系統設定
- Traditional Chinese interface and catalog text  
  介面與卦茶資料使用繁體中文

## Chart mapping / 卦序

The chart is an 8×8 square. Rows follow the lower trigram and columns follow the upper trigram, both in the order 乾、兌、離、震、巽、坎、艮、坤. Each cell opens the tea paired with that hexagram.

卦圖為八乘八易方陣。列依下卦、欄依上卦排列，順序皆為乾、兌、離、震、巽、坎、艮、坤。點選格子即可開啟對應茶品。

## Download / 下載

```bash
git clone https://github.com/ConnectionOuOb/TeaHexagram.git
cd TeaHexagram
```

## Build / 建置

### English link

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build web --base-href "/TeaHexagram/"
```

### Chinese link

```bash
flutter build web --base-href "/茶、易經/"
```

The production branch is `main`. The preview branch is `dev`.

正式環境分支為 `main`，預覽分支為 `dev`。

## License / 授權

This repository currently has no LICENSE file. All rights reserved unless a license is added later.

本儲存庫目前沒有 LICENSE 檔。在另行加入授權之前，保留所有權利。
