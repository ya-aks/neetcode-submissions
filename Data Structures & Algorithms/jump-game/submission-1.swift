class Solution {

    var memo = [Int: Bool]()
    func canJump(_ nums: [Int]) -> Bool {
        

        func dfs(_ index: Int) -> Bool {
            if index == nums.count - 1 {
                return true
            }

            guard index < nums.count, nums[index] != 0 else {
                return false
            }

            if let known = memo[index] {
                return known
            }

            for jump in 1...nums[index] {
                if dfs(index+jump) {
                    memo[index] = true
                    return true
                }
            }

            memo[index] = false
            return false
        }

        return dfs(0)
    }
}
