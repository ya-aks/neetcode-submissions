class Solution {
    func isPalindrome(_ s: String) -> Bool {
        let strArray = Array(s.filter({ $0.isLetter || $0.isNumber }).lowercased)
        var start = 0
        var end = strArray.count - 1
        print(strArray)
        while start < end {
            if strArray[start] == strArray[end] {
                end -= 1
                start += 1
            } else {
                return false
            }
        }
        return true
    }
}
