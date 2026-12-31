class Solution {
    func countSubstrings(_ s: String) -> Int {
        var count = 0
        var strArray = Array(s)

        for index in 0..<strArray.count {
            count += countPalindrome(strArray, index)
        }

        return count
    }

    func countPalindrome(_ s: [Character], _ index: Int) -> Int {
        var count = 0
        var lOdd = index
        var rOdd = index
        while lOdd >= 0, rOdd < s.count {
            if s[lOdd] == s[rOdd] {
                count += 1
                lOdd -= 1
                rOdd += 1
            } else {
                break
            }
        }

        var lEven = index
        var rEven = index + 1

        while lEven >= 0, rEven < s.count {
            if s[lEven] == s[rEven] {
                count += 1
                lEven -= 1
                rEven += 1
            } else {
                break
            }
        }

        return count
    }
}
