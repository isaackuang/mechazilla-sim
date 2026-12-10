Mechazilla 筷子夾火箭 · iPad App 版本
====================================

src/ 資料夾就是完整的網頁 App（PWA），只有它會被放上網站。放到任何 HTTPS 網址上，
iPad 用 Safari 打開後選「加入主畫面」，就會變成全螢幕的 App。

src/ 資料夾內容
- index.html              模擬器本體
- manifest.webmanifest    App 名稱、圖示、全螢幕設定
- sw.js                   離線快取（第一次連網開啟後，之後沒網路也能玩）
- icons/                  主畫面圖示

上線方式：自己的伺服器（Docker，前面用 Caddy 反向代理）
   架構：網路 → Caddy（HTTPS、自動憑證）→ Docker 容器（OpenResty 靜態站，預設 port 8090）
   1. 在專案根目錄執行：docker compose up -d --build
   2. Caddy 設定反向代理到容器的 port，例如：
        game.example.com {
            encode zstd gzip
            reverse_proxy 127.0.0.1:8090
        }
   3. 更新版本：git pull 後再跑一次 docker compose up -d --build。

加到 iPad 主畫面
   1. 用 Safari 打開上面的網址（一定要 Safari）
   2. 點分享按鈕 → 「加入主畫面」
   3. 主畫面就會出現「筷子夾火箭」圖示，點開就是全螢幕 App

注意
- 直接把 index.html 用 AirDrop / 檔案 App 打開無法變成 App，
  iPad 只允許網址加入主畫面，且離線功能需要 HTTPS。
- 第一次打開要連網（會下載 Three.js 並存起來），之後可離線使用。
- 更新版本時，重新上傳檔案即可；App 下次連網開啟會自動拿到新版。

廣告接口（目前關閉）
- 設定在 src/index.html 最上方的 window.MZ_ADS_CONFIG，預設 provider: 'none'，不會顯示任何廣告。
- 測試廣告（不連任何廣告商）：網址後面加 ?ads=mock
  · 左下角會出現「📺 廣告測試」面板：可直接按「插頁廣告」「獎勵廣告」立刻看到假廣告，
    也會顯示「再重飛幾次後出現插頁廣告」。
  · 會記在瀏覽器裡（從主畫面開 App 也有效），要關掉按面板的「關閉」或網址加 ?ads=off。
- 廣告出現時機：
  1. 插頁廣告：每重飛 3 次（interstitialEvery），在下一次起飛前播一則。
     起飛的入口都算：開始模擬／Space、再飛一次、重試、下一關、套用並重飛、失控震盪測試。
     不會打斷正在進行的飛行。
  2. 獎勵廣告：取得建議數值時（rewardForSuggest: true）——
     「載入建議調參」（側邊欄與失敗畫面）、「顯示完整建議（含數值）」。
     「給我一點提示」永遠免費。沒有廣告可播時直接給，不懲罰玩家；
     剛看完獎勵廣告會重新計算插頁次數，不會連播兩則。
- 正式開啟：provider 改成 'adsense-h5'，填入 adsenseClient（ca-pub-…），先用 test: true 測試，
  確認無誤再改成 false。
  · AdSense 會要求網站根目錄有 ads.txt：把 Google 給的內容存成 src/ads.txt 再重新 build 即可。
  · Google 自己也有頻率限制（已設成最短的 30 秒），所以「第 3 次重飛」偶爾會被 Google 略過不播，這是正常的。
  · 如有歐洲／英國玩家，需在 AdSense 後台開啟同意視窗。
- Steam 版請永遠保持 'none'（Steam 禁止遊戲內廣告）。
