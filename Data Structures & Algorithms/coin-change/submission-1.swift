class Solution {

    var memo = [Int: Int]()
    func coinChange(_ coins: [Int], _ amount: Int) -> Int {

        if amount == 0 {
            return 0
        }

        if let min = coins.min(), amount < min {
            return -1 // not possible
        }

        if coins.contains(amount) {
            return 1
        }

        var minCoins = Int.max
        for coin in coins {
            if amount - coin > 0 {
                if let memoized = memo[amount - coin] {
                    if memoized != -1 {
                        minCoins = min (minCoins, 1 + memoized)
                    }
                } else {
                    let localMin = coinChange(coins, amount - coin)
                    memo[amount - coin] = localMin
                    if localMin != -1 {
                        minCoins = min(minCoins, 1 + localMin)
                    }
                }
            }
        }

        return minCoins == Int.max ? -1 : minCoins
    }
}
