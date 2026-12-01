public func parse(_ text: String) -> [Int] {
    let lines = text.split(separator: "\n")
    return lines.map { Int($0)! }
}

public func solve(_ ids: [Int]) -> (Int, Int) {
    var counts: [Int: Int] = [:]
    for id in ids {
        counts[id, default: 0] += 1
    }
    let sorted = counts.sorted { $0.value < $1.value }
    return (
        sorted[0...2].reduce(1, { $0 * $1.key }),
        sorted.reversed()[0...2].reduce(1, { $0 * $1.key })
    )
}
