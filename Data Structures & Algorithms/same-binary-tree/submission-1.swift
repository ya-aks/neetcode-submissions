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
    func isSameTree(_ p: TreeNode?, _ q: TreeNode?) -> Bool {
        guard let p = p, let q = q else {
            return p == nil && q == nil
        }

        guard p.val == q.val else {
            return false
        }

        var isSameLeftTree = isSameTree(p.left, q.left)
        var isSameRightTree = isSameTree(p.right, q.right)

        return isSameLeftTree && isSameRightTree
    }
}
