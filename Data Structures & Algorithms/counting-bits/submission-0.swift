class Solution {
    func countBits(_ n: Int) -> [Int] {
        var result = [Int]()

        for num in 0...n {
            result.append(hammingWeight(num))
        }

        return result
    }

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
