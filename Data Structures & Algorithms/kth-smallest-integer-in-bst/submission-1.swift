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
    private var remaining: Int = 0
    private var result: Int?
    func kthSmallest(_ root: TreeNode?, _ k: Int) -> Int {
        guard let root else {
            return -1
        }

        remaining = k
        inorder(root)
        return result ?? -1
    }

    func inorder(_ root: TreeNode?) {
        guard let root, result == nil else {
            return
        }

        inorder(root.left)

        if result != nil {return}
        remaining -= 1
        if remaining == 0 {
            result = root.val
            return
        }
        inorder(root.right)
        return
    }
}
