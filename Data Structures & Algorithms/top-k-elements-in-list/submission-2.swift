class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var results = Array(repeating: [Int](), count: nums.count + 1)

        var dict = [Int: Int]()
        for num in nums {
            dict[num, default: 0] += 1
        }
        for (key, value) in dict {
            results[value].append(key)
        }
        return Array(Array(results.reversed().joined()).prefix(k))
    }
}
