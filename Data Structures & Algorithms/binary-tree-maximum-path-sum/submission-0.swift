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
    private var globalMax: Int = Int.min
    func maxPathSum(_ root: TreeNode?) -> Int {
        guard let root else {
            return Int.min
        }

        _ = findMax(root)
        return globalMax

    }

    func findMax(_ root: TreeNode?) -> Int {
        guard let root else {
            return 0
        }

        let leftMax = findMax(root.left)
        let rightMax = findMax(root.right)

        globalMax = max(globalMax, root.val, root.val + leftMax, root.val + rightMax, root.val+leftMax+rightMax)
        return max(root.val, root.val + leftMax, root.val + rightMax)
    }
}
