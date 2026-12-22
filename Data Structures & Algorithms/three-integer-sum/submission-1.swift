class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        var result = [[Int]]()
        var nums = nums.sorted()

        for (index,num) in nums.enumerated() {
            if index > 0 && nums[index-1] == num {
                continue
            }

            var l = index + 1
            var r = nums.count - 1
            while l < r {
                let sum = num + nums[l] + nums[r]
                if sum > 0 {
                    r -= 1
                } else if sum < 0 {
                    l += 1
                } else {
                    result.append([num, nums[l], nums[r]])
                    l += 1
                    r -= 1
                    while l < r, nums[l] == nums[l-1] {
                        l += 1
                    }
                }
            }
        }
        return result
    }
}
