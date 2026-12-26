class Solution {
    func climbStairs(_ n: Int) -> Int {
        if n < 2 {
            return 1
        }
        var dp = Array(repeating: 0, count: n+1)
        dp[0] = 1
        dp[1] = 1

        for stair in 2...n {
            dp[stair] = dp[stair-1] + dp[stair-2]
        }
        return dp[n]
    }
}
