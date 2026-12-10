import Foundation

public typealias Coord3 = SIMD3<Int>

extension Coord3 {
    public init(_ input: Substring) {
        let parts = input.split(separator: ",")
        self.init(x: Int(parts[0])!, y: Int(parts[1])!, z: Int(parts[2])!)
    }

    public func squareDist(from other: Self) -> Int {
        let dist = self &- other
        return (dist.x * dist.x) + (dist.y * dist.y) + (dist.z * dist.z)
    }
}

