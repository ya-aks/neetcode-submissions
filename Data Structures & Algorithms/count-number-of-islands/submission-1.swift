class Solution {
    func numIslands(_ grid: [[Character]]) -> Int {
        var grid = grid
        var count = 0

        func dfs(_ row: Int, _ col: Int) {
            var rows = grid.count
            var cols = grid[0].count

            guard row >= 0, col >= 0, row < rows, col < cols, grid[row][col] == "1" else {
                return
            }

            grid[row][col] = "0"

            dfs(row+1, col)
            dfs(row-1, col)
            dfs(row, col+1)
            dfs(row, col-1)
        }

        for row in 0..<grid.count {
            for col in 0..<grid[row].count {
                if grid[row][col] == "1" {
                    count += 1
                    dfs(row, col)
                }
            }
        }
        return count
    }

    func sink(_ r: Int, _ c: Int, _ grid: inout [[Character]]) {
        var rows = grid.count
        var cols = grid[0].count
        guard r >= 0, r < rows, c >= 0, c < cols, grid[r][c] == "1" else {
            return 
        }

        grid[r][c] = "0"

        sink(r-1,c, &grid)
        sink(r,c-1, &grid)
        sink(r+1,c, &grid)
        sink(r,c+1, &grid)
    }
}
