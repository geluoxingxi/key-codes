varsoc cp tra new ccr //选择最优滞后
/////D1示例
use"D:\paper\FL\D1.dta" 
tvgc ccr cp new tra, p(4) win(18) prefix(_WALD) graph //D1时变格兰杰因果检验
///// regression
clear
use "D:\paper\FL\COR D1.dta"
tsset date2
newey ccrnew1 vix epu ovix GPR, lag(4)
estimate store reg1
newey ccrtra1 vix epu ovix GPR, lag(4)
estimate store reg2
newey cpnew1 vix epu ovix GPR, lag(4)
estimate store reg3
newey cptra1 vix epu ovix GPR, lag(4)
estimate store reg4
esttab reg1 reg2 reg3 reg4 using D11.rtf, mtitles r2(%6.4f) ar2(%6.4f) star(* 0.1 ** 0.05 *** 0.01) b(%6.4f)
