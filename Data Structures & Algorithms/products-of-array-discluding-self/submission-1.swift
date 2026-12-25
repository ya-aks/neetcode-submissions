class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var leftProduct = Array(repeating: 1, count: nums.count)
        leftProduct[0] = nums[0]

        for i in 1..<nums.count {
            leftProduct[i] = leftProduct[i - 1] * nums[i]
        }

        var rightProduct = Array(repeating: 1, count: nums.count)
        rightProduct[nums.count - 1] = nums[nums.count - 1]

        for i in stride(from: nums.count - 2, through: 0, by: -1) {
            rightProduct[i] = rightProduct[i + 1] * nums[i]
        }

        var resultProduct = Array(repeating: 1, count: nums.count)
        for index in 0..<nums.count {
            resultProduct[index] = if index == 0 {
                rightProduct[index+1]
            } else if index == nums.count - 1 {
                leftProduct[index-1]
            } else {
                rightProduct[index+1] * leftProduct[index-1]
            }
        }

        return resultProduct
    }
}
