class Solution {
    func countComponents(_ n: Int, _ edges: [[Int]]) -> Int {
        var adjList = Array(repeating: [Int](), count: n)

        for edge in edges {
            adjList[edge[0]].append(edge[1])
            adjList[edge[1]].append(edge[0])
        }

        var visited = Set<Int>()
        var connectedComponents = 0
        func dfs(_ node: Int, _ prev: Int) {
            visited.insert(node)

            for neighbour in adjList[node] {
                if neighbour == prev {
                    continue
                }

                if visited.contains(neighbour) {
                    continue
                }

                dfs(neighbour, node)
            }

            return
        }

        for node in 0..<n {
            if visited.contains(node) {
                continue
            }

            connectedComponents += 1
            dfs(node, -1)
        }

        return connectedComponents
    }
}
