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
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        guard !lists.isEmpty else {
            return nil
        }
        var lists = lists
        while(lists.count != 1) {
            var updatedLists = [ListNode?]()
            var index = 0
            while index < lists.count {
                let curr = index
                let next = index + 1

                var newList: ListNode?
                if next < lists.count {
                    newList = merge(lists[curr], lists[next])
                    updatedLists.append(newList)
                } else {
                    updatedLists.append(lists[curr])
                }

                index = next + 1
            }
            lists = updatedLists
        }

        return lists[0]
    }

    func merge(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var l1 = l1
        var l2 = l2
        var dummy = ListNode(0)
        var tail = dummy
        while let a = l1, let b = l2 {
            if a.val <= b.val {
                dummy.next = l1
                dummy = a
                l1 = a.next
            } else {
                dummy.next = l2
                dummy = b
                l2 = b.next
            }
        }

        dummy.next = l1 != nil ? l1 : l2
        return tail.next
    }
}
