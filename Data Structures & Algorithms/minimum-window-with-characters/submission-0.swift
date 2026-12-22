class Solution {
    func minWindow(_ s: String, _ t: String) -> String {
        guard t.count <= s.count else {
            return ""
        }

        var s = Array(s)
        var t = Array(t)

        var tFreqDict = [Character: Int]()
        var sFreqDict = [Character: Int]()

        for character in t {
            if let freq = tFreqDict[character] {
                tFreqDict[character] = freq + 1
            } else {
                tFreqDict[character] = 1
            }
        }

        var have = 0
        var need = tFreqDict.count

        var l = 0

        var res = [-1, -1]
        var resLen = Int.max

        for r in 0..<s.count {
            let character = s[r]

            guard tFreqDict[character] != nil else {
                continue
            }

            if let freq = sFreqDict[character] {
                sFreqDict[character] = freq + 1
            } else {
                sFreqDict[character] = 1
            }

            if sFreqDict[character] == tFreqDict[character] {
                have += 1
            }

            while have == need {
                if (r - l + 1) < resLen {
                    res = [l, r]
                    resLen = r - l + 1
                }
                let leftChar = s[l]
                if let tFreq = tFreqDict[leftChar], let sFreq = sFreqDict[leftChar] {
                    sFreqDict[leftChar] = sFreq - 1
                    if sFreq - 1 < tFreq {
                        have -= 1
                    }
                }
                l += 1
            }
        }

        if res[0] == -1 {
            return ""
        }

        var resString = ""
        for index in (res[0])..<(res[1] + 1) {
            resString += String(s[index])
        }
        return resString
    }
}
