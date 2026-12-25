class Solution {
    func encode(_ strs: [String]) -> String {
        strs.map { "\($0.count)#\($0)" }.joined()
    }

    func decode(_ str: String) -> [String] {
        let chars = Array(str)
        var result = [String]()
        var i = 0

        while i < chars.count {
            // 1. Find the '#' delimiter to read the length prefix
            var hashIndex = i
            while chars[hashIndex] != "#" {
                hashIndex += 1
            }

            let length = Int(String(chars[i..<hashIndex])) ?? 0
            
            // 2. Slice the exact word directly after '#'
            let start = hashIndex + 1
            let end = start + length
            result.append(String(chars[start..<end]))

            // 3. Jump pointer to the start of the next length prefix
            i = end
        }

        return result
    }
}

