public struct PriorityQueue<Element> {
    fileprivate var storage: [Element] = []
    fileprivate var compare: (Element, Element) -> Bool

    public init(_ compare: @escaping (Element, Element) -> Bool) {
        self.compare = compare
    }

    public init<S: Sequence>(
        _ sequence: S,
        _ compare: @escaping (Element, Element) -> Bool
    ) where S.Element == Element {
        self.compare = compare
        for element in sequence {
            push(element)
        }
    }

    public var isEmpty: Bool { storage.isEmpty }

    public var count: Int { storage.count }

    public mutating func push(_ value: Element) {
        storage.append(value)
        shiftUp()
    }

    public mutating func pop() -> Element? {
        switch storage.count {
        case 0: return nil
        case 1: return storage.removeLast()
        default:
            storage.swapAt(0, storage.count - 1)
            defer { shiftDown() }
            return storage.removeLast()
        }
    }
}

extension PriorityQueue where Element: Comparable {
    public init() {
        self.compare = { $0 < $1 }
    }

    public init<S: Sequence>(_ sequence: S) where S.Element == Element {
        self.compare = { $0 < $1 }
        for element in sequence {
            push(element)
        }
    }
}

extension PriorityQueue {
    fileprivate mutating func shiftUp() {
        var childIndex = storage.count - 1
        let child = storage[childIndex]
        var parent = (childIndex - 1) / 2
        while childIndex > 0 && compare(child, storage[parent]) {
            storage[childIndex] = storage[parent]
            childIndex = parent
            parent = (childIndex - 1) / 2
        }
        storage[childIndex] = child
    }

    fileprivate mutating func shiftDown() {
        var cursor = 0
        while true {
            var first = cursor

            let left = 2 * cursor + 1
            if storage.indices.contains(left) && compare(storage[left], storage[first]) {
                first = left
            }

            let right = left + 1
            if storage.indices.contains(right) && compare(storage[right], storage[first]) {
                first = right
            }

            if first == cursor { break }

            storage.swapAt(cursor, first)
            cursor = first
        }
    }
}
