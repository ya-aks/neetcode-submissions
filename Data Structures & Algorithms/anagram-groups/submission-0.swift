class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var seenStr = [String: [Int]]()
        for index in 0..<strs.count {
            let sortedstring = String(strs[index].sorted())
            if var indexes = seenStr[sortedstring] {
                indexes.append(index)
                seenStr[sortedstring] = indexes
            } else {
                seenStr[sortedstring] = [index]
            }
        }
        var result = [[String]]()
        for value in seenStr.values {
            var group = [String]()
            for index in value {
                group.append(strs[index])
            }
            result.append(group)
        }

        return result
    }
}
