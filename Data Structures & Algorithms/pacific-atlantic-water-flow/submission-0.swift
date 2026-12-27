class Solution {
    func pacificAtlantic(_ heights: [[Int]]) -> [[Int]] {
        var pac = Set<[Int]>()
        var atl = Set<[Int]>()
        var rows = heights.count
        var cols = heights[0].count

        func dfs(_ row: Int, _ col: Int, _ set: inout Set<[Int]>, _ prevHeight: Int) {
            if row < 0 || col < 0 || row == rows || col == cols || set.contains([row, col]) || heights[row][col] < prevHeight {
                return
            }

            set.insert([row, col])
            dfs(row+1, col, &set, heights[row][col])
            dfs(row-1, col, &set, heights[row][col])
            dfs(row, col+1, &set, heights[row][col])
            dfs(row, col-1, &set, heights[row][col])
        }

        for row in 0..<rows {
            dfs(row, 0, &pac, heights[row][0])
            dfs(row, cols - 1, &atl, heights[row][cols-1])
        }

        for col in 0..<cols {
            dfs(0, col, &pac, heights[0][col])
            dfs(rows-1, col, &atl, heights[rows-1][col])
        }

        var result = [[Int]]()

        for row in 0..<rows {
            for col in 0..<cols {
                if pac.contains([row,col]) && atl.contains([row, col]) {
                    result.append([row, col])
                }
            }
        }

        return result
    }
}
