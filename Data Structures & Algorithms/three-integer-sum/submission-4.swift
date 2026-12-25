class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        var nums = nums.sorted()
        var end = nums.count - 1
        var result = [[Int]]()
        for outer in 0...end {
            if outer > 0 && nums[outer] == nums[outer - 1] { continue }
            var start = outer + 1
            var end = end
            while start < end {
                var sum = nums[outer] + nums[start] + nums[end]
                if sum == 0 {
                    result.append([nums[outer],nums[start],nums[end]])

                    var currStart = nums[start]
                    var currEnd = nums[end]
                    while start < end && nums[start] == currStart {
                        start += 1
                    }

                    while end > start && nums[end] == currEnd {
                        end -= 1
                    }
                } else if sum > 0 {
                    end -= 1
                } else {
                    start += 1
                }
            }
        }

        return result
    }
}
