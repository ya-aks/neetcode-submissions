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

class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root else {
            return []
        }
        var head = 0
        var currLevel = 0
        var result = [[Int]]()
        var queue = [(TreeNode, Int)]()
        queue.append((root, 0))
        var levelTraversal = [Int]()
        while(head < queue.count) {
            let ele = queue[head]
            head += 1
            if let left = ele.0.left {
                queue.append((left, ele.1 + 1))
            }

            if let right = ele.0.right {
                queue.append((right, ele.1 + 1))
            }
            if ele.1 > currLevel {
                result.append(levelTraversal)
                levelTraversal = []
                levelTraversal.append(ele.0.val)
                currLevel = ele.1
            } else {
                levelTraversal.append(ele.0.val)
            }
        }
        result.append(levelTraversal)
        return result
    }
}
