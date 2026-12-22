class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
            let s = Array(s)
            var last = [Character: Int]()        // char -> last index seen
            var l = 0, best = 0
            for r in 0..<s.count {
                if let j = last[s[r]], j >= l { l = j + 1 } 
                last[s[r]] = r
                best = max(best, r - l + 1)
            }
            return best
    }
}
