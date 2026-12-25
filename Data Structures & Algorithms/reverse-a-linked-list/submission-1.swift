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
    func reverseList(_ head: ListNode?) -> ListNode? {
        var head = head
        guard head != nil else {
            return nil
        }

        guard head?.next != nil else {
            return head
        }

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
}

// A -> B -> C -> D
// prev -> A(head) -> B(next) -> C -> D
// prec <- A(head) B(next) -> C -> D
// nil <- A(prev) B(next) -> C -> D
// nil <- A(prev) B(head) -> C(next) -> D
// nil <- A<- B <- C(prev) <- D(head) next
// nil <- A  <- B <- C <- D