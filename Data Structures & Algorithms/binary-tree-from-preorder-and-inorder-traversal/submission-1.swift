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
    private var inorderIndex: [Int: Int] = [:]

    func buildTree(_ preorder: [Int], _ inorder: [Int]) -> TreeNode? {
        inorderIndex.removeAll()
        for (i, val) in inorder.enumerated() {
            inorderIndex[val] = i
        }
        return build(preorder, 0, 0, inorder.count - 1)
    }

    // preStart: position of this subtree's root in preorder
    // inStart...inEnd: this subtree's range in inorder
    private func build(_ preorder: [Int], _ preStart: Int,
                       _ inStart: Int, _ inEnd: Int) -> TreeNode? {
        guard inStart <= inEnd else { return nil }

        let rootVal = preorder[preStart]
        guard let mid = inorderIndex[rootVal] else { return nil }
        let leftSize = mid - inStart

        let root = TreeNode(rootVal)
        root.left = build(preorder, preStart + 1, inStart, mid - 1)
        root.right = build(preorder, preStart + 1 + leftSize, mid + 1, inEnd)
        return root
    }
}
