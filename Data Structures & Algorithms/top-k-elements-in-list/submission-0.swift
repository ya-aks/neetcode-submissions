class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var freqDict = [Int: Int]()

        for num in nums {
            if let freq = freqDict[num] {
                freqDict[num] = freq + 1
            } else {
                freqDict[num] = 1
            }
        }

        var bucket = [(Int, Int)]()
        for (num, freq) in freqDict {
            bucket.append((num, freq))
        }

        bucket = bucket.sorted(by: {$0.1 > $1.1})

        var result = [Int]()
        for index in 0..<k {
            result.append(bucket[index].0)
        }
        return result
    }
}
