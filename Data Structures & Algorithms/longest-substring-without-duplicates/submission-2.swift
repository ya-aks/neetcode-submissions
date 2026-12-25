class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        let chars = Array(s)
        var lastSeen = [Character: Int]()
        var left = 0
        var maxLength = 0

        for right in 0..<chars.count {
            let char = chars[right]
            if let prevIndex = lastSeen[char], prevIndex >= left {
                left = prevIndex + 1
            }
            
            lastSeen[char] = right
            maxLength = max(maxLength, right - left + 1)
        }

        return maxLength
    }
}
