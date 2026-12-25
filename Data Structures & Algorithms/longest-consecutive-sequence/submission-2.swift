class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        var nums = Set(nums)
        var seen = Set<Int>()
        var result = 0
        for num in nums {
            var num = num
            guard !seen.contains(num) else {
                continue
            }
            if !nums.contains(num-1) {
                var localResult = 1
                seen.insert(num)
                num = num + 1
                while(nums.contains(num)) {
                    localResult += 1
                    num = num + 1
                }

                result = max(localResult, result)
            }
        }

        return result
    }
}
