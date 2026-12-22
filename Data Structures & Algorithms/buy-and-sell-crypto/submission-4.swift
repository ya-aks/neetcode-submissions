class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var profit = 0
        var buy = prices[0]
        var l = 1
        while l < prices.count {
            if prices[l] < buy {
                buy = prices[l]
                l += 1
            } else {
                var r = l
                while r < prices.count && prices[r] > buy  {
                    profit = max(profit, prices[r] - buy)
                    r += 1
                } 
                if r == prices.count { break } 
                buy = prices[r]
                l = r+1
            }
        }
        return profit
    }
}
