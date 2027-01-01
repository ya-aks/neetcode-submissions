class Solution {
    func spiralOrder(_ matrix: [[Int]]) -> [Int] {
        guard !matrix.isEmpty, !matrix[0].isEmpty else { return [] }

        var result: [Int] = []
        var top = 0
        var bottom = matrix.count - 1
        var left = 0
        var right = matrix[0].count - 1

        while top <= bottom && left <= right {
            // top row, left to right
            for col in left...right {
                result.append(matrix[top][col])
            }
            top += 1

            // right column, top to bottom
            for row in stride(from: top, through: bottom, by: 1) {
                result.append(matrix[row][right])
            }
            right -= 1

            // bottom row, right to left, if there is still a row
            if top <= bottom {
                for col in stride(from: right, through: left, by: -1) {
                    result.append(matrix[bottom][col])
                }
                bottom -= 1
            }

            // left column, bottom to top, if there is still a column
            if left <= right {
                for row in stride(from: bottom, through: top, by: -1) {
                    result.append(matrix[row][left])
                }
                left += 1
            }
        }

        return result
    }
}