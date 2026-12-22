class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        let set = Set<Int>(nums)
        var maximumConsecutive: Int = 0
        for var num in nums {
            if !set.contains(num - 1) {
                var localMax: Int = 1
                while set.contains(num + 1) {
                    localMax += 1
                    num = num + 1
                }
                maximumConsecutive = max(localMax, maximumConsecutive)
            }
        }

        return maximumConsecutive
    }
}
