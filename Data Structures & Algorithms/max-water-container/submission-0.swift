class Solution {
    func maxArea(_ heights: [Int]) -> Int {

        var l = 0
        var r = heights.count - 1
        var result = 0
        while(l < r) {
            var localMax = (r - l)*min(heights[l], heights[r])
            result = max(localMax, result)
            if heights[l] < heights[r] {
                l += 1
            } else {
                r -= 1
            }
        }

        return result
    }
}
