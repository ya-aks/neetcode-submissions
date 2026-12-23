/*
Definition for a Node.
class Node {
    var val: Int
    var neighbors: [Node?]
    init(_ val: Int) {
        self.val = val
        self.neighbors = []
    }
}
*/

class Solution {
    var visited = [Int: Node]()                        // 1. Set → dictionary

    func cloneGraph(_ node: Node?) -> Node? {
        guard let node else {
            return nil
        }
        if let copy = visited[node.val] {
            return copy                                // 2. return the copy
        }

        let newNode = Node(node.val)
        visited[node.val] = newNode                    // 3. store the copy
        for neighbour in node.neighbors {
            newNode.neighbors.append(cloneGraph(neighbour))   // 4. connect it
        }
        return newNode
    }
}
