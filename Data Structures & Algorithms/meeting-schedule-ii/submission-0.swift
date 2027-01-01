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
    func minMeetingRooms(_ intervals: [Interval]) -> Int {
        let meetings = intervals.sorted { $0.start < $1.start }
        var heap = MinHeap()      // end time of each room's latest meeting

        for meeting in meetings {
            // the room that frees up first is free by now, so reuse it
            if let earliestEnd = heap.values.first, earliestEnd <= meeting.start {
                _ = heap.removeMin()
            }
            heap.insert(meeting.end)
        }

        return heap.values.count
    }
}

struct MinHeap {
    private(set) var values: [Int] = []

    init() {}

    init(_ numbers: [Int]) {
        values = numbers
        var end = values.count - 1

        var parent = (end - 1)/2

        for index in stride(from: parent, through: 0, by: -1) {
            siftDown(from: index)
        }
    }

    mutating func insert(_ x: Int) {
        values.append(x)
        siftUp(from: values.count - 1)
    }

    private mutating func siftUp(from index: Int) {
        guard index != 0 else {
            return
        }
        var index = index
        var parent = (index - 1) / 2
        
        while(values[index] < values[parent] && index != 0) {
            var temp = values[index]
            values[index] = values[parent]
            values[parent] = temp
            index = parent
            parent = (index - 1) / 2
        }
    }

    private mutating func siftUpRecursive(from index: Int) {
        guard index != 0 else {
            return
        }
        var parent = (index - 1) / 2

        guard values[index] < values[parent] else {
            return
        }

        var temp = values[index]
        values[index] = values[parent]
        values[parent] = temp

        siftUpRecursive(from: parent)
    }

    mutating func removeMin() -> Int? {
        guard !values.isEmpty else {
            return nil
        }

        guard values.count != 1 else {
            return values.removeLast()
        }
        let min = values[0]
        values[0] = values[values.count - 1]
        values.removeLast()

        siftDown(from: 0)
        return min
    }

    private mutating func siftDown(from index: Int) {
        var left = 2*index + 1
        var right = 2*index + 2

        let size = values.count

        var minChildIndex = index
        var minChild = values[index]
        if left < size && right < size {
            if values[right] <= values[left] {
                minChild = values[right]
                minChildIndex = right
            } else {
                minChild = values[left]
                minChildIndex = left
            } 
        } else if left < size {
            if values[left] <= values[index] {
                minChild = values[left]
                minChildIndex = left
            }
        } else {
            return
        }

        if values[minChildIndex] < values[index] {
            let temp = values[index]
            values[index] = minChild
            values[minChildIndex] = temp
            siftDown(from: minChildIndex)
        }
        
        return
    }
}
