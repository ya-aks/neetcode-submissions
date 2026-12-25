class Solution {
    func minWindow(_ s: String, _ t: String) -> String {
        guard t.count <= s.count else {
            return ""
        }

        var s = Array(s)
        var t = Array(t)

        var tFreqDict = [Character: Int]()
        var sFreqDict = [Character: Int]()

        t.forEach { tFreqDict[$0, default: 0] += 1 }

        var have = 0
        var need = tFreqDict.count

        var l = 0

        var res = [-1, -1]
        var resLen = Int.max

        for (index, character) in s.enumerated() {
            guard let tFreq = tFreqDict[character] else {
                continue
            }

            sFreqDict[character, default: 0] += 1

            guard let sFreq = sFreqDict[character] else {
                continue
            }

            if sFreq == tFreq {
                have += 1
            }

            while have == need {
                if index - l + 1 < resLen {
                    res = [l, index]
                    resLen = index - l + 1
                }
                let character = s[l]
                if var sFreq = sFreqDict[character], let tFreq = tFreqDict[character] {
                    sFreq -= 1
                    sFreqDict[character] = sFreq
                    if sFreq < tFreq {
                        have -= 1
                    }
                }
                l += 1
            }
        }

        if resLen == Int.max {
            return ""
        }

        return String(s[res[0]...res[1]])
    }
}
