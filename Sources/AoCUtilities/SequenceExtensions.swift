import Foundation

public extension StringProtocol {
    subscript(_ position: Int) -> Character {
        get { self[index(startIndex, offsetBy: position)] }
    }

    func splitInTwo(at character: Character) -> (SubSequence, SubSequence)? {
        firstIndex(of: character).map { i in
            return (self[..<i], self[index(after: i)...])
        }
    }
}

public extension Dictionary where Value == Int {
    init(countsOf keys: some Sequence<Key>) {
        self = [:]
        for key in keys {
            self[key, default: 0] += 1
        }
    }
}

public extension Sequence where Element: Hashable {
    var counts: [Element: Int] {
        Dictionary(countsOf: self)
    }
}
