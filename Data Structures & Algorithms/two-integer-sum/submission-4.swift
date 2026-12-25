class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var needDict = [Int: Int]()

        for (index,num) in nums.enumerated() {
            if let matchIndex = needDict[target - num] {
                return [matchIndex, index]
            }

            needDict[num] = index
        }

        return []
    }
}
