class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        var result = Set<[Int]>()

        for i in 0..<nums.count {
            var target = -nums[i]
            var presentDict = [Int: Int]()

            for index in i+1 ..< nums.count {
                if let complementIndex = presentDict[target-nums[index]] {
                    result.insert([nums[i], nums[complementIndex], nums[index]].sorted())
                }
                presentDict[nums[index]] = index
            }
        }

        return Array(result)
    }
}
