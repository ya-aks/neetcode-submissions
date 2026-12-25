class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var result = 0
        var minPrice = prices[0]
        for index in 1..<prices.count {
            if prices[index] < minPrice {
                minPrice = prices[index]
            } else {
                result = max(prices[index] - minPrice, result)
            }
        }

        return result
    }
}
