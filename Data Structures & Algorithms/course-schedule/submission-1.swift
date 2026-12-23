class Solution {
    func canFinish(_ numCourses: Int, _ prerequisites: [[Int]]) -> Bool {
        
        var adjlist = [Int: [Int]]()

        for course in 0..<numCourses {
            adjlist[course] = []
        }
        
        for prerequisite in prerequisites {
            if var list = adjlist[prerequisite[0]] {
                list.append(prerequisite[1])
                adjlist[prerequisite[0]] = list
            } 
        }

        var path = Set<Int>()    // courses in the current path
        var done = Set<Int>()    // courses known to have no cycle

        func dfs(_ curr: Int) -> Bool {
            if path.contains(curr) { return false }   // back in our own path: cycle
            if done.contains(curr) { return true }    // already checked: safe

            path.insert(curr)
            for course in adjlist[curr] ?? [] {
                if !dfs(course) { return false }
            }
            path.remove(curr)                         // leaving this path
            done.insert(curr)
            return true
        }

        for course in 0..<numCourses {
            if !dfs(course) {
                return false
            }
        }

        return true
    }
}
