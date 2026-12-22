class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
        let last = nums[nums.count - 1]
        let targetInLeft = target > last

        var l = 0, h = nums.count - 1
        while l <= h {
            let mid = l + (h - l) / 2
            if nums[mid] == target { return mid }
            let midInLeft = nums[mid] > last

            if midInLeft == targetInLeft {              // same run, so it's sorted here
                if nums[mid] < target { l = mid + 1 } else { h = mid - 1 }
            } else if targetInLeft {                    // target is in the left run, mid in the right
                h = mid - 1
            } else {                                    // target is in the right run, mid in the left
                l = mid + 1
            }
        }
        return -1
    }
}
