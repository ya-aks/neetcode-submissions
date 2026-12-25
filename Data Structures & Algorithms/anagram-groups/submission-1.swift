class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        
        var result = [String: [String]]()
        for str in strs {
            var sortedString = String(str.sorted())
            if var group = result[sortedString] {
                group.append(str)
                result[sortedString] = group
            } else {
                result[sortedString] = [str]
            }
        }
        return Array(result.values)
    }
}
