# mq5

## 程式結構

### OnInit()

觸發時機：緊接在 OnDeinit 之後，自動呼叫，或是初次啟動時。

### OnDeinit()

觸發時機：在以下時機會觸發OnDeinit

1. 重新編譯 EA

2. 套用圖表模板、切換帳號、關閉再打開圖表

3. 使用者在圖表屬性改了 input 參數後按「OK」

### OnTick()

觸發時機：在以下時機會觸發 `OnTick()`

1. 初始化完成後

2. 每收到一筆新的報價 (Tick) 就呼叫一次。

## Life cycle

1. 第一次掛載／啟動

OnInit() → OnTick() → OnTick() → …

2. 重新載入

OnDeinit(reason) → OnInit()  → OnTick() → OnTick() → …

> 修改／重載＝先清理（`OnDeinit`）→ 再啟動（`OnInit`）→ 然後繼續處理行情（`OnTick`）