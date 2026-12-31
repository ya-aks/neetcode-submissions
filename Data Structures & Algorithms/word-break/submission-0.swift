class Solution {
    func wordBreak(_ s: String, _ wordDict: [String]) -> Bool {
        let strArray = Array(s)
        var memo = [Int: Bool]()

        func f(_ i: Int) -> Bool {          // can the string from i to the end be split?
            if i == strArray.count { return true }    // everything matched
            if let known = memo[i] { return known }   // return the stored value itself

            for word in wordDict {
                if strArray[i...].starts(with: word), f(i + word.count) {
                    memo[i] = true
                    return true             // one word works: stop
                }
            }

            memo[i] = false                 // every word failed
            return false
        }

        return f(0)
    }
}