class Solution {

    func encode(_ strs: [String]) -> String {
        var encoded: String = ""

        for str in strs {
            encoded+="\(str.count)#\(str)"
        }
        return encoded
    }

    func decode(_ str: String) -> [String] {
        var strArray = Array(str)
        var result = [String]()
        var index = 0
        while index < strArray.count {

            // get the count of characters in string
            var count: String = ""
            while strArray[index] != "#" {
                count += String(strArray[index])
                index += 1
            }
            var numberofChars: Int = Int(count) ?? 0
            index += 1
            var intermediateString: String = ""
            for strIndex in 0..<numberofChars {
                intermediateString += String(strArray[index])
                index += 1
            }
            result.append(intermediateString)
        }

        return result
    }
}
