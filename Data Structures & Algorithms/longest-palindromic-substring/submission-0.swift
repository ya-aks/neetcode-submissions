class Solution {
    func longestPalindrome(_ s: String) -> String {
        var maxLength = -1
        var maxIndexes: (Int, Int) = (-1, -1)
        var strArray = Array(s)

        for index in 0..<strArray.count {
            var localMaxIndexes = maxPalindrome(strArray, index)
            if maxLength < localMaxIndexes.1 - localMaxIndexes.0 {
                maxLength = localMaxIndexes.1 - localMaxIndexes.0
                maxIndexes = localMaxIndexes
            }
        }

        return String(strArray[maxIndexes.0...maxIndexes.1])
    }

    func maxPalindrome(_ s: [Character], _ index: Int) -> (Int, Int) {
        var lOdd = index
        var rOdd = index

        var countOdd = 0
        while lOdd >= 0, rOdd < s.count {
            if s[lOdd] == s[rOdd] {
                countOdd += 2
                lOdd -= 1
                rOdd += 1
            } else {
                break
            }
        }

        var countEven = 0
        var lEven = index
        var rEven = index + 1

        while lEven >= 0, rEven < s.count {
            if s[lEven] == s[rEven] {
                countEven += 2
                lEven -= 1
                rEven += 1
            } else {
                break
            }
        }

        if countEven < countOdd {
            return (lOdd + 1, rOdd - 1)
        } else {
            return (lEven + 1, rEven - 1)
        }
    }
}
