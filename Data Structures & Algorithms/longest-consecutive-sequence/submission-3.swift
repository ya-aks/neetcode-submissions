class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        let numSet = Set(nums)
        var longest = 0

        for num in numSet where !numSet.contains(num - 1) {
            var current = num
            while numSet.contains(current + 1) {
                current += 1
            }
            longest = max(longest, current - num + 1)
        }

        return longest
    }
}
