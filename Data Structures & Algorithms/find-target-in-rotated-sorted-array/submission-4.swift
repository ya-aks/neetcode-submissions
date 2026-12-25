class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
        let last = nums[nums.count - 1]

        var l = 0, h = nums.count - 1
        while l <= h {
            let mid = l + (h - l) / 2
            if nums[mid] == target { return mid }

            
            if nums[l] <= nums[mid] {              // same run, so it's sorted here
                if target >= nums[l] && target < nums[mid] {
                    h = mid - 1
                } else {
                    l = mid + 1
                }
            } else {                    // target is in the left run, mid in the right
                if target <= nums[h] && target > nums[mid] {
                    l = mid + 1
                } else {
                    h = mid - 1
                }
            }
        }
        return -1
    }
}
