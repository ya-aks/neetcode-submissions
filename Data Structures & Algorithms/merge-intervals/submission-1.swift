class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        var result = [[Int]]()
        var size = intervals.count

        var intervals = intervals.sorted(by: { $0[0] < $1[0] })
        var curr = 0
        var index = 0
        while(curr < size) {
            var currInterval = intervals[curr]
            index = curr + 1
            while(index < size) {
                if intervals[index][0] <= intervals[curr][1] {
                    currInterval = [min(intervals[index][0], intervals[curr][0]), max(intervals[index][1], intervals[curr][1])]
                    intervals[curr][1] = currInterval[1]
                    index += 1
                } else {
                    break
                }
            }

            result.append(currInterval)
            curr = index
        }

        return result
    }
}
