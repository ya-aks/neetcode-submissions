class Solution {
    func hammingWeight(_ n: Int) -> Int {
        var n = n
        var count = 0

        while n != 0 {
            count += n & 1      // adds 1 only if the last bit is 1
            n >>= 1
        }

        return count
    }
}
