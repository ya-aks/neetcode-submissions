class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        var s = Array(s)
        var countDict = [Character: Int]()
        var l = 0
        var res = 0
        var maxf = 0
        for r in 0..<s.count {
            if let freq = countDict[s[r]] {
                countDict[s[r]] = freq + 1
            } else {
                countDict[s[r]] = 1
            }

            maxf = max(maxf, countDict[s[r]] ?? 0)

            while(r-l+1) - maxf > k {
                if let freq = countDict[s[l]] {
                    countDict[s[l]] = freq - 1
                }
                l += 1
            }

            res = max(res, r-l+1)
        }
        return res
    }
}
