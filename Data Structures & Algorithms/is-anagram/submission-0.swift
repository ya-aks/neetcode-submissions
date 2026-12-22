class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {

        guard s.count == t.count else {
            return false
        }
        var s = Array(s)
        var t = Array(t)

        var dict = [Character: Int]()

        for index in 0..<s.count {
            if let freq = dict[s[index]] {
                dict[s[index]] = freq + 1
            } else {
                dict[s[index]] = 1
            }
        }

        print(dict)
        for index in 0..<t.count {
            if let freq = dict[t[index]] {
                dict[t[index]] = freq - 1
            }
        }
        print(dict)
        return dict.values.filter({ $0 != 0 }).isEmpty
    }
}
