import Foundation

/// Four directions of the compass.
public enum Direction: CaseIterable, Hashable, Sendable {
    case n, s, e, w
}

public extension Direction {
    var isHorizontal: Bool {
        switch self {
        case .n: false
        case .s: false
        case .e: true
        case .w: true
        }
    }

    var isVertical: Bool {
        switch self {
        case .n: true
        case .s: true
        case .e: false
        case .w: false
        }
    }

    var offset: Coord {
        switch self {
        case .n: Coord(row: -1, col:  0)
        case .s: Coord(row:  1, col:  0)
        case .e: Coord(row:  0, col:  1)
        case .w: Coord(row:  0, col: -1)
        }
    }

    var cw: Direction {
        switch self {
        case .n: .e
        case .e: .s
        case .s: .w
        case .w: .n
        }
    }

    var ccw: Direction {
        switch self {
        case .n: .w
        case .e: .n
        case .s: .e
        case .w: .s
        }
    }

    var opposite: Direction {
        switch self {
        case .n: .s
        case .e: .w
        case .s: .n
        case .w: .e
        }
    }
}
