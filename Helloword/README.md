# Helloword

SymbolInfoDouble

取得商品（Symbol）相關的浮點數型態資訊

EX:

1. 當前 Bid / Ask 價格
2. 點值（Point size）
3. 合約大小（Contract size）
4. 最小報價單位（Tick size）
5. 市場交易狀態

## SymbolInfoDouble

double SymbolInfoDouble(symbol, property, &value);

| 參數      | 說明               | 型態                     |
| -------- | ------------------ | ------------------------ |
| symbol   | 標的，EX: EURUSD    | string                  |
| property | 要取得的屬性        | ENUM_SYMBOL_INFO_DOUBLE |
| &value   | 儲存結果的變數，選填 | double                  |

### ENUM_SYMBOL_INFO_DOUBLE

| 值                      |
| ----------------------- | ------------------------------- |
| SYMBOL_BID              | 當前 Bid 價格                   |
| SYMBOL_ASK              | 當前 Ask 價格                   |
| SYMBOL_LAST             | 最後成交價（通常用於股票）        |
| SYMBOL_POINT            | 每點的價值（幣種單位）            |
| SYMBOL_TRADE_TICK_SIZE  | 最小跳動點                       |
| SYMBOL_TRADE_TICK_VALUE | 每個最小跳動點的價值（Tick Value）|

EX:

```
# 從目前圖表的商品中，取得當前的 Bid 價格（買入價），
SymbolInfoDouble(_Symbol, SYMBOL_BID);

# 取得標的EURUSD的最後成交價
SymbolInfoDouble("EURUSD", SYMBOL_LAST);
```

> `_Symbol`用於取得當前商品的名稱