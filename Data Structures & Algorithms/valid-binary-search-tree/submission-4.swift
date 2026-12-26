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
    func isValidBST(_ root: TreeNode?) -> Bool {
        guard let root else {
            return true
        }

        return check(root) != nil
    }

    private func check(_ node: TreeNode) -> (min: Int, max: Int)? {
        var minVal = node.val
        var maxVal = node.val

        if let left = node.left {
            guard let l = check(left), l.max < node.val else { return nil }
            minVal = l.min
        }

        if let right = node.right {
            guard let r = check(right), r.min > node.val else { return nil }
            maxVal = r.max
        }

        return (minVal, maxVal)
    }
}
