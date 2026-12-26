class Solution {
    func combinationSum(_ nums: [Int], _ target: Int) -> [[Int]] {
        return combinations(nums.sorted(), target)
    }

    func combinations(_ nums: [Int], _ target: Int) -> [[Int]] {
        if target == 0 { return [[]] }                                   // done: one empty combo
        guard let first = nums.first, first <= target else { return [] } // impossible
        let take = combinations(nums, target - first).map { $0 + [first] }
        let skip = combinations(Array(nums.dropFirst()), target)
        return take + skip
    }
}
