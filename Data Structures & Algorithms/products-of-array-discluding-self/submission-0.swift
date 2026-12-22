class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var prefixProductLeft = Array(repeating: 1, count: nums.count)
        var prefixProductRight = Array(repeating: 1, count: nums.count)
        var result = Array(repeating: 1, count: nums.count)
        for index in 0..<nums.count {
            if index == 0 {
                prefixProductLeft[index] = nums[index]
                prefixProductRight[nums.count - index - 1] = nums[nums.count - index - 1]
            } else {
                prefixProductLeft[index] = prefixProductLeft[index - 1] * nums[index]
                prefixProductRight[nums.count - index - 1] = prefixProductRight[nums.count - index] * nums[nums.count - index - 1]
            }
        }


        for index in 0..<result.count {
            if index == 0 {
                result[index] = prefixProductRight[index + 1]
            } else if index == result.count - 1 {
                 result[index] = prefixProductLeft[index - 1]
            } else {
                result[index] = prefixProductRight[index + 1] * prefixProductLeft[index - 1]
            }
        }
        return result
    }
}
