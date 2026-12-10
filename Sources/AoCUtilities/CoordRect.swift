import Foundation

/// A rectangular area of coordinates. Can be iterated over.
public struct CoordRect: Hashable, RandomAccessCollection {
    public typealias Index = Int
    public typealias Element = Coord
    public typealias SubSequence = Self

    public var origin: Coord
    public var size: Coord
    public var startIndex: Index
    public var endIndex: Index

    public init(origin: Coord = .zero, rowWidth: Int, colHeight: Int) {
        self.origin = origin
        self.size = Coord(row: colHeight, col: rowWidth)
        self.startIndex = 0
        self.endIndex = colHeight * rowWidth
    }

    /// number of columns
    public var rowWidth: Int { size.col }

    /// number of rows
    public var colHeight: Int { size.row }

    public func index(of position: Coord) -> Int? {
        if position.row <  origin.row            { return nil }
        if position.row >= origin.row + size.row { return nil }
        if position.col <  origin.col            { return nil }
        if position.col >= origin.col + size.col { return nil }

        let offset = position - origin
        let index = offset.col * rowWidth + offset.row
        return index >= startIndex && index < endIndex ? index : nil
    }

    public func contains(_ position: Coord) -> Bool {
        index(of: position) != nil
    }

    public subscript(position: Index) -> Coord {
        Coord(index: position, rowWidth: rowWidth)
    }

    public subscript(_ bounds: Range<Index>) -> SubSequence {
        precondition(indices.contains(bounds))
        var copy = self
        copy.startIndex = bounds.lowerBound
        copy.endIndex = bounds.upperBound
        return copy
    }

    public func makeIterator() -> Iterator {
        Iterator(self)
    }

    public struct Iterator: IteratorProtocol {
        let coordRect: CoordRect
        var position: CoordRect.Index

        public init(_ coordRect: CoordRect) {
            self.coordRect = coordRect
            self.position = coordRect.startIndex
        }

        public mutating func next() -> Coord? {
            if position == coordRect.endIndex { return nil }
            defer { position += 1 }
            return coordRect[position]
        }
    }
}
