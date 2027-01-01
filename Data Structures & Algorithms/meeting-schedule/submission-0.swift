/**
 * Definition of Interval:
 * class Interval {
 *     var start: Int
 *     var end: Int
 *     init(_ start: Int, _ end: Int) {
 *         self.start = start
 *         self.end = end
 *     }
 * }
 */

class Solution {
    func canAttendMeetings(_ intervals: [Interval]) -> Bool {
        var result = 0
        var size = intervals.count

        var intervals = intervals.sorted(by: { $0.start < $1.start })
        var curr = 0
        var index = 0
        while(curr < size) {
            var currInterval = intervals[curr]
            index = curr + 1
            while(index < size) {
                if intervals[index].start < currInterval.end {
                    if intervals[index].start <= currInterval.end {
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

        return result == 0

    }
}
