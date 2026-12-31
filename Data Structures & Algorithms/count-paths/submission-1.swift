class Solution {
    func uniquePaths(_ m: Int, _ n: Int) -> Int {

        var memo = [[Int]: Int]()

        func dfs(_ row: Int, _ col: Int) -> Int {
            if row == m-1, col == n-1 {
                return 1
            }
            guard row < m, col < n else {
                return 0
            }
            var right = memo[[row, col + 1]] != nil ? memo[[row, col + 1]] : dfs(row, col + 1)
            var down = memo[[row+1, col]] != nil ? memo[[row+1, col]] : dfs(row+1, col)
            var sum = (right ?? 0) + (down ?? 0)
            memo[[row,col]] = sum
            return sum


        }
        
        return dfs(0,0)
    }
}
