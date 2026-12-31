class Solution {
    func maxProduct(_ nums: [Int]) -> Int {
        var result = Int.min
        var curMax = 1
        var curMin = 1

        for num in nums {
            if num == 0 {
                curMax = 1
                curMin = 1
            }
            
            var localMax = max(num*curMax, num*curMin, num)
            var localMin = min(num*curMax, num*curMin, num)
            curMax = localMax
            curMin = localMin
            result = max(curMax, result)
        }

        return max(result, curMax)
    }
}
