class Solution {
    func missingNumber(_ nums: [Int]) -> Int {
        var count = nums.count
        var expected = (count * (count + 1))/2
        var sum = 0
        for num in nums {
            sum += num
        }
        return expected - sum
    }
}
