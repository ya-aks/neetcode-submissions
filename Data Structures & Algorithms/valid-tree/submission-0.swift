class Solution {
    func validTree(_ n: Int, _ edges: [[Int]]) -> Bool {
        
        // Quick optimization: A tree with n nodes must have exactly n - 1 edges
        guard edges.count == n - 1 else { return false }
        
        // Build adjacency list
        var adj = Array(repeating: [Int](), count: n)
        for edge in edges {
            adj[edge[0]].append(edge[1])
            adj[edge[1]].append(edge[0])
        }

        var visited = Set<Int>()
        func hasCycle(_ curr: Int, _ prev: Int) -> Bool {
            visited.insert(curr)
            for neighbour in adj[curr] {
                if neighbour == prev {
                    continue
                }
                if visited.contains(neighbour) {
                    return true
                }
                if hasCycle(neighbour, curr) {
                    return true
                }
            }

            return false
        }
        return !hasCycle(0, -1) && visited.count == n
    }
}
