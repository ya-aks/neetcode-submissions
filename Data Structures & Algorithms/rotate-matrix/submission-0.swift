class Solution {
    func rotate(_ matrix: inout [[Int]]) {
        var first = 0
        var last = matrix.count - 1

        while first < last {
            for i in 0..<(last - first) {
                // top and right
                (matrix[first][first + i], matrix[first + i][last]) = (matrix[first + i][last], matrix[first][first + i])
                // top and bottom
                (matrix[first][first + i], matrix[last][last - i]) = (matrix[last][last - i], matrix[first][first + i])
                // top and left
                (matrix[first][first + i], matrix[last - i][first]) = (matrix[last - i][first], matrix[first][first + i])
            }

            first += 1
            last -= 1
        }
    }
}
