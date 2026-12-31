# 茶、易經 / Tea Hexagram

An interactive Flutter e-textbook that maps teas to the 64 hexagrams.

互動式 Flutter 電子教材，將茶品對應到六十四卦。

## Demo

- [TeaHexagram](https://connectionouob.github.io/TeaHexagram/)
- [茶、易經](https://connectionouob.github.io/茶、易經/)

## Features / 功能

- Pan and zoom the hexagram chart, then open a tea card  
  可平移與縮放卦圖，再開啟茶品卡片
- Speech playback, pause, and text toggle  
  語音解說、暫停與文字顯示切換
- Light and dark themes that follow the system setting  
  淺色與深色主題會跟隨系統設定

## Download / 下載

```bash
git clone https://github.com/ConnectionOuOb/TeaHexagram.git
cd TeaHexagram
```

## Build / 建置

### English link

```bash
flutter pub get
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
