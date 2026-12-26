class TrieNode {
    var children = [TrieNode?](repeating: nil, count: 26)
    var isEnd = false
}

class WordDictionary {
    private let root = TrieNode()

    func addWord(_ word: String) {
        var curr = root
        for ch in word {
            let i = indexOf(ch)
            if curr.children[i] == nil { curr.children[i] = TrieNode() }
            curr = curr.children[i]!
        }
        curr.isEnd = true
    }

    func search(_ word: String) -> Bool {
        let chars = Array(word)

        // Can chars[i...] be matched starting at `node`?
        func dfs(_ node: TrieNode, _ i: Int) -> Bool {
            if i == chars.count { return node.isEnd }          // every character matched; does a word end here?

            if chars[i] == "." {
                for child in node.children {
                    if let child, dfs(child, i + 1) { return true }   // try each existing child; stop at the first match
                }
                return false                                    // no child matched the rest of the word
            }

            guard let next = node.children[indexOf(chars[i])] else { return false }
            return dfs(next, i + 1)                             // a normal letter has exactly one path
        }

        return dfs(root, 0)
    }

    private func indexOf(_ c: Character) -> Int {
        Int(c.asciiValue!) - Int(Character("a").asciiValue!)
    }
}