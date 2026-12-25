class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        var s = Array(s)

        var charFreq = [Character: Int]()
        var left = 0
        var maxf = 0
        var result = 0
        for (index,character) in s.enumerated() {
            charFreq[character, default: 0] += 1
            maxf = max(maxf, charFreq[character]!)

            while (index - left + 1) - maxf > k {
                charFreq[s[left]]! -= 1
                maxf = charFreq.values.max() ?? 0
                left += 1
            } 
            
            result = max(result, index - left + 1)
        }

        return result
    }
}
