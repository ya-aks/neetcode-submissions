class Solution {
    func eraseOverlapIntervals(_ intervals: [[Int]]) -> Int {
        var result = 0
        var size = intervals.count

        var intervals = intervals.sorted(by: { $0[0] < $1[0] })
        var curr = 0
        var index = 0
        while(curr < size) {
            var currInterval = intervals[curr]
            index = curr + 1
            while(index < size) {
                if intervals[index][0] < currInterval[1] {
                    if intervals[index][1] <= currInterval[1] {
                        currInterval = intervals[index]
                    }
                    index += 1
                    result += 1
                } else {
                    break
                }
            }
            curr = index
        }

        return result
    }
}
