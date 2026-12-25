/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)          // fake head, so there's no "is this the first node?" check
        var tail = dummy
        var l1 = list1, l2 = list2

        while let a = l1, let b = l2 {
            if a.val <= b.val {
                tail.next = a
                tail = a
                l1 = a.next
            } else {
                tail.next = b
                tail = b
                l2 = b.next
            }
        }

        tail.next = l1 != nil ? l1 : l2
        return dummy.next
    }
}


// list1