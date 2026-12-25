class Solution {
    func isValid(_ s: String) -> Bool {
        var strArray = Array(s)
        var stack = [Character]()
        var index = 0
        while index < strArray.count {
            var currentChar = strArray[index]
            switch currentChar {
                case "{", "(", "[":
                    stack.append(currentChar)
                case "}", ")", "]":
                    if let prev = stack.popLast() {
                        switch currentChar {
                            case "}":
                                if prev != "{" {
                                    return false
                                }
                            case ")":
                                if prev != "(" {
                                    return false
                                }
                            case "]":
                                if prev != "[" {
                                    return false
                                }
                            default:
                                return false
                        }
                    } else {
                        return false
                    }
                default:
                    return false
            }
            index += 1
        }

        return stack.isEmpty
    }
}
