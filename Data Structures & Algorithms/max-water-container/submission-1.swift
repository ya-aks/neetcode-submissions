class Solution {
    func maxArea(_ heights: [Int]) -> Int {

        var l = 0
        var r = heights.count - 1

        var maxWater = 0

        while l < r {
            let water = min(heights[l], heights[r]) * (r - l)

            maxWater = max(water, maxWater)

            if heights[l] < heights[r] {
                l += 1
            } else {
                r -= 1
            }
        }

        return maxWater
    }
}
