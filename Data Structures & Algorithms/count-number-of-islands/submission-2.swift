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
}
