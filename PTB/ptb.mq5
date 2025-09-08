//+------------------------------------------------------------------+
//| SimpleBuyBelow.mq5                                              |
//| 當 Bid <= 指定價格時，買入固定手數                               |
//+------------------------------------------------------------------+
#property strict
#include <Trade/Trade.mqh>

input double BuyBelowPrice = 2624.88; // 觸發價
input double Lots          = 0.10;    // 下單手數
input ulong  MagicNumber   = 123456;  // 魔術號

CTrade trade;

int OnInit()
{
   trade.SetExpertMagicNumber((int)MagicNumber);
   return(INIT_SUCCEEDED);
}

void OnTick()
{
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    Comment(
      "當前價格: ", DoubleToString(bid, 2), "\n",
      "設定價格: ", DoubleToString(BuyBelowPrice, 2), "\n"
   );
   
   
   // 如果已經持有此商品部位，則不再下單
   if (PositionSelect(_Symbol))
   {
      Comment("已有持倉，略過下單");
      return;
   }
   
   // 如果當前價格低於或等於設定價格
   if(bid <= BuyBelowPrice)
   {
      // 下單：市價買入
      if(trade.Buy(Lots, _Symbol)) {
         Comment("買入成功，Bid=", bid);
         Print("買入成功，Bid=", bid);
      } else {
         Comment("買入失敗：", trade.ResultRetcode(), " ", trade.ResultComment());
         Print("買入失敗：", trade.ResultRetcode(), " ", trade.ResultComment());
      }
   }
}
