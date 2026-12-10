import Foundation

extension RandomAccessCollection where Self: MutableCollection, Index == Int {
    /// A zero based subscript (where the first element is always at offset 0).
    public subscript(offset offset: Int) -> Element {
        get { self[startIndex + offset] }
        set { self[startIndex + offset]  = newValue }
    }
}

// We're calling a RandomAccessCollection of RandomAccessCollections a grid.
public extension RandomAccessCollection where Self: MutableCollection, Element: RandomAccessCollection & MutableCollection, Index == Int, Element.Index == Int {
    typealias Cell = Element.Element

    /// The number of columns, or the width of the grid.
    var rowWidth: Int {
        if isEmpty { return 0 }
        let rowWidth = self[offset: 0].count
        assert(allSatisfy { $0.count == rowWidth }, "rows do not have identical width")
        return rowWidth
    }

    /// The number of rows, or the height of the grid.
    var colHeight: Int {
        count
    }

    var coordinates: CoordRect {
        return CoordRect(rowWidth: rowWidth, colHeight: colHeight)
    }

    subscript(_ coord: Coord) -> Cell {
        get { self[offset: coord.row][offset: coord.col] }
        set { self[offset: coord.row][offset: coord.col]  = newValue }
    }

    subscript(_ coord: Coord, default default: @autoclosure () -> Cell) -> Cell {
        get {
            guard (0..<count).contains(coord.row) else { return `default`() }
            let row = self[offset: coord.row]
            guard (0..<row.count).contains(coord.col) else { return `default`() }
            return row[offset: coord.col]
        }

        set {
            guard (0..<count).contains(coord.row) else { return }
            let row = self[offset: coord.row]
            guard (0..<row.count).contains(coord.col) else { return }
            self[offset: coord.row][offset: coord.col] = newValue
        }
    }

    var transposed: [[Cell]] {
        let rowWidth = rowWidth
        precondition(allSatisfy { $0.count == rowWidth })

        return (0 ..< rowWidth).map { col in
            map { $0[offset: col] }
        }
    }

    var horizontallyFlipped: [[Cell]] {
        transposed.verticallyFlipped.transposed
    }

    var verticallyFlipped: [Element] {
        reversed()
    }

    var turnedCCW: [[Cell]] {
        transposed.verticallyFlipped
    }

    var turnedCW: [[Cell]] {
        verticallyFlipped.transposed
    }

    var isSquare: Bool {
        allSatisfy { $0.count == count }
    }

    func render(transform: (Coord, Cell) -> Character) -> String {
        enumerated().map { row, line in
            String(line.enumerated().map { col, element in
                transform(Coord(row: row, col: col), element)
            })
        }.joined(separator: "\n")
    }
}

public func makeGrid<E>(of element: E, size: Coord) -> [[E]] {
    Array(
        repeating: Array(
            repeating: element,
            count: size.col
        ),
        count: size.row
    )
}

public typealias CharacterGrid = [[Character]]
public typealias UTF8Grid = [[UTF8.CodeUnit]]

public extension String {
    var lines: [Substring] { split(separator: "\n") }
    var characterGrid: CharacterGrid { lines.map { Array($0) } }
    var utf8Grid: UTF8Grid { lines.map { Array($0.utf8) } }
}

public extension Substring {
    var lines: [Substring] { split(separator: "\n") }
    var characterGrid: CharacterGrid { lines.map { Array($0) } }
    var utf8Grid: UTF8Grid { lines.map { Array($0.utf8) } }
}

public extension CharacterGrid {
    var string: String {
        map { String($0) }.joined(separator: "\n")
    }
}

public extension UTF8Grid {
    var string: String {
        map { String(decoding: $0, as: UTF8.self) }.joined(separator: "\n")
    }
}
