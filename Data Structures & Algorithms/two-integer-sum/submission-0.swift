class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var presentDict = [Int: Int]()

        for (index, num) in nums.enumerated() {
            if let complementIndex = presentDict[target-num] {
                return [complementIndex, index]
            }
            presentDict[num] = index
        }
        return []
    }
}
