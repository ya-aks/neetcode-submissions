class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {

        guard s.count == t.count else {
            return false
        }
        var charactersFreq = [Character: Int]()
        var s = Array(s)
        var t = Array(t)
        for character in s {
            if let freq = charactersFreq[character] {
                charactersFreq[character] = freq + 1
            } else {
                charactersFreq[character] = 1
            }
        }

        for character in t {
            if let freq = charactersFreq[character] {
                charactersFreq[character] = freq - 1
            } else {
                return false
            }
        }

        return charactersFreq.values.filter( { $0 != 0} ).isEmpty
    }
}
