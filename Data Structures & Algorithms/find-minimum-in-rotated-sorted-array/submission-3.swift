class Solution {
    func findMin(_ nums: [Int]) -> Int {
        guard nums.count > 1 else {
            return nums[0]
        }
        var l = 0
        var h = nums.count - 1
        while l < h {
            let mid = l + (h - l) / 2

            if nums[mid] > nums[h] {
                l = mid + 1
            } else {
                h = mid
            }
        }

        return nums[l]
    }
}
