class Solution {
    
    func numDecodings(_ s: String) -> Int {
        let strArray = Array(s)
        var memo = [Int: Int]()                 // index -> ways from there to the end

        func f(_ i: Int) -> Int {               // ways to decode from index i to the end
            if i == strArray.count { return 1 }       // nothing left: one complete decoding
            if let known = memo[i] { return known }   // check before computing

            var ways = 0
            if isValid([strArray[i]]) {
                ways += f(i + 1)
            }
            if i + 1 < strArray.count, isValid(Array(strArray[i...i + 1])) {
                ways += f(i + 2)
            }

            memo[i] = ways                      // save before returning
            return ways
        }

        return f(0)
    }


    func isValid(_ s: [Character]) -> Bool {
        guard let ascii = Int(String(s)) else {
            return false
        }

        if s.count == 1 {
            return ascii > 0
        }

        if s.count == 2 {
            return ascii > 9 && ascii < 27
        }

        return false
    }
}
