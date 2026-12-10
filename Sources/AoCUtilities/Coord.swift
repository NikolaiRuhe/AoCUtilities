import Foundation

/// Two dimensional integer coordinate with row and col.
///
/// Attention: The argument order is first row, then col,
/// even though row usually means y and col means x.
public struct Coord: Hashable, Comparable, CustomStringConvertible {
    // ATTENTION: rawValue.x = col, rawValue.y = row
    public var rawValue: SIMD2<Int>

    public init(row: Int, col: Int) {
        self.rawValue = .init(row: row, col: col)
    }

    public init(_ row: Int, _ col: Int) {
        self.rawValue = .init(row: row, col: col)
    }

    public init(_ tuple: (row: Int, col: Int)) {
        self.rawValue = .init(row: tuple.row, col: tuple.col)
    }

    public init(index: Int, rowWidth: Int) {
        let (q, r) = index.quotientAndRemainder(dividingBy: rowWidth)
        self.rawValue = .init(row: q, col: r)
    }

    public init?(_ input: Substring) {
        guard let (r, c) = input.splitInTwo(at: ",") else { return nil }
        guard let row = Int(r) else { return nil }
        guard let col = Int(c) else { return nil }
        self.rawValue = .init(row: row, col: col)
    }

    public var row: Int {
        get { rawValue.row }
        set { rawValue.row = newValue }
    }

    public var col: Int {
        get { rawValue.col }
        set { rawValue.col = newValue }
    }

    public var transposed: Coord { Self(row: col, col: row) }

    public var n:  Coord { Self(row: row - 1, col: col) }
    public var s:  Coord { Self(row: row + 1, col: col) }
    public var w:  Coord { Self(row: row, col: col - 1) }
    public var e:  Coord { Self(row: row, col: col + 1) }
    public var ne: Coord { Self(row: row - 1, col: col + 1) }
    public var se: Coord { Self(row: row + 1, col: col + 1) }
    public var nw: Coord { Self(row: row - 1, col: col - 1) }
    public var sw: Coord { Self(row: row + 1, col: col - 1) }

    public var neighbors_4: [Coord] {
        [ n, e, s, w ]
    }

    public var neighbors_8: [Coord] {
        [ nw, n, ne, e, se, s, sw, w ]
    }

    public var description: String { "\(row),\(col)" }

    public static func < (lhs: Coord, rhs: Coord) -> Bool {
        lhs.row < rhs.row || (lhs.row == rhs.row && lhs.col < rhs.col)
    }

    public prefix static func - (operand: Self) -> Self { Self(row: -operand.row, col: -operand.col) }
    public mutating func negate() { self = -self }
    public static func + (lhs: Coord, rhs: Coord) -> Coord { Coord(row: lhs.row + rhs.row, col: lhs.col + rhs.col) }
    public static func += (lhs: inout Coord, rhs: Coord) { lhs.row = lhs.row + rhs.row; lhs.col = lhs.col + rhs.col }
    public static func - (lhs: Coord, rhs: Coord) -> Coord { Coord(row: lhs.row - rhs.row, col: lhs.col - rhs.col) }
    public static func -= (lhs: inout Coord, rhs: Coord) { lhs.row = lhs.row - rhs.row; lhs.col = lhs.col - rhs.col }
    public static func + (lhs: Coord, rhs: Direction) -> Coord { lhs + rhs.offset }
    public static func += (lhs: inout Coord, rhs: Direction) { lhs += rhs.offset }
    public static func * (lhs: Coord, rhs: Int) -> Coord { Coord(row: lhs.row * rhs, col: lhs.col * rhs)}
    public static func *= (lhs: inout Coord, rhs: Int) { lhs.row *= rhs; lhs.col *= rhs }
    public static func / (lhs: Coord, rhs: Int) -> Coord { Coord(row: lhs.row / rhs, col: lhs.col / rhs)}
    public static func /= (lhs: inout Coord, rhs: Int) { lhs.row /= rhs; lhs.col /= rhs }

    public static var zero: Self { .init(row: 0, col: 0) }

    public func manhattanDistance(from other: Self) -> Int {
        let diff = other - self
        return abs(diff.row) + abs(diff.col)
    }
}

fileprivate extension SIMD2<Int> {
    init(row: Int, col: Int) {
        self.init(col, row)
    }

    var row: Int {
        get { y }
        set { y = newValue }
    }

    var col: Int {
        get { x }
        set { x = newValue }
    }
}
