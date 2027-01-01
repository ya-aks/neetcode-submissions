class Solution {
    func insert(_ intervals: [[Int]], _ newInterval: [Int]) -> [[Int]] {
        var intervals = intervals
        var left = 0
        var right = intervals.count - 1
        for (index, interval) in intervals.enumerated() {
            if interval[0] > newInterval[1] {
                right = index - 1
                break
            }
        }

        for (index, interval) in intervals.enumerated() {
            if interval[1] < newInterval[0] {
                left = index + 1
            }
        }

        if left > right {
            intervals.insert(newInterval, at: left)
            return intervals
        }

        let merged = [min(intervals[left][0], newInterval[0]), max(intervals[right][1], newInterval[1])]
        intervals.replaceSubrange(left...right, with: [merged])

        return intervals
    }
}
