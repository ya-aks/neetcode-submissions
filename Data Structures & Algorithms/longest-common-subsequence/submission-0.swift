class Solution {
    func longestCommonSubsequence(_ text1: String, _ text2: String) -> Int {
        var memo = [[Int]: Int]()
        var text1 = Array(text1)
        var text2 = Array(text2)

        var size1 = text1.count
        var size2 = text2.count

        func dfs(_ i1: Int,_ i2: Int) -> Int {
            guard i1 < size1, i2 < size2 else {
                return 0
            }

            if let memoized = memo[[i1, i2]] {
                return memoized
            }

            if text1[i1] == text2[i2] {
                var length = 1 + dfs(i1+1, i2+1)
                memo[[i1,i2]] = length
                return length
            }

            var length = max(dfs(i1+1, i2), dfs(i1, i2 + 1))
            memo[[i1, i2]] = length 
            return length
        }
        return dfs(0,0)
    }
}
