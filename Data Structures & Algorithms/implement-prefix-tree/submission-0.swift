class TrieNode {
    var children = [TrieNode?](repeating: nil, count: 26)
    var isEnd: Bool = false
}

class PrefixTree {
    var root: TrieNode? = nil

    func insert(_ word: String) {
        if root == nil {
            root = TrieNode()
        }

        var curr = root
        var word = Array(word)
        for (index, character) in word.enumerated() {
            var asciiIndex = indexOf(character)

            if let prefix = curr?.children[asciiIndex] {
                curr = prefix
            } else {
                var node = TrieNode()
                curr?.children[asciiIndex] = node
                curr = node
            }

            if index == word.count - 1 {
                curr?.isEnd = true
            }
        }
    }

    func search(_ word: String) -> Bool {
        if root == nil {
            return false
        }

        var curr = root
        var word = Array(word)
        for (index, character) in word.enumerated() {
            var asciiIndex = indexOf(character)

            if let prefix = curr?.children[asciiIndex] {
                curr = prefix
            } else {
                return false
            }
        }

        return curr?.isEnd ?? false
    }

    func startsWith(_ prefix: String) -> Bool {
        if root == nil {
            return false
        }

        var curr = root
        var word = Array(prefix)
        for (index, character) in word.enumerated() {
            var asciiIndex = indexOf(character)

            if let prefix = curr?.children[asciiIndex] {
                curr = prefix
            } else {
                return false
            }
        }

        return true
    }

    private func indexOf(_ c: Character) -> Int {
        return Int(c.asciiValue!) - Int(Character("a").asciiValue!)
    }
}
