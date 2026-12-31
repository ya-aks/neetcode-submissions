class Solution {
    func rob(_ nums: [Int]) -> Int {

        if nums.count == 1 {
            return nums[0]
        }
        return max(robHelper(Array(nums[0..<nums.count - 1])), robHelper(Array(nums[1..<nums.count])))
    }

    func robHelper(_ nums: [Int]) -> Int {
        var prev2 = 0, prev1 = 0
        for n in nums {
            (prev2, prev1) = (prev1, max(prev1, prev2 + n))
        }
        return prev1
    }
}
