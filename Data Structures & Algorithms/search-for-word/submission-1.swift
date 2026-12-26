class Solution {

    func exist(_ board: [[Character]], _ word: String) -> Bool {
        for row in 0..<board.count {
            for col in 0..<board[row].count {
                if exists(board, row, col, Array(word)) {
                    return true
                }
            }
        }
        return false
    }

    func exists(_ board: [[Character]], _ row: Int, _ col: Int, _ word: [Character]) -> Bool {
        if word.isEmpty {
            return true
        }

        guard row >= 0, col >= 0, row < board.count, col < board[0].count else {
            return false
        }

        if board[row][col] != word[0] || board[row][col] == "#" {
            return false
        }
        var board = board
        var saved = board[row][col]
        board[row][col] = "#"
        var doesExist = exists(board, row + 1, col, Array(word.dropFirst())) || exists(board, row - 1, col, Array(word.dropFirst())) || exists(board, row, col + 1, Array(word.dropFirst())) || exists(board, row, col - 1, Array(word.dropFirst()))
        board[row][col] = saved
        return doesExist
    }
}
