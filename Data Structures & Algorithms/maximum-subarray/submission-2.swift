class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {

        if nums.count < 2 {
            return nums[0]
        }
        var result = Int.min
        var sum = Int.min
        for num in nums {
            if sum < 0 {
                sum = num
            } else {
                sum += num
            }

            if sum < 0 {
                result = max(result, sum)
                sum = num
            } else {
                result = max(result,sum)
            }
        }

        return max(result, sum)
    }
}
