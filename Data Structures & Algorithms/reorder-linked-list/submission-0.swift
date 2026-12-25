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
    func reorderList(_ head: ListNode?) {
        var slow = head
        var fast = head

        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }

        var list2 = slow?.next
        slow?.next = nil
        merge(head, reverse(list2))
    }

    func reverse(_ head: ListNode?) -> ListNode? {
        var head = head
        var prev: ListNode? = nil
        var next = head?.next

        while(head?.next != nil) {
            let next = head?.next
            head?.next = prev
            prev = head
            head = next
        }

        head?.next = prev

        return head
    }
    func merge(_ l1: ListNode?, _ l2: ListNode?) {
        var l1 = l1, l2 = l2
        while l2 != nil {
            let next1 = l1?.next, next2 = l2?.next   // save both
            l1?.next = l2                            // first -> second
            l2?.next = next1                         // second -> rest of first
            l1 = next1
            l2 = next2
        }
    }
}
