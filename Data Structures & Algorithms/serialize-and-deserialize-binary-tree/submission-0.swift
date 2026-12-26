/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Codec {
    // Encodes a tree to a single string.
    func serialize(_ root: TreeNode?) -> String {
        var serializedArray = [String]()

        func dfs(_ root: TreeNode?) {
            guard let root else {
                serializedArray.append("N")
                return
            }

            serializedArray.append(String(root.val))
            dfs(root.left)
            dfs(root.right)
        }

        dfs(root)

        return serializedArray.joined(separator: ",")
    }

    // Decodes your encoded data to tree.
    func deserialize(_ data: String) -> TreeNode? {
        var deserialized = data.split(separator: ",")
        var index = 0
        func dfs() -> TreeNode? {
            if deserialized[index] == "N" {
                index += 1
                return nil
            } else {
                if let val = Int(deserialized[index]) {
                    var node = TreeNode(val)
                    index += 1
                    node.left = dfs()
                    node.right = dfs()
                    return node
                    
                }
                return nil
            }
        }

        return dfs()
    }
}
