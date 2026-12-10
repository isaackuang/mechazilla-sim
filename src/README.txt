Mechazilla 筷子夾火箭 · iPad App 版本
====================================

這個資料夾就是完整的網頁 App（PWA）。放到任何 HTTPS 網址上，
iPad 用 Safari 打開後選「加入主畫面」，就會變成全螢幕的 App。

資料夾內容
- index.html              模擬器本體
- manifest.webmanifest    App 名稱、圖示、全螢幕設定
- sw.js                   離線快取（第一次連網開啟後，之後沒網路也能玩）
- icons/                  主畫面圖示

上線方式（擇一）
A. Netlify Drop（最快，免裝任何東西）
   1. 在電腦打開 https://app.netlify.com/drop
   2. 把整個「mechazilla-ipad-app」資料夾拖進去
   3. 拿到 xxx.netlify.app 網址
   4. 註冊免費帳號並 claim 這個網站，否則約一小時後會被刪除

B. GitHub Pages（長期免費）
   1. 建立新的 repository，把資料夾裡的檔案全部上傳到根目錄
   2. Settings → Pages → Source 選 main 分支、/(root)
   3. 等一兩分鐘，網址是 https://帳號.github.io/repository名稱/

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
- 設定在 index.html 最上方的 window.MZ_ADS_CONFIG，預設 provider: 'none'，不會顯示任何廣告。
- 想先看廣告會插在哪：網址後面加 ?ads=mock，會出現假的廣告畫面（不連任何廣告商）。
- 正式開啟：provider 改成 'adsense-h5'，填入 adsenseClient（ca-pub-…），先用 test: true 測試，
  確認無誤再改成 false。開啟後如有歐洲／英國玩家，需在 AdSense 後台開啟同意視窗。
- 插入位置：
  1. 插頁廣告：只在兩次飛行之間（按「再飛一次／下一關／套用並重飛」時），
     每完成 interstitialEvery 次飛行最多一次，不會打斷正在進行的模擬。
  2. 獎勵廣告：rewardForFullAdvice: true 時，「顯示完整建議」改成看廣告解鎖；
     「給我一點提示」永遠免費。沒有廣告可播時直接解鎖，不懲罰玩家。
- Steam 版請永遠保持 'none'（Steam 禁止遊戲內廣告）。
